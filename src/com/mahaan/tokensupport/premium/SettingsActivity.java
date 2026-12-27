package com.mahaan.tokensupport.premium;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputType;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.mahaan.tokensupport.service.PackageInstallHelper;
import com.mahaan.tokensupport.ui.UiTheme;

/**
 * Premium Settings screen:
 *  - Premium Plan key activation / deactivation
 *  - Premium module status
 *  - Language picker (exactly 3: English, Hindi, Bangla)
 *  - GitHub auto-update center
 *  - Detailed About with creator credit + Telegram button
 *  - Clear disclaimer
 */
public class SettingsActivity extends Activity {
    private static final String TELEGRAM_URL = "https://t.me/Sharechat_ns_098";
    private static final int MATCH = ViewGroup.LayoutParams.MATCH_PARENT;
    private static final int WRAP = ViewGroup.LayoutParams.WRAP_CONTENT;

    private EditText keyInput;
    private TextView keyError;
    private TextView updateStatus;
    private TextView updateActionBtn;
    private UpdateManager.UpdateInfo pendingUpdate;
    private boolean updateChecking = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        UiTheme.applyActivityTheme(this);
        super.onCreate(savedInstanceState);
        setTitle(LanguageManager.tr(this, "settings"));
        setContentView(buildRoot());
        if (LicenseManager.isUnlocked(this)) {
            checkUpdates(false);
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        try {
            PackageInstallHelper.onActivityResumed(this);
        } catch (Throwable ignored) {
        }
    }

    @Override
    protected void onPause() {
        try {
            PackageInstallHelper.onActivityPaused(this);
        } catch (Throwable ignored) {
        }
        super.onPause();
    }

    private int dp(int v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    private String tr(String key) {
        return LanguageManager.tr(this, key);
    }

    private LinearLayout buildRoot() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackgroundColor(UiTheme.bg(this));
        root.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override
            public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
                int top = insets.getSystemWindowInsetTop();
                int bottom = insets.getSystemWindowInsetBottom();
                v.setPadding(0, top, 0, bottom);
                return insets;
            }
        });

        root.addView(buildHeader(), new LinearLayout.LayoutParams(MATCH, WRAP));

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setClipToPadding(false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(MATCH, 0, 1.0f);
        scroll.setLayoutParams(slp);
        LinearLayout content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(14), dp(12), dp(14), dp(28));
        scroll.addView(content, new ScrollView.LayoutParams(MATCH, WRAP));
        root.addView(scroll);

        buildPremiumPlanCard(content);
        buildStatusCard(content);
        buildLanguageCard(content);
        buildUpdatesCard(content);
        buildAboutCard(content);
        buildDisclaimerCard(content);

        TextView footer = new TextView(this);
        footer.setText(tr("made_with") + "\n" + tr("app_name") + "  ·  v" + PremiumUi.appVersion(this));
        footer.setGravity(Gravity.CENTER);
        footer.setTextSize(2, 11.0f);
        footer.setTextColor(UiTheme.textSecondary(this));
        footer.setLineSpacing(dp(2), 1.15f);
        footer.setPadding(dp(8), dp(16), dp(8), dp(8));
        content.addView(footer, new LinearLayout.LayoutParams(MATCH, WRAP));
        return root;
    }

    private LinearLayout buildHeader() {
        final boolean unlocked = LicenseManager.isUnlocked(this);
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        GradientDrawable hg = new GradientDrawable(GradientDrawable.Orientation.TL_BR,
                new int[] { UiTheme.headerStart(this), UiTheme.headerEnd(this) });
        header.setBackground(hg);
        header.setPadding(dp(16), dp(14), dp(16), dp(16));
        header.setElevation(dp(6));

        TextView back = new TextView(this);
        back.setText("←");
        back.setTextSize(2, 22.0f);
        back.setTypeface(Typeface.DEFAULT_BOLD);
        back.setTextColor(0xFFFFFFFF);
        back.setGravity(Gravity.CENTER);
        back.setIncludeFontPadding(false);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x33FFFFFF);
        bg.setCornerRadius(dp(19));
        bg.setStroke(dp(1), 0x66FFFFFF);
        back.setBackground(new RippleDrawable(ColorStateList.valueOf(0x55FFFFFF), bg, null));
        back.setLayoutParams(new LinearLayout.LayoutParams(dp(38), dp(38)));
        back.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finish();
            }
        });
        header.addView(back);

        LinearLayout titles = new LinearLayout(this);
        titles.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        tlp.setMargins(dp(12), 0, dp(10), 0);
        titles.setLayoutParams(tlp);

        TextView title = new TextView(this);
        title.setText(tr("settings"));
        title.setTextSize(2, 21.0f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(0xFFFFFFFF);
        titles.addView(title);

        TextView sub = new TextView(this);
        sub.setText(tr("settings_sub") + "  ·  v" + PremiumUi.appVersion(this));
        sub.setTextSize(2, 11.5f);
        sub.setTextColor(0xCCFFFFFF);
        titles.addView(sub);
        header.addView(titles);

        TextView pro;
        if (unlocked) {
            pro = pill(tr("plan_active_chip"), 0xFFFFE082, 0xFFFFB300, 0xFF2B1D00);
        } else {
            pro = pill(tr("plan_locked_chip"), 0x33FFFFFF, 0x66FFFFFF, 0xFFFFFFFF);
        }
        pro.setTextSize(2, 10.0f);
        pro.setLetterSpacing(0.1f);
        pro.setPadding(dp(9), dp(5), dp(9), dp(5));
        pro.setElevation(dp(2));
        header.addView(pro);
        return header;
    }

    private LinearLayout addCard(LinearLayout parent, int bgColor, int borderColor, int strokeDp) {
        LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable g = new GradientDrawable();
        g.setColor(bgColor);
        g.setCornerRadius(dp(20));
        g.setStroke(dp(strokeDp), borderColor);
        card.setBackground(g);
        card.setPadding(dp(16), dp(15), dp(16), dp(15));
        card.setElevation(dp(2));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(MATCH, WRAP);
        lp.setMargins(0, dp(6), 0, dp(6));
        parent.addView(card, lp);
        return card;
    }

    private LinearLayout addSectionHeader(LinearLayout card, String emoji, String title, String chipText) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);

        TextView icon = new TextView(this);
        icon.setText(emoji);
        icon.setTextSize(2, 16.0f);
        icon.setGravity(Gravity.CENTER);
        icon.setIncludeFontPadding(false);
        GradientDrawable ibg = new GradientDrawable();
        ibg.setColor(UiTheme.accentSoft(this));
        ibg.setCornerRadius(dp(12));
        icon.setBackground(ibg);
        icon.setLayoutParams(new LinearLayout.LayoutParams(dp(36), dp(36)));
        row.addView(icon);

        TextView tv = new TextView(this);
        tv.setText(title);
        tv.setTextSize(2, 15.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(UiTheme.textPrimary(this));
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        tl.setMargins(dp(10), 0, dp(8), 0);
        row.addView(tv, tl);

        if (chipText != null && chipText.length() > 0) {
            row.addView(pill(chipText, UiTheme.accentSoft(this), UiTheme.accent(this)));
        }
        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
        return row;
    }

    private TextView pill(String text, int bgColor, int fgColor) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(2, 10.0f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(fgColor);
        tv.setLetterSpacing(0.05f);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(dp(9), dp(4), dp(9), dp(4));
        GradientDrawable g = new GradientDrawable();
        g.setColor(bgColor);
        g.setCornerRadius(dp(20));
        tv.setBackground(g);
        return tv;
    }

    private TextView pill(String text, int goldStart, int goldEnd, int fgColor) {
        TextView tv = pill(text, goldStart, fgColor);
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[] { goldStart, goldEnd });
        g.setCornerRadius(dp(20));
        tv.setBackground(g);
        return tv;
    }

    private TextView actionButton(String text, int bgColor, int fgColor) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(2, 13.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(fgColor);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(dp(12), dp(12), dp(12), dp(12));
        GradientDrawable g = new GradientDrawable();
        g.setColor(bgColor);
        g.setCornerRadius(dp(14));
        tv.setBackground(new RippleDrawable(ColorStateList.valueOf(0x44FFFFFF), g, null));
        tv.setClickable(true);
        tv.setFocusable(true);
        return tv;
    }

    private TextView gradientButton(String text, int startColor, int endColor, int fgColor) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(2, 14.5f);
        tv.setTypeface(Typeface.DEFAULT_BOLD);
        tv.setTextColor(fgColor);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(dp(14), dp(13), dp(14), dp(13));
        GradientDrawable g = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[] { startColor, endColor });
        g.setCornerRadius(dp(15));
        tv.setBackground(new RippleDrawable(ColorStateList.valueOf(0x44FFFFFF), g, null));
        tv.setElevation(dp(2));
        tv.setClickable(true);
        tv.setFocusable(true);
        return tv;
    }

    private TextView paragraph(LinearLayout parent, String text, float sizeSp, int color, boolean bold, int topMarginDp) {
        TextView tv = new TextView(this);
        tv.setText(text);
        tv.setTextSize(2, sizeSp);
        tv.setTextColor(color);
        if (bold) {
            tv.setTypeface(Typeface.DEFAULT_BOLD);
        }
        tv.setLineSpacing(dp(1), 1.18f);
        tv.setPadding(0, dp(topMarginDp), 0, 0);
        parent.addView(tv, new LinearLayout.LayoutParams(MATCH, WRAP));
        return tv;
    }

    private void addDivider(LinearLayout parent) {
        View v = new View(this);
        v.setBackgroundColor(UiTheme.cardBorder(this));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(MATCH, dp(1));
        lp.setMargins(0, dp(10), 0, dp(10));
        parent.addView(v, lp);
    }

    /* ---------------- Premium plan card ---------------- */

    private void buildPremiumPlanCard(LinearLayout content) {
        LinearLayout card = addCard(content, UiTheme.card(this), UiTheme.accent(this), 2);
        addSectionHeader(card, "✓", tr("premium_plan"), tr("plan_active_chip"));
        paragraph(card, tr("premium_unlocked_desc"), 12.0f, UiTheme.textSecondary(this), false, 8);
    }

    private void buildPremiumPlanCardLegacy(LinearLayout content) {
        final boolean unlocked = LicenseManager.isUnlocked(this);
        LinearLayout card = addCard(content, UiTheme.card(this),
                unlocked ? UiTheme.accent(this) : UiTheme.amber(this), unlocked ? 2 : 1);
        addSectionHeader(card, "👑", tr("premium_plan"),
                unlocked ? tr("plan_active_chip") : tr("plan_locked_chip"));
        paragraph(card, unlocked ? tr("premium_unlocked_desc") : tr("premium_locked_desc"),
                12.0f, UiTheme.textSecondary(this), false, 8);

        if (unlocked) {
            LinearLayout keyBox = new LinearLayout(this);
            keyBox.setOrientation(LinearLayout.VERTICAL);
            keyBox.setPadding(dp(14), dp(12), dp(14), dp(12));
            GradientDrawable kg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                    new int[] { UiTheme.accentSoft(this), UiTheme.amberBg(this) });
            kg.setCornerRadius(dp(14));
            kg.setStroke(dp(1), UiTheme.accentAlpha(this, 80));
            keyBox.setBackground(kg);

            TextView keyLabel = new TextView(this);
            keyLabel.setText("🔑  " + tr("active_key_label"));
            keyLabel.setTextSize(2, 10.5f);
            keyLabel.setTypeface(Typeface.DEFAULT_BOLD);
            keyLabel.setTextColor(UiTheme.accent(this));
            keyLabel.setLetterSpacing(0.06f);
            keyBox.addView(keyLabel);

            TextView keyValue = new TextView(this);
            keyValue.setText(LicenseManager.getMaskedKey(this));
            keyValue.setTextSize(2, 16.0f);
            keyValue.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
            keyValue.setTextColor(UiTheme.textPrimary(this));
            keyValue.setLetterSpacing(0.05f);
            keyValue.setPadding(0, dp(4), 0, 0);
            keyBox.addView(keyValue);

            LinearLayout.LayoutParams klp = new LinearLayout.LayoutParams(MATCH, WRAP);
            klp.setMargins(0, dp(11), 0, dp(4));
            card.addView(keyBox, klp);

            TextView deact = actionButton("⛔  " + tr("deactivate_key"), UiTheme.redBg(this), UiTheme.red(this));
            deact.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    confirmDeactivate();
                }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(MATCH, WRAP);
            dlp.setMargins(0, dp(10), 0, 0);
            card.addView(deact, dlp);
        } else {
            final EditText input = new EditText(this);
            input.setHint(tr("key_hint"));
            input.setHintTextColor(UiTheme.accentAlpha(this, 110));
            input.setTextSize(2, 15.0f);
            input.setTypeface(Typeface.MONOSPACE, Typeface.BOLD);
            input.setTextColor(UiTheme.textPrimary(this));
            input.setSingleLine(true);
            input.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_CAP_CHARACTERS | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
            input.setLetterSpacing(0.06f);
            input.setPadding(dp(14), dp(14), dp(14), dp(14));
            GradientDrawable ibg = new GradientDrawable();
            ibg.setColor(UiTheme.bg(this));
            ibg.setCornerRadius(dp(14));
            ibg.setStroke(dp(1), UiTheme.accentAlpha(this, 90));
            input.setBackground(ibg);
            LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(MATCH, WRAP);
            ilp.setMargins(0, dp(12), 0, 0);
            card.addView(input, ilp);
            keyInput = input;

            final TextView error = new TextView(this);
            error.setTextSize(2, 11.5f);
            error.setTypeface(Typeface.DEFAULT_BOLD);
            error.setTextColor(UiTheme.red(this));
            error.setPadding(dp(2), dp(8), dp(2), 0);
            error.setVisibility(View.GONE);
            card.addView(error, new LinearLayout.LayoutParams(MATCH, WRAP));
            keyError = error;

            TextView unlockBtn = gradientButton("🔓  " + tr("unlock_premium"), 0xFFFFE082, 0xFFFFB300, 0xFF2B1D00);
            unlockBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    String raw = keyInput == null || keyInput.getText() == null ? "" : keyInput.getText().toString();
                    if (LicenseManager.unlock(SettingsActivity.this, raw)) {
                        Toast.makeText(SettingsActivity.this, tr("premium_unlocked"), Toast.LENGTH_LONG).show();
                        recreate();
                    } else if (keyError != null) {
                        keyError.setText(tr("invalid_key"));
                        keyError.setVisibility(View.VISIBLE);
                    }
                }
            });
            LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(MATCH, WRAP);
            ulp.setMargins(0, dp(12), 0, 0);
            card.addView(unlockBtn, ulp);

            TextView hint = paragraph(card, tr("key_help"), 11.0f, UiTheme.textSecondary(this), false, 10);
            hint.setGravity(Gravity.CENTER);
        }
    }

    private void confirmDeactivate() {
        new AlertDialog.Builder(this)
                .setTitle(tr("deactivate_title"))
                .setMessage(tr("deactivate_msg"))
                .setPositiveButton(tr("deactivate"), new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        LicenseManager.lock(SettingsActivity.this);
                        recreate();
                    }
                })
                .setNegativeButton(tr("Cancel"), null)
                .show();
    }

    /* ---------------- Premium status card ---------------- */

    private void buildStatusCard(LinearLayout content) {
        final boolean unlocked = LicenseManager.isUnlocked(this);
        LinearLayout card = addCard(content, UiTheme.card(this), UiTheme.cardBorder(this), 1);
        LinearLayout top = new LinearLayout(this);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);

        TextView crown = new TextView(this);
        crown.setText("✓");
        crown.setTextSize(2, 20.0f);
        crown.setGravity(Gravity.CENTER);
        crown.setIncludeFontPadding(false);
        crown.setLayoutParams(new LinearLayout.LayoutParams(dp(36), dp(36)));
        top.addView(crown);

        TextView title = new TextView(this);
        title.setText(tr("premium_status"));
        title.setTextSize(2, 17.0f);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setTextColor(UiTheme.textPrimary(this));
        LinearLayout.LayoutParams tl = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        tl.setMargins(dp(8), 0, dp(8), 0);
        top.addView(title, tl);

        TextView edition;
        if (unlocked) {
            edition = pill(tr("premium_edition"), 0xFFFFF3CD, 0xFF8A5A00);
        } else {
            edition = pill(tr("locked_edition"), UiTheme.amberBg(this), UiTheme.amber(this));
        }
        edition.setTextSize(2, 9.5f);
        edition.setLetterSpacing(0.06f);
        top.addView(edition);
        card.addView(top, new LinearLayout.LayoutParams(MATCH, WRAP));

        paragraph(card, unlocked ? tr("premium_status_desc") : tr("locked_status_desc"),
                12.0f, UiTheme.textSecondary(this), false, 8);

        addModuleRow(card, "🛡️", tr("dialogue_killer"), tr("dialogue_killer_desc"),
                unlocked ? tr("active") : tr("plan_locked_chip"), true, !unlocked);
        addModuleRow(card, "🔐", tr("protection"), tr("protection_desc"),
                unlocked ? tr("active") : tr("plan_locked_chip"), false, !unlocked);
        addModuleRow(card, "🔑", tr("token_support"), tr("token_support_desc"),
                tr("ready"), false, false);
    }

    private void addModuleRow(LinearLayout card, String emoji, String title, String desc, String status, boolean first, boolean locked) {
        if (!first) {
            addDivider(card);
        } else {
            View spacer = new View(this);
            spacer.setLayoutParams(new LinearLayout.LayoutParams(MATCH, dp(12)));
            card.addView(spacer);
        }
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.TOP);

        TextView icon = new TextView(this);
        icon.setText(emoji);
        icon.setTextSize(2, 17.0f);
        icon.setGravity(Gravity.CENTER);
        icon.setIncludeFontPadding(false);
        GradientDrawable ibg = new GradientDrawable();
        ibg.setColor(UiTheme.accentSoft(this));
        ibg.setCornerRadius(dp(12));
        icon.setBackground(ibg);
        icon.setLayoutParams(new LinearLayout.LayoutParams(dp(38), dp(38)));
        row.addView(icon);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        cl.setMargins(dp(11), 0, dp(8), 0);
        col.setLayoutParams(cl);

        TextView tvTitle = new TextView(this);
        tvTitle.setText(title);
        tvTitle.setTextSize(2, 13.5f);
        tvTitle.setTypeface(Typeface.DEFAULT_BOLD);
        tvTitle.setTextColor(UiTheme.textPrimary(this));
        col.addView(tvTitle);

        TextView tvDesc = new TextView(this);
        tvDesc.setText(desc);
        tvDesc.setTextSize(2, 11.2f);
        tvDesc.setTextColor(UiTheme.textSecondary(this));
        tvDesc.setLineSpacing(dp(1), 1.15f);
        tvDesc.setPadding(0, dp(3), 0, 0);
        col.addView(tvDesc);
        row.addView(col);

        TextView chip = locked
                ? pill(status, UiTheme.amberBg(this), UiTheme.amber(this))
                : pill(status, UiTheme.greenBg(this), UiTheme.green(this));
        LinearLayout.LayoutParams chipLp = new LinearLayout.LayoutParams(WRAP, WRAP);
        chipLp.topMargin = dp(2);
        row.addView(chip, chipLp);

        card.addView(row, new LinearLayout.LayoutParams(MATCH, WRAP));
    }

    /* ---------------- Language card ---------------- */

    private void buildLanguageCard(LinearLayout content) {
        LinearLayout card = addCard(content, UiTheme.card(this), UiTheme.cardBorder(this), 1);
        addSectionHeader(card, "🌐", tr("language"), null);
        paragraph(card, tr("language_desc"), 11.5f, UiTheme.textSecondary(this), false, 8);
        View spacer = new View(this);
        spacer.setLayoutParams(new LinearLayout.LayoutParams(MATCH, dp(4)));
        card.addView(spacer);

        addLanguageOption(card, LanguageManager.LANG_EN, "English", "English");
        addLanguageOption(card, LanguageManager.LANG_HI, "हिन्दी", "Hindi");
        addLanguageOption(card, LanguageManager.LANG_BN, "বাংলা", "Bangla");
    }

    private void addLanguageOption(LinearLayout parent, final String code, String nativeLabel, String englishLabel) {
        final boolean selected = code.equals(LanguageManager.getLanguage(this));
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(dp(12), dp(11), dp(12), dp(11));

        GradientDrawable bg = new GradientDrawable();
        bg.setColor(selected ? UiTheme.accentSoft(this) : UiTheme.rowBg(this));
        bg.setCornerRadius(dp(14));
        bg.setStroke(dp(selected ? 2 : 1), selected ? UiTheme.accent(this) : UiTheme.cardBorder(this));
        row.setBackground(new RippleDrawable(ColorStateList.valueOf(UiTheme.accentAlpha(this, 40)), bg, null));
        row.setClickable(true);
        row.setFocusable(true);

        TextView radio = new TextView(this);
        radio.setText(selected ? "●" : "○");
        radio.setTextSize(2, 18.0f);
        radio.setTextColor(selected ? UiTheme.accent(this) : UiTheme.textSecondary(this));
        radio.setGravity(Gravity.CENTER);
        radio.setLayoutParams(new LinearLayout.LayoutParams(dp(26), dp(26)));
        row.addView(radio);

        LinearLayout col = new LinearLayout(this);
        col.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        cl.setMargins(dp(8), 0, dp(8), 0);
        col.setLayoutParams(cl);

        TextView main = new TextView(this);
        main.setText(nativeLabel);
        main.setTextSize(2, 15.0f);
        main.setTypeface(Typeface.DEFAULT_BOLD);
        main.setTextColor(UiTheme.textPrimary(this));
        col.addView(main);

        TextView sub = new TextView(this);
        sub.setText(englishLabel + (selected ? "  ·  " + tr("language_selected") : ""));
        sub.setTextSize(2, 11.0f);
        sub.setTextColor(selected ? UiTheme.accent(this) : UiTheme.textSecondary(this));
        sub.setPadding(0, dp(2), 0, 0);
        col.addView(sub);
        row.addView(col);

        if (selected) {
            TextView check = pill("✓", UiTheme.accent(this), 0xFFFFFFFF);
            row.addView(check);
        }

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (!selected) {
                    LanguageManager.setLanguage(SettingsActivity.this, code);
                    Toast.makeText(SettingsActivity.this, tr("language_changed"), Toast.LENGTH_SHORT).show();
                    recreate();
                }
            }
        });

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(MATCH, WRAP);
        lp.setMargins(0, dp(5), 0, dp(5));
        parent.addView(row, lp);
    }

    /* ---------------- GitHub updates card ---------------- */

    private void buildUpdatesCard(LinearLayout content) {
        LinearLayout card = addCard(content, UiTheme.card(this), UiTheme.cardBorder(this), 1);
        addSectionHeader(card, "☁️", tr("app_updates"), "GitHub");
        paragraph(card, tr("app_updates_desc"), 11.5f, UiTheme.textSecondary(this), false, 8);

        LinearLayout verRow = new LinearLayout(this);
        verRow.setOrientation(LinearLayout.HORIZONTAL);
        verRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView ver = new TextView(this);
        ver.setText(tr("current_version") + ":  v" + PremiumUi.appVersion(this));
        ver.setTextSize(2, 12.5f);
        ver.setTypeface(Typeface.DEFAULT_BOLD);
        ver.setTextColor(UiTheme.accent(this));
        LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        verRow.addView(ver, vlp);
        TextView repo = new TextView(this);
        repo.setText(UpdateManager.OWNER + "/" + UpdateManager.REPO);
        repo.setTextSize(2, 10.0f);
        repo.setTypeface(Typeface.MONOSPACE);
        repo.setTextColor(UiTheme.textSecondary(this));
        verRow.addView(repo);
        LinearLayout.LayoutParams vrlp = new LinearLayout.LayoutParams(MATCH, WRAP);
        vrlp.setMargins(0, dp(11), 0, 0);
        card.addView(verRow, vrlp);

        updateStatus = new TextView(this);
        updateStatus.setText(tr("update_idle"));
        updateStatus.setTextSize(2, 11.5f);
        updateStatus.setTextColor(UiTheme.textSecondary(this));
        updateStatus.setLineSpacing(dp(1), 1.16f);
        updateStatus.setPadding(0, dp(8), 0, 0);
        card.addView(updateStatus, new LinearLayout.LayoutParams(MATCH, WRAP));

        LinearLayout btnRow = new LinearLayout(this);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setGravity(Gravity.CENTER_VERTICAL);

        final TextView checkBtn = actionButton("↻  " + tr("check_updates"), UiTheme.accentSoft(this), UiTheme.accent(this));
        checkBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                checkUpdates(true);
            }
        });
        LinearLayout.LayoutParams cbp = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        btnRow.addView(checkBtn, cbp);

        updateActionBtn = gradientButton(tr("update_now"), 0xFFFFE082, 0xFFFFB300, 0xFF2B1D00);
        updateActionBtn.setVisibility(View.GONE);
        updateActionBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (pendingUpdate != null) {
                    UpdateManager.startUpdate(SettingsActivity.this, pendingUpdate, updateStatus, updateActionBtn);
                }
            }
        });
        LinearLayout.LayoutParams abp = new LinearLayout.LayoutParams(0, WRAP, 1.0f);
        abp.setMargins(dp(8), 0, 0, 0);
        btnRow.addView(updateActionBtn, abp);

        LinearLayout.LayoutParams brlp = new LinearLayout.LayoutParams(MATCH, WRAP);
        brlp.setMargins(0, dp(11), 0, 0);
        card.addView(btnRow, brlp);
    }

    private void checkUpdates(boolean manual) {
        if (updateChecking) {
            return;
        }
        updateChecking = true;
        pendingUpdate = null;
        if (updateActionBtn != null) {
            updateActionBtn.setVisibility(View.GONE);
        }
        if (updateStatus != null) {
            updateStatus.setText(tr("update_checking"));
        }
        UpdateManager.check(this, new UpdateManager.Callback() {
            @Override
            public void onResult(final UpdateManager.UpdateInfo info) {
                updateChecking = false;
                if (isFinishing() || isDestroyed()) {
                    return;
                }
                if (info == null) {
                    if (updateStatus != null) {
                        updateStatus.setText(tr("update_error"));
                    }
                    return;
                }
                if (info.error) {
                    if (updateStatus != null) {
                        String msg = info.errorMessage == null ? "" : info.errorMessage;
                        updateStatus.setText(tr("update_error") + (msg.length() > 0 ? "  (" + msg + ")" : ""));
                    }
                    return;
                }
                if (info.noRelease) {
                    if (updateStatus != null) {
                        updateStatus.setText(tr("update_no_release"));
                    }
                    return;
                }
                if (info.available) {
                    pendingUpdate = info;
                    String notes = UpdateManager.shortNotes(info.notes, 300);
                    if (updateStatus != null) {
                        updateStatus.setText(tr("update_available_status") + "  ·  v" + UpdateManager.stripV(info.version)
                                + (notes.length() > 0 ? "\n" + notes : ""));
                    }
                    if (updateActionBtn != null) {
                        updateActionBtn.setText(tr("update_now"));
                        updateActionBtn.setVisibility(View.VISIBLE);
                    }
                } else if (updateStatus != null) {
                    updateStatus.setText(tr("update_latest") + "  ·  v" + PremiumUi.appVersion(SettingsActivity.this));
                }
            }
        });
    }

    /* ---------------- About / disclaimer ---------------- */

    private void buildAboutCard(LinearLayout content) {
        LinearLayout card = addCard(content, UiTheme.card(this), UiTheme.cardBorder(this), 1);
        addSectionHeader(card, "✨", tr("about"), null);

        TextView appName = paragraph(card, tr("app_name"), 16.0f, UiTheme.accent(this), true, 12);
        appName.setLetterSpacing(0.01f);
        paragraph(card, "Gmail Clone Patch -Token Support  ·  v" + PremiumUi.appVersion(this), 11.0f, UiTheme.textSecondary(this), false, 2);
        paragraph(card, tr("about_intro"), 12.0f, UiTheme.textPrimary(this), false, 9);

        paragraph(card, tr("about_features_title"), 12.5f, UiTheme.textPrimary(this), true, 12);
        String[] features = new String[] {
                tr("feature_1"), tr("feature_2"), tr("feature_3"), tr("feature_4"),
                tr("feature_5"), tr("feature_6"), tr("feature_7"), tr("feature_8")
        };
        for (int i = 0; i < features.length; i++) {
            paragraph(card, features[i], 11.5f, UiTheme.textSecondary(this), false, 4);
        }

        // Creator credit box
        LinearLayout creditBox = new LinearLayout(this);
        creditBox.setOrientation(LinearLayout.VERTICAL);
        creditBox.setPadding(dp(14), dp(12), dp(14), dp(13));
        GradientDrawable cg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[] { UiTheme.accentSoft(this), UiTheme.amberBg(this) });
        cg.setCornerRadius(dp(14));
        cg.setStroke(dp(1), UiTheme.accentAlpha(this, 70));
        creditBox.setBackground(cg);
        LinearLayout.LayoutParams cbp = new LinearLayout.LayoutParams(MATCH, WRAP);
        cbp.setMargins(0, dp(11), 0, dp(6));
        card.addView(creditBox, cbp);

        TextView creditLabel = new TextView(this);
        creditLabel.setText("🏆  " + tr("credits"));
        creditLabel.setTextSize(2, 11.0f);
        creditLabel.setTypeface(Typeface.DEFAULT_BOLD);
        creditLabel.setTextColor(UiTheme.accent(this));
        creditLabel.setLetterSpacing(0.06f);
        creditBox.addView(creditLabel);

        TextView creditText = new TextView(this);
        creditText.setText(tr("credit"));
        creditText.setTextSize(2, 15.5f);
        creditText.setTypeface(Typeface.DEFAULT_BOLD);
        creditText.setTextColor(UiTheme.textPrimary(this));
        creditText.setPadding(0, dp(5), 0, 0);
        creditText.setLineSpacing(dp(1), 1.15f);
        creditBox.addView(creditText);

        // Telegram community
        paragraph(card, tr("telegram_desc"), 11.5f, UiTheme.textSecondary(this), false, 10);
        TextView tg = new TextView(this);
        tg.setText("✈  " + tr("join_telegram"));
        tg.setGravity(Gravity.CENTER);
        tg.setTextSize(2, 15.0f);
        tg.setTypeface(Typeface.DEFAULT_BOLD);
        tg.setTextColor(0xFFFFFFFF);
        GradientDrawable tbg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT,
                new int[] { 0xFF229ED9, 0xFF1B8CC4 });
        tbg.setCornerRadius(dp(14));
        tg.setBackground(new RippleDrawable(ColorStateList.valueOf(0x44FFFFFF), tbg, null));
        tg.setPadding(dp(14), dp(13), dp(14), dp(13));
        tg.setElevation(dp(2));
        tg.setClickable(true);
        tg.setFocusable(true);
        tg.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openTelegram();
            }
        });
        LinearLayout.LayoutParams tgp = new LinearLayout.LayoutParams(MATCH, WRAP);
        tgp.setMargins(0, dp(9), 0, dp(2));
        card.addView(tg, tgp);
    }

    private void buildDisclaimerCard(LinearLayout content) {
        LinearLayout card = addCard(content, UiTheme.card(this), UiTheme.amber(this), 1);
        addSectionHeader(card, "⚠️", tr("disclaimer"), null);
        paragraph(card, tr("disclaimer_1"), 11.5f, UiTheme.textPrimary(this), false, 10);
        paragraph(card, tr("disclaimer_2"), 11.5f, UiTheme.textSecondary(this), false, 7);
        paragraph(card, tr("disclaimer_3"), 11.5f, UiTheme.textSecondary(this), false, 7);
    }

    private void openTelegram() {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(TELEGRAM_URL));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            startActivity(i);
        } catch (Throwable t) {
            Toast.makeText(this, tr("telegram_error"), Toast.LENGTH_SHORT).show();
        }
    }
}
