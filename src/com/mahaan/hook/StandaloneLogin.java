package com.mahaan.hook;

import android.app.Activity;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.util.Log;
import android.widget.Toast;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.SocketTimeoutException;
import java.net.URLDecoder;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.Map;
import org.json.JSONObject;

/**
 * Standalone on-device Gmail sign-in for patched clones.
 *
 * When a patched clone runs on a phone WITHOUT the patcher app (so the
 * shared token provider is unavailable) and no saved token file exists,
 * this opens the Google OAuth page in the browser on that same phone.
 * Google redirects back to the same localhost address the patcher app
 * uses, a tiny local server inside the clone captures the id_token and
 * saves it as web_google_token.txt (the file MahaanHook already reads).
 * The next sign-in attempt in the clone then logs in with that token.
 *
 * Non-blocking and fail-safe by design: ensure() never waits, never
 * throws and never freezes the clone's UI thread — it only kicks off
 * the browser capture in the background and returns null. Every error
 * path falls back to the previous behaviour (no token).
 */
public final class StandaloneLogin {
    private static final String TAG = "MahaanStandalone";
    private static final int PORT = 43213;
    private static final long TIMEOUT_MS = 180000L;
    private static final long COOLDOWN_MS = 10000L;

    private static volatile boolean capturing;
    private static volatile long lastFailAt;
    private static volatile String capToken;
    private static volatile String capEmail;
    private static volatile ServerSocket server;

    private StandaloneLogin() {
    }

    private static boolean isExplicitApi(String api) {
        return "getSignInIntent".equals(api) || "OneTap".equals(api) || "CredMgr".equals(api)
                || "MahaanHelper".equals(api) || "IntentContract".equals(api)
                || "AuthUtil".equals(api) || "GoogleSignIn".equals(api);
    }

    private static volatile long lastDbgToastMs;

    private static void toast(final Context ctx, final String msg) {
        try {
            lastDbgToastMs = System.currentTimeMillis();
            final Context c = ctx != null && ctx.getApplicationContext() != null
                    ? ctx.getApplicationContext() : ctx;
            if (c == null) {
                return;
            }
            new Handler(Looper.getMainLooper()).post(new Runnable() {
                @Override
                public void run() {
                    try {
                        Toast.makeText(c, msg, Toast.LENGTH_LONG).show();
                    } catch (Throwable ignored) {
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    private static void dbg(Context ctx, String msg) {
        try {
            if (ctx == null) {
                return;
            }
            File dir = ctx.getExternalFilesDir(null);
            if (dir == null) {
                return;
            }
            File f = new File(dir, "mahaan_standalone.log");
            FileOutputStream fos = new FileOutputStream(f, true);
            String line = System.currentTimeMillis() + " " + msg + "\n";
            fos.write(line.getBytes(StandardCharsets.UTF_8));
            fos.close();
        } catch (Throwable ignored) {
        }
    }

    public static String[] ensure(Context ctx, String clientId, String api) {
        try {
            if (ctx == null || clientId == null || clientId.trim().isEmpty()) {
                return null;
            }
            clientId = clientId.trim();
            Context appCtx = ctx.getApplicationContext();
            if (appCtx == null) {
                appCtx = ctx;
            }
            dbg(appCtx, "ensure api=" + api + " clientLen=" + clientId.length()
                    + " capturing=" + capturing);
            if (!isExplicitApi(api)) {
                // Passive checks (last-account, silent sign-in, token
                // fetch) must never pop a browser or claim the capture.
                return null;
            }
            toast(appCtx, "DBG ensure " + api + " cl=" + clientId.length() + " cap=" + capturing);
            synchronized (StandaloneLogin.class) {
                if (capToken != null) {
                    if (!isExpired(new String[] { capToken, capEmail })) {
                        return new String[] { capToken, capEmail };
                    }
                    capToken = null;
                    capEmail = null;
                }
                if (capturing) {
                    return null;
                }
                long now = System.currentTimeMillis();
                if (lastFailAt > 0 && now - lastFailAt < COOLDOWN_MS) {
                    return null;
                }
                capturing = true;
            }
            startCapture(appCtx, clientId);
            // Non-blocking: the token lands in web_google_token.txt, so
            // the next sign-in tap in the clone logs in immediately.
            return null;
        } catch (Throwable t) {
            synchronized (StandaloneLogin.class) {
                capturing = false;
                lastFailAt = System.currentTimeMillis();
            }
            return null;
        }
    }

    private static Activity topActivity() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object thread = at.getMethod("currentActivityThread").invoke(null);
            Field f = at.getDeclaredField("mActivities");
            f.setAccessible(true);
            Object val = f.get(thread);
            if (!(val instanceof Map)) {
                return null;
            }
            Activity fallback = null;
            for (Object rec : ((Map<?, ?>) val).values()) {
                try {
                    Field af = rec.getClass().getDeclaredField("activity");
                    af.setAccessible(true);
                    Object a = af.get(rec);
                    if (a instanceof Activity) {
                        Activity act = (Activity) a;
                        if (!act.isFinishing() && !act.isDestroyed()) {
                            if (act.hasWindowFocus()) {
                                return act;
                            }
                            if (fallback == null) {
                                fallback = act;
                            }
                        }
                    }
                } catch (Throwable ignored) {
                }
            }
            return fallback;
        } catch (Throwable t) {
            return null;
        }
    }

    private static void startCapture(final Context ctx, final String clientId) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                serve(ctx);
            }
        });
        t.setDaemon(true);
        t.start();
        try {
            String url = "https://accounts.google.com/o/oauth2/v2/auth?client_id="
                    + Uri.encode(clientId)
                    + "&redirect_uri=" + Uri.encode("http://localhost:43213")
                    + "&response_type=" + Uri.encode("id_token token")
                    + "&scope=" + Uri.encode("openid email profile")
                    + "&nonce=mahaan" + System.currentTimeMillis()
                    + "&prompt=select_account";
            Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            boolean launched = false;
            Activity act = topActivity();
            if (act != null) {
                try {
                    Intent i2 = new Intent(intent);
                    i2.setFlags(0);
                    act.startActivity(i2);
                    launched = true;
                    dbg(ctx, "browser via activity " + act.getClass().getSimpleName());
                    toast(ctx, "DBG browser via activity");
                } catch (Throwable e1) {
                    dbg(ctx, "activity launch failed: " + e1);
                }
            }
            if (!launched) {
                try {
                    Intent i3 = new Intent(intent);
                    i3.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    PendingIntent pi = PendingIntent.getActivity(ctx, 4242, i3,
                            PendingIntent.FLAG_IMMUTABLE | PendingIntent.FLAG_UPDATE_CURRENT);
                    pi.send();
                    launched = true;
                    dbg(ctx, "browser via PendingIntent");
                    toast(ctx, "DBG browser via PendingIntent");
                } catch (Throwable e2) {
                    dbg(ctx, "PendingIntent launch failed: " + e2);
                }
            }
            if (!launched) {
                Intent i4 = new Intent(intent);
                i4.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                ctx.startActivity(i4);
                launched = true;
                dbg(ctx, "browser via app context");
                toast(ctx, "DBG browser via appctx");
            }
            if (!launched) {
                throw new IllegalStateException("no launch method worked");
            }
        } catch (Throwable e) {
            dbg(ctx, "browser intent FAILED: " + e);
            toast(ctx, "DBG browser FAILED " + e.getClass().getSimpleName());
            Log.w(TAG, "could not open browser: " + e);
            stopServer();
            synchronized (StandaloneLogin.class) {
                capturing = false;
                lastFailAt = System.currentTimeMillis();
            }
        }
    }

    private static void serve(Context ctx) {
        ServerSocket ss = null;
        try {
            ss = new ServerSocket();
            ss.setReuseAddress(true);
            ss.bind(new InetSocketAddress("127.0.0.1", PORT));
            ss.setSoTimeout(3000);
            server = ss;
            dbg(ctx, "capture server bound on " + PORT);
            long deadline = System.currentTimeMillis() + TIMEOUT_MS;
            while (System.currentTimeMillis() < deadline && capToken == null) {
                Socket sock;
                try {
                    sock = ss.accept();
                } catch (SocketTimeoutException timeout) {
                    continue;
                }
                try {
                    handle(ctx, sock);
                } catch (Throwable ignored) {
                } finally {
                    try {
                        sock.close();
                    } catch (Throwable ignored) {
                    }
                }
                if (capToken != null) {
                    break;
                }
            }
        } catch (Throwable e) {
            dbg(ctx, "capture server stopped: " + e);
            Log.w(TAG, "capture server stopped: " + e);
        } finally {
            try {
                if (ss != null) {
                    ss.close();
                }
            } catch (Throwable ignored) {
            }
            if (server == ss) {
                server = null;
            }
            synchronized (StandaloneLogin.class) {
                capturing = false;
                if (capToken == null) {
                    lastFailAt = System.currentTimeMillis();
                }
            }
        }
    }

    private static void handle(Context ctx, Socket sock) throws Exception {
        InputStream in = sock.getInputStream();
        ByteArrayOutputStream headBuf = new ByteArrayOutputStream();
        int state = 0;
        byte[] one = new byte[1];
        int b;
        while ((b = readOne(in, one)) != -1) {
            headBuf.write(one[0]);
            if (state == 0 && b == '\r') state = 1;
            else if (state == 1 && b == '\n') state = 2;
            else if (state == 2 && b == '\r') state = 3;
            else if (state == 3 && b == '\n') break;
            else state = 0;
            if (headBuf.size() > 65536) break;
        }
        String head = new String(headBuf.toByteArray(), StandardCharsets.ISO_8859_1);
        String firstLine = head;
        int nl = firstLine.indexOf('\n');
        if (nl >= 0) {
            firstLine = firstLine.substring(0, nl);
        }
        firstLine = firstLine.trim();
        String method = "";
        String path = "";
        String[] parts = firstLine.split(" ");
        if (parts.length >= 2) {
            method = parts[0].trim().toUpperCase();
            path = parts[1].trim();
        }
        int contentLength = 0;
        String lower = head.toLowerCase();
        int ci = lower.indexOf("content-length:");
        if (ci >= 0) {
            int start = ci + "content-length:".length();
            int end = lower.indexOf('\n', start);
            if (end > start) {
                try {
                    contentLength = Integer.parseInt(lower.substring(start, end).trim());
                } catch (Throwable ignored) {
                }
            }
        }
        String body = "";
        if (contentLength > 0 && contentLength < 1048576) {
            byte[] buf = new byte[contentLength];
            int off = 0;
            while (off < contentLength) {
                int r = in.read(buf, off, contentLength - off);
                if (r < 0) break;
                off += r;
            }
            body = new String(buf, 0, off, StandardCharsets.UTF_8);
        }
        OutputStream out = sock.getOutputStream();
        if ("POST".equals(method) && path.startsWith("/capture")) {
            String token = extractParam(body, "id_token");
            if (token == null || token.isEmpty()) {
                token = extractParam(body, "credential");
            }
            if (looksJwt(token)) {
                String email = jwtEmail(token);
                saveTokenFiles(ctx, token, email);
                capToken = token;
                capEmail = email;
                dbg(ctx, "token captured email=" + email);
                respond(out, "application/json", "{\"ok\":true,\"email\":" + jsonStr(email) + "}");
                return;
            }
            respond(out, "application/json", "{\"ok\":false,\"error\":\"No token in sign-in data\"}");
            return;
        }
        if (path.contains("favicon")) {
            respond(out, "text/plain", "not found");
            return;
        }
        respond(out, "text/html", capturePage());
    }

    private static int readOne(InputStream in, byte[] one) throws Exception {
        int r = in.read(one, 0, 1);
        return r < 0 ? -1 : (one[0] & 0xFF);
    }

    private static void respond(OutputStream out, String type, String body) throws Exception {
        byte[] payload = body.getBytes(StandardCharsets.UTF_8);
        String head = "HTTP/1.1 200 OK\r\nContent-Type: " + type + "; charset=utf-8\r\nContent-Length: "
                + payload.length + "\r\nConnection: close\r\nCache-Control: no-store\r\n\r\n";
        out.write(head.getBytes(StandardCharsets.ISO_8859_1));
        out.write(payload);
        out.flush();
    }

    private static String capturePage() {
        return "<!doctype html><html><head><meta charset=\"utf-8\">"
                + "<meta name=\"viewport\" content=\"width=device-width,initial-scale=1\">"
                + "<title>Signing in</title><style>"
                + "body{margin:0;font-family:system-ui,sans-serif;background:#F5F2FA;color:#1B1335}"
                + ".card{max-width:460px;margin:28px auto;background:#fff;border-radius:18px;padding:22px;box-shadow:0 8px 24px rgba(42,20,144,.16)}"
                + "h2{margin:0 0 8px;font-size:20px}#s{font-size:14px;color:#555}</style></head><body>"
                + "<div class=\"card\"><h2>Signing in with Google</h2><p id=\"s\">Please wait...</p></div>"
                + "<script>(function(){var s=document.getElementById('s');"
                + "var data=location.hash||location.search||'';"
                + "if(!data){s.textContent='No sign-in data. Please go back and try again in the app.';return;}"
                + "fetch('/capture',{method:'POST',headers:{'Content-Type':'text/plain'},body:data})"
                + ".then(function(r){return r.json();})"
                + ".then(function(j){if(j&&j.ok){s.textContent='Login successful! Return to the app and tap Gmail login again.';}"
                + "else{s.textContent='Login failed: '+((j&&j.error)||'unknown');}})"
                + ".catch(function(e){s.textContent='Capture failed: '+e;});"
                + "})();</script></body></html>";
    }

    private static String extractParam(String body, String name) {
        if (body == null) {
            return null;
        }
        String key = name + "=";
        int i = body.indexOf(key);
        if (i < 0) {
            return null;
        }
        int start = i + key.length();
        int end = body.indexOf('&', start);
        if (end < 0) {
            end = body.length();
        }
        String val = body.substring(start, end).trim();
        try {
            val = URLDecoder.decode(val, "UTF-8");
        } catch (Throwable ignored) {
        }
        return val;
    }

    private static boolean looksJwt(String token) {
        if (token == null || token.length() < 20) {
            return false;
        }
        int first = token.indexOf('.');
        int last = token.lastIndexOf('.');
        return first > 0 && last > first;
    }

    private static String jwtEmail(String token) {
        try {
            String[] parts = token.split("\\.");
            if (parts.length < 2) {
                return "";
            }
            String payload = parts[1];
            int rem = payload.length() % 4;
            if (rem == 2) {
                payload += "==";
            } else if (rem == 3) {
                payload += "=";
            } else if (rem == 1) {
                return "";
            }
            byte[] decoded = Base64.decode(payload, Base64.URL_SAFE);
            String json = new String(decoded, StandardCharsets.UTF_8);
            JSONObject obj = new JSONObject(json);
            String email = obj.optString("email", "");
            return email == null ? "" : email.trim();
        } catch (Throwable t) {
            return "";
        }
    }

    public static boolean isExpired(String[] arr) {
        long exp = jwtExp(arr != null && arr.length > 0 ? arr[0] : null);
        return exp > 0 && exp * 1000L < System.currentTimeMillis();
    }

    public static boolean isExpired(Context ctx, String[] arr) {
        boolean r = isExpired(arr);
        if (r) {
            toast(ctx, "DBG token EXPIRED exp=" + jwtExp(arr != null && arr.length > 0 ? arr[0] : null));
        }
        return r;
    }

    private static long jwtExp(String token) {
        try {
            if (token == null) {
                return -1L;
            }
            String[] parts = token.split("\\.");
            if (parts.length < 2) {
                return -1L;
            }
            String payload = parts[1];
            int rem = payload.length() % 4;
            if (rem == 2) {
                payload += "==";
            } else if (rem == 3) {
                payload += "=";
            } else if (rem == 1) {
                return -1L;
            }
            byte[] decoded = Base64.decode(payload, Base64.URL_SAFE);
            JSONObject obj = new JSONObject(new String(decoded, StandardCharsets.UTF_8));
            return obj.optLong("exp", 0L);
        } catch (Throwable t) {
            return -1L;
        }
    }

    private static void saveTokenFiles(Context ctx, String token, String email) {
        String content = token + "\n" + (email == null ? "" : email) + "\n";
        File[] dirs = new File[2];
        try {
            dirs[0] = ctx.getExternalFilesDir(null);
        } catch (Throwable ignored) {
        }
        try {
            dirs[1] = ctx.getFilesDir();
        } catch (Throwable ignored) {
        }
        for (File dir : dirs) {
            if (dir == null) {
                continue;
            }
            try {
                File f = new File(dir, "web_google_token.txt");
                FileOutputStream fos = new FileOutputStream(f);
                fos.write(content.getBytes(StandardCharsets.UTF_8));
                fos.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private static String jsonStr(String s) {
        if (s == null) {
            return "\"\"";
        }
        StringBuilder sb = new StringBuilder();
        sb.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '"' || c == '\\') {
                sb.append('\\');
            }
            sb.append(c);
        }
        sb.append('"');
        return sb.toString();
    }

    private static void stopServer() {
        try {
            ServerSocket ss = server;
            if (ss != null) {
                ss.close();
            }
        } catch (Throwable ignored) {
        }
    }
}
