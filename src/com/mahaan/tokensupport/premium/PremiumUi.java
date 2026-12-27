package com.mahaan.tokensupport.premium;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mahaan.tokensupport.ui.UiTheme;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * Runtime UI enhancer: premium branded header, Settings entry point, live
 * language translation and the premium license-key gate.
 */
public final class PremiumUi {
    public static final String PREMIUM_VERSION = "18.0";
    private static final String TAG_SETTINGS_BTN = "premium_settings_btn";
    private static final String TAG_BADGE = "premium_header_badge";
    private static final String TAG_GATE = "premium_lock_overlay";
    private static final Map<View, Boolean> HOOKED_ROOTS = new WeakHashMap<View, Boolean>();
    private static final Map<TextView, String[]> TEXT_STATE = new WeakHashMap<TextView, String[]>();
    private static boolean translating = false;

    private PremiumUi() {
    }

    public static int dp(Activity a, int v) {
        return Math.round(v * a.getResources().getDisplayMetrics().density);
    }

    /** Real installed version name (e.g. 17.1 or 17.1.4 from CI builds). */
    public static String appVersion(Context ctx) {
        if (ctx == null) {
            return PREMIUM_VERSION;
        }
        try {
            String v = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0).versionName;
            if (v != null && v.length() > 0) {
                return v;
            }
        } catch (Throwable ignored) {
        }
        return PREMIUM_VERSION;
    }

    public static void openSettings(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            activity.startActivity(new Intent(activity, SettingsActivity.class));
        } catch (Throwable ignored) {
        }
    }

    /** Called right after setContentView() in MainActivity / PatchStudio. */
    public static void install(Activity activity, View root) {
        if (activity == null) {
            return;
        }
        try {
            LicenseManager.rememberContext(activity);
            if (root != null) {
                enhanceHeader(activity, root);
                attachTranslation(activity, root);
            }
            LicenseManager.isUnlocked(activity);
            refreshHeaderBadge(activity);
        } catch (Throwable ignored) {
        }
    }

    /** Called from onResume() of MainActivity / PatchStudio. */
    public static void onResume(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            LicenseManager.rememberContext(activity);
            View decor = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (decor != null) {
                translateTree(activity, decor);
            }
            refreshHeaderBadge(activity);
            if (LicenseManager.isUnlocked(activity)) {
                UpdateManager.autoPrompt(activity);
            }
        } catch (Throwable ignored) {
        }
    }

    /* ---------------- Header enhancement ---------------- */

    private static void enhanceHeader(final Activity activity, View root) {
        if (!(root instanceof ViewGroup) || ((ViewGroup) root).getChildCount() == 0) {
            return;
        }
        View first = ((ViewGroup) root).getChildAt(0);
        if (!(first instanceof LinearLayout)) {
            return;
        }
        final LinearLayout header = (LinearLayout) first;
        if (header.getOrientation() != LinearLayout.HORIZONTAL) {
            return;
        }
        TextView title = null;
        TextView subtitle = null;
        for (int i = 0; i < header.getChildCount(); i++) {
            View c = header.getChildAt(i);
            if (c instanceof ViewGroup) {
                ViewGroup vg = (ViewGroup) c;
                for (int j = 0; j < vg.getChildCount(); j++) {
                    View cc = vg.getChildAt(j);
                    if (cc instanceof TextView) {
                        String tx = String.valueOf(((TextView) cc).getText());
                        if (tx.contains("Mahaan Token Studio") || tx.contains("Gmail Clone Patch")) {
                            title = (TextView) cc;
                        } else if (tx.contains("No-Shizuku") || tx.startsWith("Premium Studio")) {
                            subtitle = (TextView) cc;
                        }
                    }
                }
            }
        }
        if (title == null) {
            return;
        }
        title.setText("Gmail Clone Patch -Token Support");
        title.setTextSize(2, 17.5f);
        title.setMaxLines(2);
        title.setLineSpacing(dp(activity, 1), 1.0f);
        if (subtitle != null) {
            subtitle.setText("Premium Studio  ·  v" + appVersion(activity));
            subtitle.setTextColor(0xCCFFFFFF);
        }

        if (header.findViewWithTag(TAG_BADGE) == null) {
            TextView badge = new TextView(activity);
            badge.setTag(TAG_BADGE);
            badge.setTextSize(2, 10.5f);
            badge.setTypeface(Typeface.DEFAULT_BOLD);
            badge.setLetterSpacing(0.08f);
            badge.setGravity(Gravity.CENTER);
            badge.setPadding(dp(activity, 7), dp(activity, 5), dp(activity, 7), dp(activity, 5));
            badge.setElevation(dp(activity, 1));
            badge.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openSettings(activity);
                }
            });
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.gravity = Gravity.CENTER_VERTICAL;
            blp.setMargins(0, 0, dp(activity, 6), 0);
            header.addView(badge, findScanIndex(header), blp);
        }
        styleBadge(activity, (TextView) header.findViewWithTag(TAG_BADGE));

        if (header.findViewWithTag(TAG_SETTINGS_BTN) == null) {
            TextView btn = new TextView(activity);
            btn.setText("⚙");
            btn.setTextSize(2, 20.0f);
            btn.setTypeface(Typeface.DEFAULT_BOLD);
            btn.setTextColor(0xFFFFFFFF);
            btn.setGravity(Gravity.CENTER);
            btn.setIncludeFontPadding(false);
            int padH = dp(activity, 10);
            int padV = dp(activity, 7);
            btn.setPadding(padH, padV, padH, padV);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(0x33FFFFFF);
            bg.setCornerRadius(dp(activity, 14));
            bg.setStroke(dp(activity, 1), 0x66FFFFFF);
            btn.setBackground(bg);
            btn.setTag(TAG_SETTINGS_BTN);
            btn.setElevation(dp(activity, 1));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.gravity = Gravity.CENTER_VERTICAL;
            lp.setMargins(0, 0, dp(activity, 8), 0);
            btn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    openSettings(activity);
                }
            });
            header.addView(btn, findScanIndex(header), lp);
        }
    }

    private static int findScanIndex(ViewGroup header) {
        int insertAt = header.getChildCount();
        for (int i = 0; i < header.getChildCount(); i++) {
            View c = header.getChildAt(i);
            if (c instanceof TextView) {
                String tx = String.valueOf(((TextView) c).getText());
                if (tx.contains("Scan") || tx.contains("स्कैन") || tx.contains("স্ক্যান")) {
                    insertAt = i;
                    break;
                }
            }
        }
        return insertAt;
    }

    private static void styleBadge(Activity activity, TextView badge) {
        if (badge == null) {
            return;
        }
        boolean unlocked = LicenseManager.isUnlocked(activity);
        GradientDrawable g = new GradientDrawable();
        g.setCornerRadius(dp(activity, 20));
        if (unlocked) {
            g.setColors(new int[] { 0xFFFFE082, 0xFFFFB300 });
            g.setOrientation(GradientDrawable.Orientation.LEFT_RIGHT);
            g.setStroke(dp(activity, 1), 0xFFFFF3C4);
            badge.setText("PRO");
            badge.setTextColor(0xFF3A2A00);
        } else {
            g.setColor(0x33FFFFFF);
            g.setStroke(dp(activity, 1), 0x66FFFFFF);
            badge.setText("🔒");
            badge.setTextColor(0xFFFFFFFF);
        }
        badge.setBackground(g);
    }

    public static void refreshHeaderBadge(Activity activity) {
        try {
            View decor = activity.getWindow() == null ? null : activity.getWindow().getDecorView();
            if (decor == null) {
                return;
            }
            View badge = decor.findViewWithTag(TAG_BADGE);
            if (badge instanceof TextView) {
                styleBadge(activity, (TextView) badge);
            }
        } catch (Throwable ignored) {
        }
    }

    /* ---------------- Premium license gate ---------------- */

    public static void updateGate(Activity activity) {
        if (activity == null) {
            return;
        }
        try {
            ViewGroup content = (ViewGroup) activity.findViewById(android.R.id.content);
            if (content == null) {
                return;
            }
            View existing = content.findViewWithTag(TAG_GATE);
            boolean unlocked = LicenseManager.isUnlocked(activity);
            if (unlocked) {
                if (existing != null) {
                    content.removeView(existing);
                }
                return;
            }
            String lang = LanguageManager.getLanguage(activity);
            String existingLang = existing == null ? null : String.valueOf(existing.getContentDescription());
            if (existing != null) {
                if (("gate:" + lang).equals(existingLang)) {
                    existing.bringToFront();
                    return;
                }
                content.removeView(existing);
            }
            View overlay = buildGate(activity);
            overlay.setTag(TAG_GATE);
            overlay.setContentDescription("gate:" + lang);
            content.addView(overlay, new FrameLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            overlay.bringToFront();
        } catch (Throwable ignored) {
        }
    }

    private static View buildGate(final Activity a) {
        final int match = ViewGroup.LayoutParams.MATCH_PARENT;
        final int wrap = ViewGroup.LayoutParams.WRAP_CONTENT;
        if (a.getWindow() != null) {
            a.getWindow().setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);
        }

        ScrollView scroll = new ScrollView(a);
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(UiTheme.bg(a));
        scroll.setClickable(true);
        scroll.setFocusable(true);
        scroll.setVerticalScrollBarEnabled(false);
        scroll.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
            }
        });

        LinearLayout root = new LinearLayout(a);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setGravity(Gravity.CENTER_HORIZONTAL);
        root.setPadding(dp(a, 22), dp(a, 26), dp(a, 22), dp(a, 30));
        scroll.addView(root, new ScrollView.LayoutParams(match, wrap));

        // Top row: brand + settings shortcut
        LinearLayout topRow = new LinearLayout(a);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView brand = new TextView(a);
        brand.setText("Gmail Clone Patch -Token Support");
        brand.setTextSize(2, 13.5f);
        brand.setTypeface(Typeface.DEFAULT_BOLD);
        brand.setTextColor(UiTheme.accent(a));
        brand.setLineSpacing(dp(a, 1), 1.05f);
        LinearLayout.LayoutParams brandLp = new LinearLayout.LayoutParams(0, wrap, 1.0f);
        topRow.addView(brand, brandLp);
        TextView settingsBtn = new TextView(a);
        settingsBtn.setText("⚙  " + LanguageManager.tr(a, "settings"));
        settingsBtn.setTextSize(2, 12.0f);
        settingsBtn.setTypeface(Typeface.DEFAULT_BOLD);
        settingsBtn.setTextColor(UiTheme.accent(a));
        settingsBtn.setGravity(Gravity.CENTER);
        settingsBtn.setPadding(dp(a, 12), dp(a, 8), dp(a, 12), dp(a, 8));
        GradientDrawable sbg = new GradientDrawable();
        sbg.setColor(UiTheme.accentSoft(a));
        sbg.setCornerRadius(dp(a, 18));
        sbg.setStroke(dp(a, 1), UiTheme.accentAlpha(a, 70));
        settingsBtn.setBackground(new RippleDrawable(ColorStateList.valueOf(UiTheme.accentAlpha(a, 50)), sbg, null));
        settingsBtn.setClickable(true);
        settingsBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openSettings(a);
            }
        });
        topRow.addView(settingsBtn);
        root.addView(topRow, new LinearLayout.LayoutParams(match, wrap));

        // Crown medallion
        TextView crown = new TextView(a);
        crown.setText("👑");
        crown.setTextSize(2, 34.0f);
        crown.setGravity(Gravity.CENTER);
        crown.setIncludeFontPadding(false);
        GradientDrawable cg = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[] { 0xFFFFF3C4, 0xFFFFD54F, 0xFFFFB300 });
        cg.setShape(GradientDrawable.OVAL);
        cg.setStroke(dp(a, 3), 0xFFFFFFFF);
        crown.setBackground(cg);
        crown.setElevation(dp(a, 8));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(dp(a, 92), dp(a, 92));
        clp.topMargin = dp(a, 26);
        crown.setLayoutParams(clp);
        root.addView(crown);

        // Titles
        TextView title = new TextView(a);
        title.setText(LanguageManager.tr(a, "premium_locked_title"));
        title.setTextSize(2, 23.0f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(UiTheme.textPrimary(a));
        title.setGravity(Gravity.CENTER);
        title.setPadding(0, dp(a, 16), 0, 0);
        root.addView(title, new LinearLayout.LayoutParams(match, wrap));

        TextView edition = new TextView(a);
        edition.setText(LanguageManager.tr(a, "premium_edition") + "  ·  v" + appVersion(a));
        edition.setTextSize(2, 11.0f);
        edition.setTypeface(Typeface.DEFAULT_BOLD);
        edition.setLetterSpacing(0.1f);
        edition.setTextColor(UiTheme.accent(a));
        edition.setGravity(Gravity.CENTER);
        edition.setPadding(0, dp(a, 6), 0, 0);
        root.addView(edition, new LinearLayout.LayoutParams(match, wrap));

        TextView desc = new TextView(a);
        desc.setText(LanguageManager.tr(a, "premium_locked_desc"));
        desc.setTextSize(2, 13.0f);
        desc.setTextColor(UiTheme.textSecondary(a));
        desc.setGravity(Gravity.CENTER);
        desc.setLineSpacing(dp(a, 2), 1.22f);
        desc.setPadding(dp(a, 8), dp(a, 12), dp(a, 8), dp(a, 4));
        root.addView(desc, new LinearLayout.LayoutParams(match, wrap));

        // Key card
        LinearLayout card = new LinearLayout(a);
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(UiTheme.card(a));
        cardBg.setCornerRadius(dp(a, 22));
        cardBg.setStroke(dp(a, 1), UiTheme.cardBorder(a));
        card.setBackground(cardBg);
        card.setPadding(dp(a, 16), dp(a, 16), dp(a, 16), dp(a, 16));
        card.setElevation(dp(a, 4));
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(match, wrap);
        cardLp.topMargin = dp(a, 18);
        root.addView(card, cardLp);

        TextView label = new TextView(a);
        label.setText("🔑  " + LanguageManager.tr(a, "enter_key"));
        label.setTextSize(2, 13.5f);
        label.setTypeface(Typeface.DEFAULT_BOLD);
        label.setTextColor(UiTheme.textPrimary(a));
        card.addView(label, new LinearLayout.LayoutParams(match, wrap));

        final EditText input = new EditText(a);
        input.setHint(LanguageManager.tr(a, "key_hint"));
        input.setHintTextColor(UiTheme.accentAlpha(a, 110));
        input.setTextSize(2, 15.0f);
        input.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
        input.setTextColor(UiTheme.textPrimary(a));
        input.setSingleLine(true);
        input.setImeOptions(EditorInfo.IME_ACTION_DONE);
        input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_CHARACTERS | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        input.setLetterSpacing(0.06f);
        input.setPadding(dp(a, 14), dp(a, 14), dp(a, 14), dp(a, 14));
        GradientDrawable ibg = new GradientDrawable();
        ibg.setColor(UiTheme.bg(a));
        ibg.setCornerRadius(dp(a, 14));
        ibg.setStroke(dp(a, 1), UiTheme.accentAlpha(a, 80));
        input.setBackground(ibg);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(match, wrap);
        ilp.topMargin = dp(a, 10);
        card.addView(input, ilp);

        final TextView error = new TextView(a);
        error.setTextSize(2, 11.5f);
        error.setTypeface(Typeface.DEFAULT_BOLD);
        error.setTextColor(UiTheme.red(a));
        error.setPadding(dp(a, 2), dp(a, 8), dp(a, 2), 0);
        error.setVisibility(View.GONE);
        card.addView(error, new LinearLayout.LayoutParams(match, wrap));

        final TextView unlockBtn = new TextView(a);
        unlockBtn.setText("🔓  " + LanguageManager.tr(a, "unlock_premium"));
        unlockBtn.setTextSize(2, 16.0f);
        unlockBtn.setTypeface(Typeface.DEFAULT_BOLD);
        unlockBtn.setTextColor(0xFF2B1D00);
        unlockBtn.setGravity(Gravity.CENTER);
        unlockBtn.setPadding(dp(a, 16), dp(a, 15), dp(a, 16), dp(a, 15));
        GradientDrawable ubg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[] { 0xFFFFE082, 0xFFFFB300 });
        ubg.setCornerRadius(dp(a, 16));
        unlockBtn.setBackground(new RippleDrawable(ColorStateList.valueOf(0x55FFFFFF), ubg, null));
        unlockBtn.setElevation(dp(a, 3));
        unlockBtn.setClickable(true);
        unlockBtn.setFocusable(true);
        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(match, wrap);
        ulp.topMargin = dp(a, 14);
        card.addView(unlockBtn, ulp);

        TextView hint = new TextView(a);
        hint.setText(LanguageManager.tr(a, "key_help"));
        hint.setTextSize(2, 11.0f);
        hint.setTextColor(UiTheme.textSecondary(a));
        hint.setGravity(Gravity.CENTER);
        hint.setLineSpacing(dp(a, 1), 1.15f);
        hint.setPadding(dp(a, 4), dp(a, 11), dp(a, 4), 0);
        card.addView(hint, new LinearLayout.LayoutParams(match, wrap));

        final Runnable tryUnlock = new Runnable() {
            @Override
            public void run() {
                String raw = input.getText() == null ? "" : input.getText().toString();
                if (LicenseManager.unlock(a, raw)) {
                    Toast.makeText(a, LanguageManager.tr(a, "premium_unlocked"), Toast.LENGTH_LONG).show();
                    updateGate(a);
                    refreshHeaderBadge(a);
                    View decor = a.getWindow() == null ? null : a.getWindow().getDecorView();
                    if (decor != null) {
                        translateTree(a, decor);
                    }
                } else {
                    error.setText(LanguageManager.tr(a, "invalid_key"));
                    error.setVisibility(View.VISIBLE);
                    input.requestFocus();
                }
            }
        };
        unlockBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                tryUnlock.run();
            }
        });

        // Telegram community button
        TextView tg = new TextView(a);
        tg.setText("✈  " + LanguageManager.tr(a, "join_telegram"));
        tg.setTextSize(2, 14.0f);
        tg.setTypeface(Typeface.DEFAULT_BOLD);
        tg.setTextColor(0xFFFFFFFF);
        tg.setGravity(Gravity.CENTER);
        tg.setPadding(dp(a, 14), dp(a, 13), dp(a, 14), dp(a, 13));
        GradientDrawable tbg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[] { 0xFF229ED9, 0xFF1B8CC4 });
        tbg.setCornerRadius(dp(a, 16));
        tg.setBackground(new RippleDrawable(ColorStateList.valueOf(0x44FFFFFF), tbg, null));
        tg.setElevation(dp(a, 2));
        tg.setClickable(true);
        tg.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    Intent i = new Intent(Intent.ACTION_VIEW, android.net.Uri.parse("https://t.me/Sharechat_ns_098"));
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    a.startActivity(i);
                } catch (Throwable ignored) {
                }
            }
        });
        LinearLayout.LayoutParams tgp = new LinearLayout.LayoutParams(match, wrap);
        tgp.topMargin = dp(a, 14);
        root.addView(tg, tgp);

        TextView footer = new TextView(a);
        footer.setText(LanguageManager.tr(a, "credit"));
        footer.setTextSize(2, 11.5f);
        footer.setTypeface(Typeface.DEFAULT_BOLD);
        footer.setTextColor(UiTheme.textSecondary(a));
        footer.setGravity(Gravity.CENTER);
        footer.setPadding(0, dp(a, 18), 0, 0);
        root.addView(footer, new LinearLayout.LayoutParams(match, wrap));

        return scroll;
    }

    /* ---------------- Translation ---------------- */

    private static void attachTranslation(final Activity activity, final View root) {
        translateTree(activity, root);
        if (Boolean.TRUE.equals(HOOKED_ROOTS.get(root))) {
            return;
        }
        HOOKED_ROOTS.put(root, Boolean.TRUE);
        try {
            root.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() {
                @Override
                public void onGlobalLayout() {
                    try {
                        translateTree(activity, root);
                    } catch (Throwable ignored) {
                    }
                }
            });
        } catch (Throwable ignored) {
        }
    }

    public static void translateTree(Activity activity, View view) {
        if (activity == null || view == null || translating) {
            return;
        }
        translating = true;
        try {
            translateRecursive(activity, view);
        } catch (Throwable ignored) {
        } finally {
            translating = false;
        }
    }

    private static void translateRecursive(Activity activity, View view) {
        if (view instanceof TextView && !(view instanceof EditText)) {
            TextView tv = (TextView) view;
            CharSequence curCs = tv.getText();
            if (curCs != null) {
                String cur = curCs.toString();
                if (cur.length() > 0) {
                    if ("PRO".equals(cur) || "🔒".equals(cur)) {
                        // Header badge is styled separately.
                    } else {
                        String[] st = TEXT_STATE.get(tv);
                        if (st == null) {
                            st = new String[] { cur, cur };
                            TEXT_STATE.put(tv, st);
                        } else if (!cur.equals(st[0]) && !cur.equals(st[1])) {
                            st[0] = cur;
                            st[1] = cur;
                        }
                        String target = LanguageManager.translateUi(activity, st[0]);
                        if (!target.equals(cur)) {
                            tv.setText(target);
                            st[1] = target;
                        }
                    }
                }
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) view;
            for (int i = 0; i < vg.getChildCount(); i++) {
                View c = vg.getChildAt(i);
                if (c != null) {
                    translateRecursive(activity, c);
                }
            }
        }
    }
}
