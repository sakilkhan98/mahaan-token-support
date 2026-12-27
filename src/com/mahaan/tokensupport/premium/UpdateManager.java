package com.mahaan.tokensupport.premium;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.widget.TextView;
import android.widget.Toast;
import com.mahaan.tokensupport.service.PackageInstallHelper;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * GitHub Releases powered auto-updater.
 *
 * Feed: https://api.github.com/repos/<owner>/<repo>/releases/latest
 * Every push to the repo builds a fresh APK on GitHub Actions and publishes it
 * as a release; installed apps compare their version, download the APK and
 * hand it to the built-in installer.
 */
public final class UpdateManager {
    public static final String OWNER = "sakilkhan98";
    public static final String REPO = "mahaan-token-support";
    private static final String API_URL = "https://api.github.com/repos/" + OWNER + "/" + REPO + "/releases/latest";
    private static final long AUTO_CHECK_INTERVAL_MS = 6L * 60L * 60L * 1000L;
    private static final String PREF_LAST_CHECK_MS = "update_last_auto_check";
    private static final String PREF_LAST_CHECK_VERSION = "update_last_auto_check_version";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static boolean autoPromptShowing = false;

    public static final class UpdateInfo {
        public boolean available;
        public boolean error;
        public boolean noRelease;
        public String version = "";
        public String notes = "";
        public String apkUrl = "";
        public String htmlUrl = "";
        public String errorMessage = "";
        public long apkSize = 0L;
    }

    public interface Callback {
        void onResult(UpdateInfo info);
    }

    public interface DownloadCallback {
        void onProgress(int percent, long bytes, long total);
        void onDone(File file, String error);
    }

    private UpdateManager() {
    }

    public static String currentVersion(Context ctx) {
        return PremiumUi.appVersion(ctx);
    }

    private static int leadingInt(String s) {
        if (s == null) {
            return 0;
        }
        int v = 0;
        int digits = 0;
        for (int i = 0; i < s.length(); i++) {
            char ch = s.charAt(i);
            if (ch >= '0' && ch <= '9') {
                v = v * 10 + (ch - '0');
                digits++;
            } else {
                break;
            }
        }
        return digits == 0 ? 0 : v;
    }

    /** True when latestTag is a newer version than current. */
    public static boolean isNewer(String latestTag, String current) {
        if (latestTag == null) {
            return false;
        }
        String l = latestTag.trim();
        String c = current == null ? "0" : current.trim();
        if (l.startsWith("v") || l.startsWith("V")) {
            l = l.substring(1);
        }
        if (c.startsWith("v") || c.startsWith("V")) {
            c = c.substring(1);
        }
        int dash = l.indexOf('-');
        if (dash > 0) {
            l = l.substring(0, dash);
        }
        int cdash = c.indexOf('-');
        if (cdash > 0) {
            c = c.substring(0, cdash);
        }
        String[] la = l.split("\\.");
        String[] ca = c.split("\\.");
        int n = Math.max(la.length, ca.length);
        for (int i = 0; i < n; i++) {
            int a = i < la.length ? leadingInt(la[i]) : 0;
            int b = i < ca.length ? leadingInt(ca[i]) : 0;
            if (a > b) {
                return true;
            }
            if (a < b) {
                return false;
            }
        }
        return false;
    }

    public static String stripV(String version) {
        if (version == null) {
            return "";
        }
        String v = version.trim();
        if (v.startsWith("v") || v.startsWith("V")) {
            return v.substring(1);
        }
        return v;
    }

    private static HttpURLConnection open(String url, String accept) throws IOException {
        HttpURLConnection conn = (HttpURLConnection) new URL(url).openConnection();
        conn.setConnectTimeout(20000);
        conn.setReadTimeout(30000);
        conn.setRequestProperty("User-Agent", "MahaanTokenSupport-Updater");
        conn.setRequestProperty("Accept", accept);
        return conn;
    }

    /** Opens a URL following up to 6 redirects. */
    private static HttpURLConnection openFollow(String url, String accept) throws IOException {
        String current = url;
        for (int i = 0; i < 7; i++) {
            HttpURLConnection conn = open(current, accept);
            int code = conn.getResponseCode();
            if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                String loc = conn.getHeaderField("Location");
                conn.disconnect();
                if (loc == null || loc.length() == 0) {
                    throw new IOException("Redirect without location");
                }
                if (loc.startsWith("/")) {
                    URL base = new URL(current);
                    loc = base.getProtocol() + "://" + base.getHost() + loc;
                }
                current = loc;
                continue;
            }
            return conn;
        }
        throw new IOException("Too many redirects");
    }

    private static String readAll(InputStream in) throws IOException {
        try {
            java.io.ByteArrayOutputStream bos = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int r;
            while ((r = in.read(buf)) > 0) {
                bos.write(buf, 0, r);
            }
            return new String(bos.toByteArray(), "UTF-8");
        } finally {
            try {
                in.close();
            } catch (Throwable ignored) {
            }
        }
    }

    public static void check(Context ctx, final Callback cb) {
        final Context app = ctx.getApplicationContext();
        final String current = currentVersion(app);
        new Thread(new Runnable() {
            @Override
            public void run() {
                final UpdateInfo info = new UpdateInfo();
                HttpURLConnection conn = null;
                try {
                    conn = openFollow(API_URL, "application/vnd.github+json");
                    int code = conn.getResponseCode();
                    if (code == 404) {
                        info.noRelease = true;
                    } else if (code != 200) {
                        throw new IOException("GitHub HTTP " + code);
                    } else {
                        String body = readAll(conn.getInputStream());
                        JSONObject json = new JSONObject(body);
                        info.version = json.optString("tag_name", "");
                        info.notes = json.optString("body", "");
                        info.htmlUrl = json.optString("html_url", "");
                        JSONArray assets = json.optJSONArray("assets");
                        if (assets != null) {
                            String fallback = "";
                            for (int i = 0; i < assets.length(); i++) {
                                JSONObject a = assets.getJSONObject(i);
                                String name = a.optString("name", "");
                                String dl = a.optString("browser_download_url", "");
                                String lower = name.toLowerCase(Locale.US);
                                if (lower.endsWith(".apk") && dl.length() > 0) {
                                    if (lower.contains("tokensupport") || lower.contains("gmailclone") || lower.contains("mahaan")) {
                                        info.apkUrl = dl;
                                        info.apkSize = a.optLong("size", 0L);
                                        break;
                                    }
                                    if (fallback.length() == 0) {
                                        fallback = dl;
                                        info.apkSize = a.optLong("size", 0L);
                                    }
                                }
                            }
                            if (info.apkUrl.length() == 0) {
                                info.apkUrl = fallback;
                            }
                        }
                        info.available = info.version.length() > 0 && info.apkUrl.length() > 0 && isNewer(info.version, current);
                    }
                } catch (Throwable t) {
                    info.error = true;
                    info.errorMessage = String.valueOf(t.getMessage());
                } finally {
                    if (conn != null) {
                        conn.disconnect();
                    }
                }
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (cb != null) {
                                cb.onResult(info);
                            }
                        } catch (Throwable ignored) {
                        }
                    }
                });
            }
        }).start();
    }

    private static String safeName(String version) {
        StringBuilder sb = new StringBuilder();
        String v = stripV(version);
        for (int i = 0; i < v.length() && sb.length() < 24; i++) {
            char ch = v.charAt(i);
            if ((ch >= '0' && ch <= '9') || (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z') || ch == '.' || ch == '-') {
                sb.append(ch);
            }
        }
        return sb.length() == 0 ? "latest" : sb.toString();
    }

    public static void downloadAndInstall(final Activity activity, final UpdateInfo info, final DownloadCallback cb) {
        if (activity == null || info == null || info.apkUrl == null || info.apkUrl.length() == 0) {
            if (cb != null) {
                cb.onDone(null, "Missing update URL");
            }
            return;
        }
        final Context app = activity.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                File out = null;
                String err = null;
                HttpURLConnection conn = null;
                FileOutputStream fos = null;
                InputStream in = null;
                try {
                    File dir = new File(app.getCacheDir(), "updates");
                    if (!dir.exists() && !dir.mkdirs()) {
                        throw new IOException("Cannot create update folder");
                    }
                    out = new File(dir, "mahaan-update-" + safeName(info.version) + ".apk");
                    conn = openFollow(info.apkUrl, "application/octet-stream");
                    int code = conn.getResponseCode();
                    if (code != 200) {
                        throw new IOException("Download HTTP " + code);
                    }
                    long total = info.apkSize > 0 ? info.apkSize : conn.getContentLengthLong();
                    in = conn.getInputStream();
                    fos = new FileOutputStream(out);
                    byte[] buf = new byte[16384];
                    long done = 0L;
                    int lastPct = -1;
                    int r;
                    while ((r = in.read(buf)) > 0) {
                        fos.write(buf, 0, r);
                        done += r;
                        int pct = total > 0 ? (int) (done * 100L / total) : -1;
                        if (pct != lastPct) {
                            lastPct = pct;
                            if (cb != null) {
                                final int fp = pct;
                                final long fd = done;
                                final long ft = total;
                                MAIN.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        try {
                                            cb.onProgress(fp, fd, ft);
                                        } catch (Throwable ignored) {
                                        }
                                    }
                                });
                            }
                        }
                    }
                    fos.flush();
                    if (out.length() < 10000) {
                        throw new IOException("Downloaded APK is invalid");
                    }
                } catch (Throwable t) {
                    err = String.valueOf(t.getMessage());
                    out = null;
                } finally {
                    try {
                        if (fos != null) {
                            fos.close();
                        }
                    } catch (Throwable ignored) {
                    }
                    try {
                        if (in != null) {
                            in.close();
                        }
                    } catch (Throwable ignored) {
                    }
                    if (conn != null) {
                        conn.disconnect();
                    }
                }
                final File f = out;
                final String e = err;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (e != null || f == null) {
                            if (cb != null) {
                                cb.onDone(null, e == null ? "Download failed" : e);
                            }
                            return;
                        }
                        try {
                            PackageInstallHelper.onActivityResumed(activity);
                            PackageInstallHelper.installApkOrBundle(activity, f, "com.mahaan.tokensupport");
                            if (cb != null) {
                                cb.onDone(f, null);
                            }
                        } catch (Throwable t) {
                            if (cb != null) {
                                cb.onDone(null, String.valueOf(t.getMessage()));
                            }
                        }
                    }
                });
            }
        }).start();
    }

    /** Auto check used by MainActivity / PatchStudio: silent unless an update exists. */
    public static void autoPrompt(final Activity activity) {
        if (activity == null || !LicenseManager.isUnlocked(activity) || autoPromptShowing) {
            return;
        }
        long now = System.currentTimeMillis();
        try {
            android.content.SharedPreferences sp = LanguageManager.prefs(activity);
            String current = currentVersion(activity);
            long last = sp.getLong(PREF_LAST_CHECK_MS, 0L);
            if (!current.equals(sp.getString(PREF_LAST_CHECK_VERSION, ""))) {
                // Freshly installed / updated build: check again on first launch.
                last = 0L;
            }
            if (last != 0L && now - last < AUTO_CHECK_INTERVAL_MS) {
                return;
            }
            sp.edit()
                    .putLong(PREF_LAST_CHECK_MS, now)
                    .putString(PREF_LAST_CHECK_VERSION, current)
                    .apply();
        } catch (Throwable ignored) {
        }
        final Activity act = activity;
        check(act, new Callback() {
            @Override
            public void onResult(final UpdateInfo info) {
                if (info == null || info.error || !info.available || info.apkUrl.length() == 0) {
                    return;
                }
                if (autoPromptShowing || act.isFinishing() || act.isDestroyed()) {
                    return;
                }
                autoPromptShowing = true;
                try {
                    new AlertDialog.Builder(act)
                            .setTitle(LanguageManager.tr(act, "update_available_title") + "  v" + stripV(info.version))
                            .setMessage(LanguageManager.tr(act, "update_available_msg") + "\n\n" + shortNotes(info.notes, 420))
                            .setPositiveButton(LanguageManager.tr(act, "update_now"), new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int which) {
                                    autoPromptShowing = false;
                                    UpdateManager.startUpdate(act, info, null, null);
                                }
                            })
                            .setNegativeButton(LanguageManager.tr(act, "later"), new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface d, int which) {
                                    autoPromptShowing = false;
                                }
                            })
                            .setOnCancelListener(new DialogInterface.OnCancelListener() {
                                @Override
                                public void onCancel(DialogInterface d) {
                                    autoPromptShowing = false;
                                }
                            })
                            .show();
                } catch (Throwable t) {
                    autoPromptShowing = false;
                }
            }
        });
    }

    public static String shortNotes(String notes, int max) {
        if (notes == null) {
            return "";
        }
        String[] lines = notes.replace("\r\n", "\n").replace('\r', '\n').split("\n");
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i].trim();
            while (line.startsWith("#")) {
                line = line.substring(1).trim();
            }
            if (line.startsWith("- ") || line.startsWith("* ")) {
                line = "•  " + line.substring(2).trim();
            }
            line = line.replace("**", "").replace("`", "").replace("__", "").trim();
            if (line.length() == 0) {
                if (sb.length() > 0 && !sb.toString().endsWith("\n\n")) {
                    sb.append('\n');
                }
                continue;
            }
            if (sb.length() > 0 && sb.charAt(sb.length() - 1) != '\n') {
                sb.append('\n');
            }
            sb.append(line).append('\n');
        }
        String n = sb.toString().trim();
        if (n.length() > max) {
            int cut = n.lastIndexOf('\n', max);
            if (cut < max * 2 / 3) {
                cut = max;
            }
            n = n.substring(0, cut).trim() + "…";
        }
        return n;
    }

    /**
     * Downloads the update and launches the installer. When statusView is
     * non-null its text is updated with progress in the current language.
     */
    public static void startUpdate(final Activity activity, final UpdateInfo info, final TextView statusView, final TextView actionButton) {
        if (activity == null || info == null) {
            return;
        }
        if (actionButton != null) {
            actionButton.setEnabled(false);
            actionButton.setAlpha(0.6f);
        }
        if (statusView != null) {
            statusView.setText(LanguageManager.tr(activity, "update_downloading") + "  0%");
        }
        Toast.makeText(activity, LanguageManager.tr(activity, "update_downloading"), Toast.LENGTH_LONG).show();
        downloadAndInstall(activity, info, new DownloadCallback() {
            @Override
            public void onProgress(final int percent, long bytes, long total) {
                if (statusView != null && percent >= 0) {
                    statusView.setText(LanguageManager.tr(activity, "update_downloading") + "  " + percent + "%");
                }
            }

            @Override
            public void onDone(final File file, final String error) {
                if (error != null) {
                    if (actionButton != null) {
                        actionButton.setEnabled(true);
                        actionButton.setAlpha(1.0f);
                    }
                    if (statusView != null) {
                        statusView.setText(LanguageManager.tr(activity, "update_failed") + ": " + error);
                    }
                    if (activity != null && !activity.isFinishing()) {
                        Toast.makeText(activity, LanguageManager.tr(activity, "update_failed") + ": " + error, Toast.LENGTH_LONG).show();
                    }
                    return;
                }
                if (statusView != null) {
                    statusView.setText(LanguageManager.tr(activity, "update_downloaded"));
                }
                if (actionButton != null) {
                    actionButton.setEnabled(true);
                    actionButton.setAlpha(1.0f);
                    actionButton.setText(LanguageManager.tr(activity, "update_install_again"));
                }
                if (activity != null && !activity.isFinishing()) {
                    Toast.makeText(activity, LanguageManager.tr(activity, "update_downloaded"), Toast.LENGTH_LONG).show();
                }
            }
        });
    }
}
