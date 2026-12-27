package com.mahaan.tokensupport.premium;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.HashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Premium language engine — supports exactly three languages:
 * English (en), Hindi (hi) and Bangla (bn).
 */
public final class LanguageManager {
    public static final String PREFS = "mahaan_premium_prefs";
    public static final String KEY_LANG = "language";
    public static final String LANG_EN = "en";
    public static final String LANG_HI = "hi";
    public static final String LANG_BN = "bn";

    private static final Map<String, String[]> STRINGS = new HashMap<String, String[]>();
    private static final Map<String, String> UI_HI = new HashMap<String, String>();
    private static final Map<String, String> UI_BN = new HashMap<String, String>();
    private static final Pattern P_SAVED_ACCOUNTS = Pattern.compile("^SAVED ACCOUNTS \\((\\d+)\\)$");
    private static final Pattern P_HOOKS = Pattern.compile("^(\\d+) hooks$");
    private static final Pattern P_NEEDS_FIX = Pattern.compile("^Needs Fix \\((\\d+)\\)$");
    private static final Pattern P_FIX_ALL = Pattern.compile("^Fix All \\((\\d+)\\)$");
    private static final Pattern P_REFRESH = Pattern.compile("^\u21bb Refresh \\((\\d+)\\)$");
    private static final Pattern P_FAVS = Pattern.compile("^\u2605 Favs \\((\\d+)\\)$");
    private static final Pattern P_ALL = Pattern.compile("^All \\((\\d+)\\)$");
    private static final Pattern P_READY_N = Pattern.compile("^Ready \\((\\d+)\\)$");
    private static final Pattern P_HEALTHY_N = Pattern.compile("^Healthy \\((\\d+)\\)$");
    private static final Pattern P_EXPIRING_N = Pattern.compile("^Expiring \\((\\d+)\\)$");
    private static final Pattern P_FIX_N = Pattern.compile("^\u21bb Fix \\((\\d+)\\)$");
    private static final Pattern P_FLEET = Pattern.compile("^(\\d+) Ready  \u00b7  (\\d+) Fix  \u00b7  (\\d+) Expiring/Expired$");
    private static final Pattern P_FLEET_OK = Pattern.compile("^(\\d+) Ready  \u00b7  (\\d+) Fix  \u00b7  Tokens Healthy$");
    private static final Pattern P_GMAIL_SUMMARY = Pattern.compile("^(\\d+) valid \u00b7 (\\d+) expired \u00b7 (\\d+) clone binding\\(s\\)$");
    private static final Pattern P_HEADER_SUB = Pattern.compile("^v([0-9.]+) \u00b7 (\\d+) apps \u00b7 (\\d+) Gmail$");
    private static final Pattern P_TIME_LEFT_M = Pattern.compile("^(\\d+)m (\\d+)s left \u00b7 ends (.+)$");
    private static final Pattern P_TIME_LEFT_S = Pattern.compile("^(\\d+)s left \u00b7 ends (.+)$");
    private static final Pattern P_USED_AGO = Pattern.compile("^used (.+) ago$");
    private static final Pattern P_DONE_AGO = Pattern.compile("^\u2713 (\\d+)m ago$");
    private static final Pattern P_EXPIRED_LINE = Pattern.compile("^Expired \\(expired (.+) ago\\) \u00b7 used (.+) ago$");

    private LanguageManager() {
    }

    public static SharedPreferences prefs(Context ctx) {
        return ctx.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static String getLanguage(Context ctx) {
        String v = prefs(ctx).getString(KEY_LANG, LANG_EN);
        if (LANG_HI.equals(v) || LANG_BN.equals(v)) {
            return v;
        }
        return LANG_EN;
    }

    public static void setLanguage(Context ctx, String code) {
        String v = LANG_EN;
        if (LANG_HI.equals(code) || LANG_BN.equals(code)) {
            v = code;
        }
        prefs(ctx).edit().putString(KEY_LANG, v).apply();
    }

    public static String languageLabel(Context ctx, String code) {
        if (LANG_HI.equals(code)) {
            return "हिन्दी (Hindi)";
        }
        if (LANG_BN.equals(code)) {
            return "বাংলা (Bangla)";
        }
        return "English";
    }

    private static int indexOf(String lang) {
        if (LANG_HI.equals(lang)) {
            return 1;
        }
        if (LANG_BN.equals(lang)) {
            return 2;
        }
        return 0;
    }

    /** Settings-screen string lookup. */
    public static String tr(Context ctx, String key) {
        String[] arr = STRINGS.get(key);
        if (arr == null) {
            return key;
        }
        return arr[indexOf(getLanguage(ctx))];
    }

    /** Translate a hardcoded English UI string for the current language. */
    public static String translateUi(Context ctx, String text) {
        if (text == null || text.length() == 0) {
            return text == null ? "" : text;
        }
        String lang = getLanguage(ctx);
        if (LANG_EN.equals(lang)) {
            return text;
        }
        Map<String, String> map = LANG_HI.equals(lang) ? UI_HI : UI_BN;
        String exact = map.get(text);
        if (exact != null) {
            return exact;
        }
        return translateDynamic(lang, text);
    }

    private static String translateDynamic(String lang, String text) {
        boolean hi = LANG_HI.equals(lang);
        Matcher m = P_SAVED_ACCOUNTS.matcher(text);
        if (m.matches()) {
            return hi ? "सहेजे गए खाते (" + m.group(1) + ")" : "সেভ করা অ্যাকাউন্ট (" + m.group(1) + ")";
        }
        m = P_HOOKS.matcher(text);
        if (m.matches()) {
            return hi ? m.group(1) + " हुक" : m.group(1) + " হুক";
        }
        m = P_NEEDS_FIX.matcher(text);
        if (m.matches()) {
            return hi ? "ठीक करना है (" + m.group(1) + ")" : "ঠিক করা দরকার (" + m.group(1) + ")";
        }
        m = P_FIX_ALL.matcher(text);
        if (m.matches()) {
            return hi ? "सभी ठीक करें (" + m.group(1) + ")" : "সব ঠিক করুন (" + m.group(1) + ")";
        }
        m = P_REFRESH.matcher(text);
        if (m.matches()) {
            return hi ? "↻ रीफ़्रेश (" + m.group(1) + ")" : "↻ রিফ্রেশ (" + m.group(1) + ")";
        }
        m = P_FAVS.matcher(text);
        if (m.matches()) {
            return hi ? "★ पसंदीदा (" + m.group(1) + ")" : "★ প্রিয় (" + m.group(1) + ")";
        }
        m = P_ALL.matcher(text);
        if (m.matches()) {
            return hi ? "सभी (" + m.group(1) + ")" : "সব (" + m.group(1) + ")";
        }
        m = P_READY_N.matcher(text);
        if (m.matches()) {
            return hi ? "तैयार (" + m.group(1) + ")" : "প্রস্তুত (" + m.group(1) + ")";
        }
        m = P_HEALTHY_N.matcher(text);
        if (m.matches()) {
            return hi ? "स्वस्थ (" + m.group(1) + ")" : "সুস্থ (" + m.group(1) + ")";
        }
        m = P_EXPIRING_N.matcher(text);
        if (m.matches()) {
            return hi ? "समाप्त हो रहे (" + m.group(1) + ")" : "মেয়াদ শেষ হচ্ছে (" + m.group(1) + ")";
        }
        m = P_FIX_N.matcher(text);
        if (m.matches()) {
            return hi ? "↻ ठीक करें (" + m.group(1) + ")" : "↻ ঠিক করুন (" + m.group(1) + ")";
        }
        m = P_FLEET.matcher(text);
        if (m.matches()) {
            return hi
                    ? m.group(1) + " तैयार  ·  " + m.group(2) + " ठीक करें  ·  " + m.group(3) + " एक्सपायर/एक्सपायर्ड"
                    : m.group(1) + " প্রস্তুত  ·  " + m.group(2) + " ঠিক করুন  ·  " + m.group(3) + " মেয়াদোত্তীর্ণ";
        }
        m = P_FLEET_OK.matcher(text);
        if (m.matches()) {
            return hi
                    ? m.group(1) + " तैयार  ·  " + m.group(2) + " ठीक करें  ·  टोकन स्वस्थ"
                    : m.group(1) + " প্রস্তুত  ·  " + m.group(2) + " ঠিক করুন  ·  টোকেন সুস্থ";
        }
        m = P_GMAIL_SUMMARY.matcher(text);
        if (m.matches()) {
            return hi
                    ? m.group(1) + " मान्य · " + m.group(2) + " एक्सपायर्ड · " + m.group(3) + " क्लोन बाइंडिंग"
                    : m.group(1) + " বৈধ · " + m.group(2) + " মেয়াদোত্তীর্ণ · " + m.group(3) + " ক্লোন বাইন্ডিং";
        }
        m = P_HEADER_SUB.matcher(text);
        if (m.matches()) {
            return hi
                    ? "v" + m.group(1) + " · " + m.group(2) + " ऐप्स · " + m.group(3) + " जीमेल"
                    : "v" + m.group(1) + " · " + m.group(2) + " অ্যাপস · " + m.group(3) + " জিমেইল";
        }
        m = P_TIME_LEFT_M.matcher(text);
        if (m.matches()) {
            return hi
                    ? m.group(1) + "मि " + m.group(2) + "से बचा · समाप्त " + m.group(3)
                    : m.group(1) + "মি " + m.group(2) + "সে বাকি · শেষ " + m.group(3);
        }
        m = P_TIME_LEFT_S.matcher(text);
        if (m.matches()) {
            return hi
                    ? m.group(1) + "से बचा · समाप्त " + m.group(2)
                    : m.group(1) + "সে বাকি · শেষ " + m.group(2);
        }
        m = P_USED_AGO.matcher(text);
        if (m.matches()) {
            return hi ? m.group(1) + " पहले उपयोग" : m.group(1) + " আগে ব্যবহৃত";
        }
        m = P_DONE_AGO.matcher(text);
        if (m.matches()) {
            return hi ? "✓ " + m.group(1) + " मिनट पहले" : "✓ " + m.group(1) + " মিনিট আগে";
        }
        m = P_EXPIRED_LINE.matcher(text);
        if (m.matches()) {
            return hi
                    ? "एक्सपायर्ड (" + m.group(1) + " पहले समाप्त) · " + m.group(2) + " पहले उपयोग"
                    : "মেয়াদোত্তীর্ণ (" + m.group(1) + " আগে শেষ) · " + m.group(2) + " আগে ব্যবহৃত";
        }
        return text;
    }

    private static void add(String key, String en, String hi, String bn) {
        STRINGS.put(key, new String[] { en, hi, bn });
    }

    private static void ui(String en, String hi, String bn) {
        UI_HI.put(en, hi);
        UI_BN.put(en, bn);
    }

    static {
        /* ---------------- Settings screen strings ---------------- */
        add("settings", "Settings", "सेटिंग्स", "সেটিংস");
        add("settings_sub", "Premium control center", "प्रीमियम कंट्रोल सेंटर", "প্রিমিয়াম কন্ট্রোল সেন্টার");
        add("premium_edition", "PREMIUM EDITION", "प्रीमियम एडिशन", "প্রিমিয়াম এডিশন");
        add("premium_status", "Premium Status", "प्रीमियम स्थिति", "প্রিমিয়াম স্ট্যাটাস");
        add("premium_status_desc",
                "All premium modules are unlocked and active for every patched clone.",
                "सभी प्रीमियम मॉड्यूल अनलॉक हैं और हर पैच किए गए क्लोन के लिए सक्रिय हैं।",
                "সব প্রিমিয়াম মডিউল আনলক করা এবং প্রতিটি প্যাচ করা ক্লোনের জন্য সক্রিয়।");
        add("premium_modules", "Premium Modules", "प्रीमियम मॉड्यूल", "প্রিমিয়াম মডিউল");
        add("active", "ACTIVE", "सक्रिय", "সক্রিয়");
        add("always_on", "ALWAYS ON", "हमेशा चालू", "সর্বদা চালু");
        add("ready", "READY", "तैयार", "প্রস্তুত");
        add("dialogue_killer", "Dialogue Killer", "डायलॉग किलर", "ডায়ালগ কিলার");
        add("dialogue_killer_desc",
                "Automatically blocks blocking dialogs and hooks inside cloned APKs while patching. Builds finish without interruption.",
                "पैचिंग के दौरान क्लोन APK के अंदर रोकने वाले डायलॉग और हुक अपने आप हटा दिए जाते हैं। बिल्ड बिना रुकावट पूरा होता है।",
                "প্যাচিংয়ের সময় ক্লোন APK-এর ভিতরে বাধা সৃষ্টিকারী ডায়ালগ ও হুক স্বয়ংক্রিয়ভাবে বন্ধ হয়ে যায়। বিল্ড কোনো বাধা ছাড়াই সম্পন্ন হয়।");
        add("protection", "Protection Compatibility", "प्रोटेक्शन कम्पैटिबिलिटी", "প্রোটেকশন কম্প্যাটিবিলিটি");
        add("protection_desc",
                "Protected or encrypted clones patch smoothly with automatic signature spoof, installer spoof, FLAG_SECURE bypass, ads off and audio-focus bypass.",
                "प्रोटेक्टेड या एन्क्रिप्टेड क्लोन ऑटोमैटिक सिग्नेचर स्पूफ, इंस्टॉलर स्पूफ, FLAG_SECURE बायपास, विज्ञापन बंद और ऑडियो-फोकस बायपास के साथ आसानी से पैच होते हैं।",
                "প্রোটেক্টেড বা এনক্রিপ্টেড ক্লোন অটোমেটিক সিগনেচার স্পুফ, ইনস্টলার স্পুফ, FLAG_SECURE বাইপাস, বিজ্ঞাপন বন্ধ ও অডিও-ফোকাস বাইপাসসহ সহজেই প্যাচ হয়।");
        add("token_support", "Token Support", "टोकन सपोर्ट", "টোকেন সাপোর্ট");
        add("token_support_desc",
                "Gmail tokens are delivered safely to patched clones — no root, no Shizuku.",
                "Gmail टोकन पैच किए गए क्लोन तक सुरक्षित रूप से पहुँचाए जाते हैं — न रूट, न Shizuku।",
                "Gmail টোকেন প্যাচ করা ক্লোনে নিরাপদে পৌঁছে যায় — রুট ছাড়া, Shizuku ছাড়া।");
        add("language", "Language", "भाषा", "ভাষা");
        add("language_desc",
                "Choose your app language. Changes apply instantly.",
                "अपनी ऐप भाषा चुनें। बदलाव तुरंत लागू होते हैं।",
                "আপনার অ্যাপের ভাষা বেছে নিন। পরিবর্তন সঙ্গে সঙ্গে প্রযোজ্য হয়।");
        add("language_changed", "Language changed", "भाषा बदल गई", "ভাষা পরিবর্তন হয়েছে");
        add("language_selected", "Selected", "चयनित", "নির্বাচিত");
        add("tap_to_select", "Tap to select", "चुनने के लिए टैप करें", "নির্বাচন করতে ট্যাপ করুন");
        add("about", "About", "ऐप के बारे में", "অ্যাপ সম্পর্কে");
        add("about_intro",
                "Gmail Clone Patch -Token Support is an independent premium toolkit for patching ShareChat and other Gmail-login clone APKs without root or Shizuku. It injects a clean token bridge, unlocks protected clones with Dialogue Killer, and keeps the whole workflow fast, safe and beautifully simple.",
                "Gmail Clone Patch -Token Support एक स्वतंत्र प्रीमियम टूलकिट है, जो बिना रूट या Shizuku के ShareChat और अन्य Gmail-लॉगिन क्लोन APK को पैच करता है। यह साफ़ टोकन ब्रिज जोड़ता है, Dialogue Killer से प्रोटेक्टेड क्लोन अनलॉक करता है और पूरे काम को तेज़, सुरक्षित व आसान बनाता है।",
                "Gmail Clone Patch -Token Support একটি স্বাধীন প্রিমিয়াম টুলকিট, যা রুট বা Shizuku ছাড়াই ShareChat ও অন্যান্য Gmail-লগইন ক্লোন APK প্যাচ করে। এটি নির্ভরযোগ্য টোকেন ব্রিজ যোগ করে, Dialogue Killer দিয়ে প্রোটেক্টেড ক্লোন আনলক করে এবং পুরো কাজকে দ্রুত, নিরাপদ ও সহজ রাখে।");
        add("about_features_title", "What's inside Premium", "प्रीमियम में क्या है", "প্রিমিয়ামে যা আছে");
        add("feature_1", "✓ Gmail Token Bridge (No-Shizuku)", "✓ Gmail टोकन ब्रिज (No-Shizuku)", "✓ Gmail টোকেন ব্রিজ (No-Shizuku)");
        add("feature_2", "✓ Dialogue Killer — blocks blocking popups", "✓ डायलॉग किलर — रोकने वाले पॉपअप बंद", "✓ ডায়ালগ কিলার — বাধা দেওয়া পপআপ বন্ধ");
        add("feature_3", "✓ Protection & Encryption Compatibility", "✓ प्रोटेक्शन और एन्क्रिप्शन कम्पैटिबिलिटी", "✓ প্রোটেকশন ও এনক্রিপশন কম্প্যাটিবিলিটি");
        add("feature_4", "✓ Premium Patch Studio with Clone Recipes", "✓ क्लोन रेसिपी के साथ प्रीमियम पैच स्टूडियो", "✓ ক্লোন রেসিপিসহ প্রিমিয়াম প্যাচ স্টুডিও");
        add("feature_5", "✓ 3 Languages — English, Hindi, Bangla", "✓ 3 भाषाएँ — English, हिन्दी, বাংলা", "✓ 3 ভাষা — English, हिन्दी, বাংলা");
        add("feature_6", "✓ Built-in APK signing & direct installer", "✓ बिल्ट-इन APK साइनिंग और डायरेक्ट इंस्टॉलर", "✓ বিল্ট-ইন APK সাইনিং ও সরাসরি ইনস্টলার");
        add("feature_7", "✓ Custom icon, clone badges & deep-link isolation", "✓ कस्टम आइकन, क्लोन बैज और डीप-लिंक आइसोलेशन", "✓ কাস্টম আইকন, ক্লোন ব্যাজ ও ডিপ-লিংক আইসোলেশন");
        add("credits", "Credits", "क्रेडिट", "ক্রেডিট");
        add("credit", "Created by it's SakiL x mahan ‼️", "Created by it's SakiL x mahan ‼️", "Created by it's SakiL x mahan ‼️");
        add("telegram_desc",
                "Join our Telegram for updates, support and community help.",
                "अपडेट, सहायता और कम्युनिटी मदद के लिए हमारे टेलीग्राम से जुड़ें।",
                "আপডেট, সহায়তা ও কমিউনিটি সহায়তার জন্য আমাদের টেলিগ্রামে যোগ দিন।");
        add("join_telegram", "Join Telegram", "टेलीग्राम से जुड़ें", "টেলিগ্রামে যোগ দিন");
        add("telegram_error", "Could not open Telegram link", "टेलीग्राम लिंक नहीं खुल सका", "টেলিগ্রাম লিংক খোলা যায়নি");
        add("disclaimer", "Disclaimer", "अस्वीकरण", "দাবিত্যাগ");
        add("disclaimer_1",
                "This app is an independent third-party tool. It is not affiliated with, endorsed by, or sponsored by Google, Gmail, ShareChat, or any other app or company mentioned.",
                "यह ऐप एक स्वतंत्र थर्ड-पार्टी टूल है। इसका Google, Gmail, ShareChat या किसी अन्य उल्लिखित ऐप/कंपनी से कोई संबंध, समर्थन या प्रायोजन नहीं है।",
                "এই অ্যাপটি একটি স্বাধীন তৃতীয় পক্ষের টুল। Google, Gmail, ShareChat বা উল্লিখিত কোনো অ্যাপ/কোম্পানির সঙ্গে এর কোনো সম্পর্ক, অনুমোদন বা পৃষ্ঠপোষকতা নেই।");
        add("disclaimer_2",
                "Use this tool only on APKs you own or have permission to modify. You are solely responsible for how you use it and for complying with all applicable laws.",
                "इस टूल का उपयोग केवल उन्हीं APK पर करें जो आपके पास हैं या जिन्हें बदलने की अनुमति है। इसके उपयोग और सभी लागू कानूनों का पालन करने की ज़िम्मेदारी पूरी तरह आपकी है।",
                "এই টুল শুধুমাত্র আপনার মালিকানাধীন বা পরিবর্তনের অনুমতি রয়েছে এমন APK-তে ব্যবহার করুন। এর ব্যবহার এবং প্রযোজ্য সব আইন মেনে চলার দায়িত্ব সম্পূর্ণ আপনার।");
        add("disclaimer_3",
                "Token support is provided for educational and personal use only. We do not collect, store or share your personal data or Gmail credentials.",
                "टोकन सपोर्ट केवल शैक्षिक और व्यक्तिगत उपयोग के लिए है। हम आपका व्यक्तिगत डेटा या Gmail क्रेडेंशियल एकत्र, संग्रहित या साझा नहीं करते।",
                "টোকেন সাপোর্ট শুধুমাত্র শিক্ষামূলক ও ব্যক্তিগত ব্যবহারের জন্য। আমরা আপনার ব্যক্তিগত তথ্য বা Gmail ক্রেডেনশিয়াল সংগ্রহ, সংরক্ষণ বা শেয়ার করি না।");
        add("version", "Version", "संस्करण", "সংস্করণ");
        add("app_name", "Gmail Clone Patch -Token Support", "Gmail Clone Patch -Token Support", "Gmail Clone Patch -Token Support");
        add("premium_free_note", "Premium unlocked · All features free", "प्रीमियम अनलॉक · सभी फीचर्स मुफ़्त", "প্রিমিয়াম আনলক · সব ফিচার ফ্রি");
        add("back", "Back", "वापस", "ফিরে যান");
        add("made_with", "Made with ❤️ by SakiL x mahan", "Made with ❤️ by SakiL x mahan", "Made with ❤️ by SakiL x mahan");
        add("open_settings", "Settings", "सेटिंग्स", "সেটিংস");
        add("status_on", "ON", "चालू", "চালু");
        add("home", "Home", "होम", "হোম");

        /* ---------------- Premium plan / license key ---------------- */
        add("premium_plan", "Premium Plan", "प्रीमियम प्लान", "প্রিমিয়াম প্ল্যান");
        add("plan_locked_chip", "LOCKED", "लॉक्ड", "লক করা");
        add("plan_active_chip", "PRO ACTIVE", "PRO सक्रिय", "PRO সক্রিয়");
        add("locked_edition", "PREMIUM LOCKED", "प्रीमियम लॉक्ड", "প্রিমিয়াম লকড");
        add("premium_locked_title", "Premium Plan Locked", "प्रीमियम प्लान लॉक है", "প্রিমিয়াম প্ল্যান লক করা আছে");
        add("premium_locked_desc",
                "Enter your premium key to unlock Dialogue Killer, Protection Compatibility and every premium module.",
                "Dialogue Killer, Protection Compatibility और सभी प्रीमियम मॉड्यूल अनलॉक करने के लिए अपनी प्रीमियम की दर्ज करें।",
                "Dialogue Killer, Protection Compatibility ও সব প্রিমিয়াম মডিউল আনলক করতে আপনার প্রিমিয়াম কী দিন।");
        add("enter_key", "Enter Premium Key", "प्रीमियम की दर्ज करें", "প্রিমিয়াম কী দিন");
        add("key_hint", "MAHAAN-XXXX-XXXX-XXXX", "MAHAAN-XXXX-XXXX-XXXX", "MAHAAN-XXXX-XXXX-XXXX");
        add("unlock_premium", "Unlock Premium", "प्रीमियम अनलॉक करें", "প্রিমিয়াম আনলক করুন");
        add("invalid_key",
                "Invalid key. Please check and try again.",
                "गलत की। कृपया जांचकर फिर कोशिश करें।",
                "ভুল কী। যাচাই করে আবার চেষ্টা করুন।");
        add("premium_unlocked",
                "Premium Unlocked 🎉",
                "प्रीमियम अनलॉक हो गया 🎉",
                "প্রিমিয়াম আনলক হয়েছে 🎉");
        add("premium_unlocked_desc",
                "Premium is active on this device. Every module is unlocked and automatic updates are enabled.",
                "इस डिवाइस पर प्रीमियम सक्रिय है। सभी मॉड्यूल अनलॉक हैं और ऑटोमैटिक अपडेट चालू हैं।",
                "এই ডিভাইসে প্রিমিয়াম সক্রিয় আছে। সব মডিউল আনলক করা এবং স্বয়ংক্রিয় আপডেট চালু আছে।");
        add("key_help",
                "Key format: MAHAAN-XXXX-XXXX-XXXX  ·  Get a key from Telegram support",
                "की फ़ॉर्मेट: MAHAAN-XXXX-XXXX-XXXX  ·  टेलीग्राम सपोर्ट से की लें",
                "কী ফরম্যাট: MAHAAN-XXXX-XXXX-XXXX  ·  টেলিগ্রাম সাপোর্ট থেকে কী নিন");
        add("deactivate_key", "Deactivate Key", "की हटाएँ", "কী নিষ্ক্রিয় করুন");
        add("deactivate_title", "Deactivate Premium?", "प्रीमियम हटाएँ?", "প্রিমিয়াম নিষ্ক্রিয় করবেন?");
        add("deactivate_msg",
                "The app will be locked again until you enter a valid premium key.",
                "वैध प्रीमियम की डालने तक ऐप फिर से लॉक हो जाएगा।",
                "বৈধ প্রিমিয়াম কী না দেওয়া পর্যন্ত অ্যাপ আবার লক হয়ে যাবে।");
        add("deactivate", "Deactivate", "हटाएँ", "নিষ্ক্রিয় করুন");
        add("active_key_label", "Activated Key", "सक्रिय की", "সক্রিয় কী");
        add("locked_status_desc",
                "Premium modules are locked on this device. Activate a key to unlock everything.",
                "इस डिवाइस पर प्रीमियम मॉड्यूल लॉक हैं। सब कुछ अनलॉक करने के लिए की सक्रिय करें।",
                "এই ডিভাইসে প্রিমিয়াম মডিউল লক করা আছে। সব আনলক করতে একটি কী সক্রিয় করুন।");
        add("free_ready", "READY", "तैयार", "প্রস্তুত");

        /* ---------------- GitHub auto updates ---------------- */
        add("app_updates", "App Updates", "ऐप अपडेट", "অ্যাপ আপডেট");
        add("app_updates_desc",
                "Connected to GitHub Releases. New versions download and install over this app, keeping your premium key and saved data.",
                "GitHub Releases से जुड़ा हुआ। नए संस्करण इसी ऐप पर डाउनलोड और इंस्टॉल होते हैं, आपकी प्रीमियम की और डेटा सुरक्षित रहता है।",
                "GitHub Releases-এর সঙ্গে যুক্ত। নতুন সংস্করণ এই অ্যাপের উপরই ডাউনলোড ও ইনস্টল হয়, আপনার প্রিমিয়াম কী ও ডেটা অক্ষুণ্ণ থাকে।");
        add("current_version", "Installed version", "इंस्टॉल संस्करण", "ইনস্টল করা সংস্করণ");
        add("check_updates", "Check for Updates", "अपडेट जांचें", "আপডেট পরীক্ষা করুন");
        add("update_now", "Update Now", "अभी अपडेट करें", "এখনই আপডেট করুন");
        add("later", "Later", "बाद में", "পরে");
        add("update_idle",
                "Tap Check for Updates to look for a new release on GitHub.",
                "GitHub पर नया रिलीज़ ढूँढने के लिए 'अपडेट जांचें' पर टैप करें।",
                "GitHub-এ নতুন রিলিজ খুঁজতে 'আপডেট পরীক্ষা করুন' ট্যাপ করুন।");
        add("update_checking", "Checking GitHub releases…", "GitHub रिलीज़ जांच रहे हैं…", "GitHub রিলিজ পরীক্ষা করা হচ্ছে…");
        add("update_error", "Update check failed", "अपडेट जांच विफल", "আপডেট পরীক্ষা ব্যর্থ");
        add("update_no_release", "No releases published yet.", "अभी कोई रिलीज़ प्रकाशित नहीं हुई है।", "এখনো কোনো রিলিজ প্রকাশিত হয়নি।");
        add("update_available_title", "Update Available", "अपडेट उपलब्ध है", "আপডেট উপলব্ধ");
        add("update_available_msg",
                "A new version is available on GitHub. Update now to get the latest premium features.",
                "GitHub पर नया संस्करण उपलब्ध है। नए प्रीमियम फीचर्स पाने के लिए अभी अपडेट करें।",
                "GitHub-এ নতুন সংস্করণ উপলব্ধ। নতুন প্রিমিয়াম ফিচার পেতে এখনই আপডেট করুন।");
        add("update_available_status", "New update available", "नया अपडेट उपलब्ध है", "নতুন আপডেট উপলব্ধ");
        add("update_latest", "You are on the latest version", "आप नवीनतम संस्करण पर हैं", "আপনি সর্বশেষ সংস্করণে আছেন");
        add("update_downloading", "Downloading update", "अपडेट डाउनलोड हो रहा है", "আপডেট ডাউনলোড হচ্ছে");
        add("update_downloaded", "Download complete — opening installer…", "डाउनलोड पूरा — इंस्टॉलर खुल रहा है…", "ডাউনলোড সম্পন্ন — ইনস্টলার খোলা হচ্ছে…");
        add("update_failed", "Update failed", "अपडेट विफल", "আপডেট ব্যর্থ");
        add("update_install_again", "Install Update Again", "अपडेट फिर से इंस्टॉल करें", "আপডেট আবার ইনস্টল করুন");
        add("feature_8", "✓ Key-based Premium Activation & GitHub Auto Updates", "✓ की-आधारित प्रीमियम एक्टिवेशन और GitHub ऑटो अपडेट", "✓ কী-ভিত্তিক প্রিমিয়াম অ্যাক্টিভেশন ও GitHub অটো আপডেট");

        /* ---------------- Main UI dynamic dictionary ---------------- */
        ui("Apps", "ऐप्स", "অ্যাপস");
        ui("Gmail", "जीमेल", "জিমেইল");
        ui("Patch", "पैच", "প্যাচ");
        ui("Tools", "टूल्स", "টুলস");
        ui("↻ Scan", "↻ स्कैन", "↻ স্ক্যান");
        ui("Not logged in", "लॉगिन नहीं है", "লগইন করা হয়নি");
        ui("Tap Login to connect Gmail", "जीमेल जोड़ने के लिए लॉगिन पर टैप करें", "জিমেইল যুক্ত করতে লগইনে ট্যাপ করুন");
        ui("Switch", "बदलें", "বদলান");
        ui("Switch Active Gmail", "सक्रिय जीमेल बदलें", "সক্রিয় জিমেইল বদলান");
        ui("Pick which saved Gmail is active globally", "चुनें कि कौन सा सहेजा गया Gmail वैश्विक रूप से सक्रिय रहे", "নির্বাচন করুন কোন সেভ করা Gmail বিশ্বব্যাপী সক্রিয় থাকবে");
        ui("Next", "आगे", "পরবর্তী");
        ui("No other active Gmail ready.", "कोई अन्य सक्रिय Gmail तैयार नहीं है।", "অন্য কোনো সক্রিয় Gmail প্রস্তুত নেই।");
        ui("Login", "लॉगिन", "লগইন");
        ui("Choose Browser", "ब्राउज़र चुनें", "ব্রাউজার বাছুন");
        ui("Tap an account or manage all on the Gmail tab", "खाता चुनें या Gmail टैब पर सभी प्रबंधित करें", "অ্যাকাউন্ট বাছুন বা Gmail ট্যাবে সব পরিচালনা করুন");
        ui("Search apps, packages, or Gmail...", "ऐप, पैकेज या जीमेल खोजें...", "অ্যাপ, প্যাকেজ বা জিমেইল খুঁজুন...");
        ui("Compact ✓", "कॉम्पैक्ट ✓", "কম্প্যাক্ট ✓");
        ui("Cards", "कार्ड्स", "কার্ড");
        ui("Select", "चुनें", "নির্বাচন");
        ui("Done", "हो गया", "সম্পন্ন");
        ui("+ Login New Gmail", "+ नया जीमेल लॉगिन करें", "+ নতুন জিমেইল লগইন");
        ui("↻ Fix Expiring", "↻ एक्सपायर हो रहे ठीक करें", "↻ মেয়াদ শেষ হওয়া ঠিক করুন");
        ui("Purge Expired", "एक्सपायर्ड हटाएँ", "মেয়াদোত্তীর্ণ মুছুন");
        ui("No expired accounts", "कोई एक्सपायर्ड खाता नहीं", "কোনো মেয়াদোত্তীর্ণ অ্যাকাউন্ট নেই");
        ui("Search email or nickname...", "ईमेल या निकनेम खोजें...", "ইমেল বা ডাকনাম খুঁজুন...");
        ui("All ready clones already have accounts or add more accounts.", "सभी तैयार क्लोन में खाते हैं या और खाते जोड़ें।", "সব প্রস্তুত ক্লোনে অ্যাকাউন্ট আছে বা আরও অ্যাকাউন্ট যোগ করুন।");
        ui("Pick Installed App", "इंस्टॉल्ड ऐप चुनें", "ইনস্টল করা অ্যাপ বাছুন");
        ui("Browse installed apps with icons, search & shield check", "आइकन, सर्च और शील्ड जांच के साथ इंस्टॉल्ड ऐप ब्राउज़ करें", "আইকন, সার্চ ও শিল্ড চেকসহ ইনস্টল করা অ্যাপ ব্রাউজ করুন");
        ui("Pick .APK / Bundle from Storage", "स्टोरेज से .APK / बंडल चुनें", "স্টোরেজ থেকে .APK / বান্ডেল বাছুন");
        ui("Load any downloaded ShareChat or clone APK", "डाउनलोड किया गया कोई भी ShareChat या क्लोन APK लोड करें", "ডাউনলোড করা যেকোনো ShareChat বা ক্লোন APK লোড করুন");
        ui("Scan APK Folder (X-Ray)", "APK फ़ोल्डर स्कैन करें (X-Ray)", "APK ফোল্ডার স্ক্যান করুন (X-Ray)");
        ui("Batch inspect APK backups in Downloads or backup folders", "Downloads या बैकअप फ़ोल्डर में APK बैकअप की बैच जांच करें", "Downloads বা ব্যাকআপ ফোল্ডারে APK ব্যাকআপ ব্যাচ পরীক্ষা করুন");
        ui("Inspect External APK / Bundle", "बाहरी APK / बंडल की जांच करें", "বাহ্যিক APK / বান্ডেল পরীক্ষা করুন");
        ui("Check Client ID, hook v12, v2+v3 cert & conflicts before building", "बिल्ड से पहले Client ID, hook v12, v2+v3 सर्ट और कॉन्फ्लिक्ट जांचें", "বিল্ডের আগে Client ID, hook v12, v2+v3 সার্ট ও কনফ্লিক্ট পরীক্ষা করুন");
        ui("Install .APK / Split .APKS File", ".APK / स्प्लिट .APKS फ़ाइल इंस्टॉल करें", ".APK / স্প্লিট .APKS ফাইল ইনস্টল করুন");
        ui("Direct installer for standalone APKs & Play split bundles", "स्टैंडअलोन APK और Play स्प्लिट बंडल के लिए डायरेक्ट इंस्टॉलर", "স্ট্যান্ডঅ্যালোন APK ও Play স্প্লিট বান্ডেলের জন্য সরাসরি ইনস্টলার");
        ui("Accent Studio Color", "स्टूडियो एक्सेंट रंग", "স্টুডিও অ্যাকসেন্ট রঙ");
        ui("APPEARANCE & ACCENT", "दिखावट और एक्सेंट रंग", "চেহারা ও অ্যাকসেন্ট রঙ");
        ui("LOGIN & AUTOMATION", "लॉगिन और ऑटोमेशन", "লগইন ও অটোমেশন");
        ui("Default Login Browser", "डिफ़ॉल्ट लॉगिन ब्राउज़र", "ডিফল্ট লগইন ব্রাউজার");
        ui("System Default", "सिस्टम डिफ़ॉल्ट", "সিস্টেম ডিফল্ট");
        ui("Change", "बदलें", "পরিবর্তন");
        ui("In-App Custom Tabs Overlay", "इन-ऐप कस्टम टैब्स ओवरले", "ইন-অ্যাপ কাস্টম ট্যাবস ওভারলে");
        ui("Keep Google login inside an in-app Chrome/browser sheet", "Google लॉगिन को इन-ऐप Chrome/ब्राउज़र शीट में रखें", "Google লগইন ইন-অ্যাপ Chrome/ব্রাউজার শিটে রাখুন");
        ui("Auto-open selected app after Gmail login", "जीमेल लॉगिन के बाद चुना ऐप अपने आप खोलें", "জিমেইল লগইনের পর নির্বাচিত অ্যাপ স্বয়ংক্রিয়ভাবে খুলুন");
        ui("Launches your selected clone as soon as login captures", "लॉगिन कैप्चर होते ही चुना क्लोन लॉन्च करें", "লগইন ক্যাপচার হওয়া মাত্র নির্বাচিত ক্লোন চালু করুন");
        ui("Keep OAuth listener running (:43213)", "OAuth लिसनर चालू रखें (:43213)", "OAuth লিসেনার চালু রাখুন (:43213)");
        ui("Keeps local capture service ready in the background", "लोकल कैप्चर सेवा को बैकग्राउंड में तैयार रखें", "লোকাল ক্যাপচার সার্ভিস ব্যাকগ্রাউন্ডে প্রস্তুত রাখুন");
        ui("Notify 5m before token expires", "टोकन एक्सपायर होने से 5 मिनट पहले सूचित करें", "টোকেন মেয়াদ শেষের 5 মিনিট আগে জানান");
        ui("Reminder notification before your active token expires", "सक्रिय टोकन एक्सपायर होने से पहले रिमाइंडर सूचना", "সক্রিয় টোকেন মেয়াদ শেষের আগে রিমাইন্ডার নোটিফিকেশন");
        ui("Block expired tokens", "एक्सपायर्ड टोकन रोकें", "মেয়াদোত্তীর্ণ টোকেন আটকান");
        ui("Withhold expired tokens instead of passing old JWTs", "पुराने JWT भेजने के बजाय एक्सपायर्ड टोकन रोकें", "পুরোনো JWT পাঠানোর বদলে মেয়াদোত্তীর্ণ টোকেন আটকান");
        ui("Scan all user apps", "सभी यूज़र ऐप स्कैन करें", "সব ইউজার অ্যাপ স্ক্যান করুন");
        ui("Find heavily renamed or custom package clones", "अलग नाम वाले या कस्टम पैकेज क्लोन खोजें", "ভিন্ন নামের বা কাস্টম প্যাকেজ ক্লোন খুঁজুন");
        ui("OAUTH CLIENT ID", "OAUTH क्लाइंट ID", "OAUTH ক্লায়েন্ট ID");
        ui("Switch / Add Client ID", "क्लाइंट ID बदलें / जोड़ें", "ক্লায়েন্ট ID বদলান / যোগ করুন");
        ui("Extract from App", "ऐप से निकालें", "অ্যাপ থেকে বের করুন");
        ui("STUDIO DIAGNOSTICS & STORAGE", "स्टूडियो डायग्नोस्टिक्स और स्टोरेज", "স্টুডিও ডায়াগনস্টিকস ও স্টোরেজ");
        ui("Checking storage cache...", "स्टोरेज कैश जांच रहा है...", "স্টোরেজ ক্যাশ পরীক্ষা করা হচ্ছে...");
        ui("Clone Matrix", "क्लोन मैट्रिक्स", "ক্লোন ম্যাট্রিক্স");
        ui("Diagnostics", "डायग्नोस्टिक्स", "ডায়াগনস্টিকস");
        ui("Built APKs", "बने APK", "তৈরি APK");
        ui("Sweep Temp", "टेम्प साफ़ करें", "টেম্প পরিষ্কার");
        ui("PROVIDER HEALTH & RECENT PULLS", "प्रोवाइडर हेल्थ और हाल की पुल", "প্রোভাইডার হেলথ ও সাম্প্রতিক পুল");
        ui("Test Now", "अभी जांचें", "এখনই পরীক্ষা");
        ui("Clear", "साफ़ करें", "পরিষ্কার");
        ui("VAULT BACKUP & TOKENS", "वॉल्ट बैकअप और टोकन", "ভল্ট ব্যাকআপ ও টোকেন");
        ui("Export Vault", "वॉल्ट एक्सपोर्ट करें", "ভল্ট এক্সপোর্ট করুন");
        ui("Import Vault", "वॉल्ट इम्पोर्ट करें", "ভল্ট ইমপোর্ট করুন");
        ui("Clear Tokens", "टोकन साफ़ करें", "টোকেন পরিষ্কার");
        ui("ACTIVITY LOG", "एक्टिविटी लॉग", "অ্যাক্টিভিটি লগ");
        ui("Copy", "कॉपी", "কপি");
        ui("Mahaan Token Log", "Mahaan टोकन लॉग", "Mahaan টোকেন লগ");
        ui("Log copied", "लॉग कॉपी हो गया", "লগ কপি হয়েছে");
        ui("Show ▾", "दिखाएँ ▾", "দেখান ▾");
        ui("Hide ▴", "छिपाएँ ▴", "লুকান ▴");
        ui("Clean Builds", "बिल्ड साफ़ करें", "বিল্ড পরিষ্কার");
        ui("Self Test", "सेल्फ टेस्ट", "সেলফ টেস্ট");
        ui("GMAIL ACCOUNTS", "जीमेल खाते", "জিমেইল অ্যাকাউন্ট");
        ui("No Gmail connected", "कोई जीमेल जुड़ा नहीं है", "কোনো জিমেইল যুক্ত নেই");
        ui("Tap here or Login to connect an account", "खाता जोड़ने के लिए यहाँ टैप करें या लॉगिन करें", "অ্যাকাউন্ট যুক্ত করতে এখানে ট্যাপ করুন বা লগইন করুন");
        ui("↻ Refresh", "↻ रीफ़्रेश", "↻ রিফ্রেশ");
        ui("Tokens Healthy", "टोकन स्वस्थ हैं", "টোকেন সুস্থ আছে");
        ui("QUICK START GUIDE", "त्वरित शुरुआत गाइड", "দ্রুত শুরু গাইড");
        ui("1. Sign in with your Gmail account", "1. अपने Gmail खाते से साइन इन करें", "1. আপনার Gmail অ্যাকাউন্ট দিয়ে সাইন ইন করুন");
        ui("2. Patch or clone a ShareChat APK", "2. ShareChat APK पैच या क्लोन करें", "2. ShareChat APK প্যাচ বা ক্লোন করুন");
        ui("✓ 1. Gmail account connected", "✓ 1. Gmail खाता जुड़ गया", "✓ 1. Gmail অ্যাকাউন্ট যুক্ত হয়েছে");
        ui("✓ 2. At least one clone patched", "✓ 2. कम से कम एक क्लोन पैच हो गया", "✓ 2. অন্তত একটি ক্লোন প্যাচ হয়েছে");
        ui("Loading apps...", "ऐप लोड हो रहे हैं...", "অ্যাপ লোড হচ্ছে...");
        ui("Ready", "तैयार", "প্রস্তুত");
        ui("Legacy", "पुराना", "পুরোনো");
        ui("Not Patched", "पैच नहीं हुआ", "প্যাচ হয়নি");
        ui("Shielded", "सुरक्षित", "সুরক্ষিত");
        ui("Fix Outdated", "पुराने ठीक करें", "পুরোনো ঠিক করুন");
        ui("Pin Gmail", "जीमेल पिन करें", "জিমেইল পিন করুন");
        ui("Clean Builds", "बिल्ड साफ़ करें", "বিল্ড পরিষ্কার");
        ui("Built APK cache is empty", "बिल्ट APK कैश खाली है", "বিল্ট APK ক্যাশ খালি");
        ui("Loading apps...", "ऐप लोड हो रहे हैं...", "অ্যাপ লোড হচ্ছে...");
        ui("Update", "अपडेट", "আপডেট");
        ui("Fix", "ठीक करें", "ঠিক করুন");
        ui("Check", "जांचें", "পরীক্ষা");
        ui("Install", "इंस्टॉल", "ইনস্টল");
        ui("Share", "शेयर", "শেয়ার");
        ui("Open", "खोलें", "খুলুন");
        ui("Update needed", "अपडेट ज़रूरी", "আপডেট প্রয়োজন");
        ui("Unpatched", "पैच नहीं हुआ", "প্যাচ হয়নি");
        ui("1-Tap Update", "1-टैप अपडेट", "1-ট্যাপ আপডেট");
        ui("Open Live", "लाइव खोलें", "লাইভ খুলুন");
        ui("Patching APK in background...", "APK बैकग्राउंड में पैच हो रहा है...", "APK ব্যাকগ্রাউন্ডে প্যাচ হচ্ছে...");
        ui("Cancelling background build queue...", "बैकग्राउंड बिल्ड कतार रद्द हो रही है...", "ব্যাকগ্রাউন্ড বিল্ড সারি বাতিল হচ্ছে...");
        ui("No built APKs cached yet. Pick an app, APK file, or folder above to patch or clone.", "अभी कोई बिल्ट APK कैश में नहीं है। पैच या क्लोन करने के लिए ऊपर ऐप, APK फ़ाइल या फ़ोल्डर चुनें।", "এখনও কোনো বিল্ট APK ক্যাশে নেই। প্যাচ বা ক্লোন করতে উপরে অ্যাপ, APK ফাইল বা ফোল্ডার বাছুন।");
        ui("No pulls recorded yet. Tap 'Test Now' or open a patched ShareChat clone.", "अभी कोई पुल रिकॉर्ड नहीं है। 'अभी जांचें' पर टैप करें या पैच किया ShareChat क्लोन खोलें।", "এখনও কোনো পুল রেকর্ড নেই। 'এখনই পরীক্ষা' ট্যাপ করুন বা প্যাচ করা ShareChat ক্লোন খুলুন।");
        ui("Fix All", "सभी ठीक करें", "সব ঠিক করুন");
        ui("No apps match your search or filter.", "आपकी खोज या फ़िल्टर से कोई ऐप मेल नहीं खाता।", "আপনার সার্চ বা ফিল্টারে কোনো অ্যাপ মেলেনি।");
        ui("⇅ Recent", "⇅ हाल के", "⇅ সাম্প্রতিক");
        ui("⇅ Fix", "⇅ ठीक करें", "⇅ ঠিক করুন");
        ui("⇅ Smart", "⇅ स्मार्ट", "⇅ স্মার্ট");
        ui("Close", "बंद करें", "বন্ধ করুন");
        ui("Cancel", "रद्द करें", "বাতিল");
        ui("Save", "सहेजें", "সংরক্ষণ");
        ui("Stop", "रोकें", "থামান");
        ui("Skip", "छोड़ें", "এড়িয়ে যান");
        ui("Stop", "रोकें", "থামান");

        /* Patch Studio */
        ui("Patch & Clone Studio", "पैच और क्लोन स्टूडियो", "প্যাচ ও ক্লোন স্টুডিও");
        ui("Patching APK...", "APK पैच हो रहा है...", "APK প্যাচ হচ্ছে...");
        ui("Running in background...", "बैकग्राउंड में चल रहा है...", "ব্যাকগ্রাউন্ডে চলছে...");
        ui("Install Now", "अभी इंस्टॉल करें", "এখনই ইনস্টল করুন");
        ui("Stopping...", "रुक रहा है...", "থামছে...");
        ui("Cancelling active build queue...", "सक्रिय बिल्ड कतार रद्द हो रही है...", "সক্রিয় বিল্ড সারি বাতিল হচ্ছে...");
        ui("Standard OAuth", "स्टैंडर्ड OAuth", "স্ট্যান্ডার্ড OAuth");
        ui("Needs Gmail Fix", "Gmail फिक्स ज़रूरी", "Gmail ফিক্স প্রয়োজন");
        ui("Signed v2+v3", "v2+v3 साइन्ड", "v2+v3 সাইনড");
        ui("Manifest OK", "मैनिफ़ेस्ट ठीक", "ম্যানিফেস্ট ঠিক");
        ui("MahaanHook OK", "MahaanHook ठीक", "MahaanHook ঠিক");
        ui("No hook", "हुक नहीं", "হুক নেই");
        ui("APK X-Ray & Breakdown ▾", "APK X-Ray और विश्लेषण ▾", "APK X-Ray ও বিশ্লেষণ ▾");
        ui("APK X-Ray & Breakdown ▴", "APK X-Ray और विश्लेषण ▴", "APK X-Ray ও বিশ্লেষণ ▴");
        ui("1-Tap Fix App", "1-टैप ऐप ठीक करें", "1-ট্যাপ অ্যাপ ঠিক করুন");
        ui("+1 Clone Now", "+1 क्लोन अभी", "+1 ক্লোন এখনই");
        ui("+ Save Current", "+ वर्तमान सहेजें", "+ বর্তমান সংরক্ষণ");
        ui("Inject Gmail Token Fix (No-Shizuku)", "Gmail टोकन फिक्स इंजेक्ट करें (No-Shizuku)", "Gmail টোকেন ফিক্স ইনজেক্ট করুন (No-Shizuku)");
        ui("Inject Gmail Token Fix", "Gmail टोकन फिक्स इंजेक्ट करें", "Gmail টোকেন ফিক্স ইনজেক্ট করুন");
        ui("Auto-login via MahaanHook v12 (GMS + OneTap + CredMgr)", "MahaanHook v12 के ज़रिए ऑटो-लॉगिन (GMS + OneTap + CredMgr)", "MahaanHook v12-এর মাধ্যমে অটো-লগইন (GMS + OneTap + CredMgr)");
        ui("Auto-Fix Provider & Perm Collisions", "प्रोवाइडर और परमिशन टकराव ऑटो-फिक्स करें", "প্রোভাইডার ও পারমিশন সংঘর্ষ অটো-ফিক্স করুন");
        ui("Show Login Toast Inside Clone", "क्लोन के अंदर लॉगिन टोस्ट दिखाएँ", "ক্লোনের ভিতরে লগইন টোস্ট দেখান");
        ui("Smaller APK", "छोटा APK", "ছোট APK");
        ui("Android 11-16 App Visibility", "Android 11-16 ऐप विज़िबिलिटी", "Android 11-16 অ্যাপ ভিজিবিলিটি");
        ui("Inject QUERY_ALL_PACKAGES so token bridge never hides", "QUERY_ALL_PACKAGES इंजेक्ट करें ताकि टोकन ब्रिज कभी छिपे नहीं", "QUERY_ALL_PACKAGES ইনজেক্ট করুন যাতে টোকেন ব্রিজ কখনো লুকিয়ে না থাকে");
        ui("Merge Splits → Single Universal .APK", "स्प्लिट मर्ज करें → सिंगल यूनिवर्सल .APK", "স্প্লিট মার্জ করুন → একক ইউনিভার্সাল .APK");
        ui("Advanced Tweaks, Seed & Batch ▾", "एडवांस ट्वीक्स, सीड और बैच ▾", "অ্যাডভান্স টুইকস, সিড ও ব্যাচ ▾");
        ui("Advanced Tweaks, Seed & Batch ▴", "एडवांस ट्वीक्स, सीड और बैच ▴", "অ্যাডভান্স টুইকস, সিড ও ব্যাচ ▴");
        ui("Unique Android ID per Clone", "हर क्लोन के लिए यूनिक Android ID", "প্রতিটি ক্লোনের জন্য ইউনিক Android ID");
        ui("Deep-Link Isolation (Clones)", "डीप-लिंक आइसोलेशन (क्लोन)", "ডিপ-লিংক আইসোলেশন (ক্লোন)");
        ui("Strip web autoVerify links so clones never hijack ShareChat URLs", "वेब autoVerify लिंक हटाएँ ताकि क्लोन ShareChat URL हाईजैक न करें", "ওয়েব autoVerify লিংক সরান যাতে ক্লোন ShareChat URL হাইজ্যাক না করে");
        ui("Keep Music Playing", "म्यूज़िक चलता रहे", "মিউজিক চলতে থাকুক");
        ui("Allow Screenshots", "स्क्रीनशॉट की अनुमति दें", "স্ক্রিনশটের অনুমতি দিন");
        ui("Bypass FLAG_SECURE black screen protection", "FLAG_SECURE ब्लैक स्क्रीन प्रोटेक्शन बायपास करें", "FLAG_SECURE ব্ল্যাক স্ক্রিন প্রোটেকশন বাইপাস করুন");
        ui("Disable Ads SDK", "विज्ञापन SDK बंद करें", "বিজ্ঞাপন SDK বন্ধ করুন");
        ui("Skip MobileAds initialization inside clone", "क्लोन के अंदर MobileAds इनिशियलाइज़ेशन छोड़ें", "ক্লোনের ভিতরে MobileAds ইনিশিয়ালাইজেশন এড়িয়ে যান");
        ui("Spoof Play Store Installer", "Play Store इंस्टॉलर स्पूफ करें", "Play Store ইনস্টলার স্পুফ করুন");
        ui("Report com.android.vending to package-installer checks", "package-installer जांच में com.android.vending रिपोर्ट करें", "package-installer চেকে com.android.vending রিপোর্ট করুন");
        ui("Spoof App Signature (Java Checks)", "ऐप सिग्नेचर स्पूफ करें (Java जांच)", "অ্যাপ সিগনেচার স্পুফ করুন (Java চেক)");
        ui("Turbo Sign (v2 + v3 when minSdk 24+)", "टर्बो साइन (minSdk 24+ पर v2 + v3)", "টার্বো সাইন (minSdk 24+ এ v2 + v3)");
        ui("Target OAuth Client ID (optional override)", "टार्गेट OAuth Client ID (वैकल्पिक ओवरराइड)", "টার্গেট OAuth Client ID (ঐচ্ছিক ওভাররাইড)");
        ui("Auto-detected Client ID", "ऑटो-डिटेक्टेड Client ID", "অটো-ডিটেক্টেড Client ID");
        ui("Batch Clone Queue:", "बैच क्लोन कतार:", "ব্যাচ ক্লোন সারি:");
        ui("Ready — runs in foreground service even if you switch apps.", "तैयार — ऐप बदलने पर भी फोरग्राउंड सेवा में चलता है।", "প্রস্তুত — অ্যাপ বদলালেও ফোরগ্রাউন্ড সার্ভিসে চলে।");
        ui("Build Patched APK", "पैच किया APK बनाएँ", "প্যাচ করা APK তৈরি করুন");
        ui("Source APK missing.", "सोर्स APK नहीं मिला।", "সোর্স APK নেই।");
        ui("App Has Protection Shield", "ऐप में प्रोटेक्शन शील्ड है", "অ্যাপে প্রোটেকশন শিল্ড আছে");
        ui("Inspect", "जांचें", "পরীক্ষা করুন");
        ui("Building in background", "बैकग्राउंड में बिल्ड हो रहा है", "ব্যাকগ্রাউন্ডে বিল্ড হচ্ছে");
        ui("Build Another", "और बिल्ड करें", "আরও বিল্ড করুন");
        ui("Cancelled.", "रद्द हो गया।", "বাতিল হয়েছে।");
        ui("Build cancelled.", "बिल्ड रद्द हो गया।", "বিল্ড বাতিল হয়েছে।");
        ui("Dismiss", "हटाएँ", "সরিয়ে দিন");
        ui("Build Ready ✓", "बिल्ड तैयार ✓", "বিল্ড প্রস্তুত ✓");
        ui("Verified ✓", "सत्यापित ✓", "যাচাইকৃত ✓");
        ui("Warning", "चेतावनी", "সতর্কতা");
        ui("Install Build", "बिल्ड इंस्टॉल करें", "বিল্ড ইনস্টল করুন");
        ui("Uninstall Existing & Install", "मौजूदा हटाकर इंस्टॉल करें", "বিদ্যমান সরিয়ে ইনস্টল করুন");
        ui("Save As", "इस रूप में सहेजें", "এভাবে সংরক্ষণ");
        ui("Sys Install", "सिस्टम इंस्टॉल", "সিস্টেম ইনস্টল");
        ui("Suggested unbound Gmail:", "सुझाया गया अनबाउंड Gmail:", "প্রস্তাবিত আনবাউন্ড Gmail:");
        ui("Custom Photo", "कस्टम फ़ोटो", "কাস্টম ছবি");
        ui("Tinted", "टिंटेड", "টিন্টেড");
        ui("Orig", "मूल", "মূল");
        ui("Pill", "पिल", "পিল");
        ui("Circle", "सर्कल", "সার্কেল");
        ui("Ribbon", "रिबन", "রিবন");
        ui("Save", "सहेजें", "সংরক্ষণ");
        ui("Rename", "नाम बदलें", "নাম পরিবর্তন");
        ui("Rename Recipe", "रेसिपी का नाम बदलें", "রেসিপি নাম পরিবর্তন");
        ui("Delete recipe", "रेसिपी हटाएँ", "রেসিপি মুছুন");
        ui("Reset", "रीसेट", "রিসেট");
        ui("Random", "रैंडम", "র‍্যান্ডম");
        ui("Package Name", "पैकेज नाम", "প্যাকেজ নাম");
        ui("App Name (optional)", "ऐप नाम (वैकल्पिक)", "অ্যাপের নাম (ঐচ্ছিক)");
        ui("Leave empty to keep original", "मूल रखने के लिए खाली छोड़ें", "মূল রাখতে খালি রাখুন");
        ui("Same Pkg", "वही पैकेज", "একই প্যাকেজ");
        ui("Sticker Clone", "स्टिकर क्लोन", "স্টিকার ক্লোন");
        ui("Sticker", "स्टिकर", "স্টিকার");
        ui("App Name", "ऐप नाम", "অ্যাপের নাম");
        ui("Icon Tint & Badge Stamp", "आइकन टिंट और बैज स्टैम्प", "আইকন টিন্ট ও ব্যাজ স্ট্যাম্প");
        ui("Choose Launcher Icon", "लॉन्चर आइकन चुनें", "লঞ্চার আইকন বাছুন");
        ui("Badge Pill Color & Shape", "बैज पिल रंग और आकार", "ব্যাজ পিল রঙ ও আকার");
        ui("Failed", "विफल", "ব্যর্থ");

        /* Gmail tab & token cards */
        ui("Paste Link / JWT", "लिंक / JWT पेस्ट करें", "লিংক / JWT পেস্ট করুন");
        ui("Auto-Assign", "ऑटो-असाइन", "অটো-অ্যাসাইন");
        ui("Active ✓", "सक्रिय ✓", "সক্রিয় ✓");
        ui("Use", "उपयोग करें", "ব্যবহার করুন");
        ui("Claims", "क्लेम्स", "ক্লেইমস");
        ui("✎ Name", "✎ नाम", "✎ নাম");
        ui("JWT", "JWT", "JWT");
        ui("Tokens Healthy", "टोकन स्वस्थ हैं", "টোকেন সুস্থ আছে");
        ui("ShareChat AUD ✓", "ShareChat AUD ✓", "ShareChat AUD ✓");
        ui("No Gmail connected", "कोई जीमेल जुड़ा नहीं है", "কোনো জিমেইল যুক্ত নেই");
        ui("System Default Browser (tap to choose)", "सिस्टम डिफ़ॉल्ट ब्राउज़र (चुनने के लिए टैप करें)", "সিস্টেম ডিফল্ট ব্রাউজার (বাছতে ট্যাপ করুন)");
        ui("Used automatically whenever you tap Login with Gmail", "जब भी आप Gmail से लॉगिन टैप करें, अपने आप उपयोग होगा", "যখনই আপনি Gmail দিয়ে লগইন ট্যাপ করবেন, স্বয়ংক্রিয়ভাবে ব্যবহৃত হবে");
        ui("Using System Default browser", "सिस्टम डिफ़ॉल्ट ब्राउज़र उपयोग हो रहा है", "সিস্টেম ডিফল্ট ব্রাউজার ব্যবহৃত হচ্ছে");
        ui("Login with Browser", "ब्राउज़र से लॉगिन करें", "ব্রাউজার দিয়ে লগইন করুন");
        ui("Saves as your default login browser & opens Google sign-in", "इसे डिफ़ॉल्ट लॉगिन ब्राउज़र के रूप में सहेजता है और Google साइन-इन खोलता है", "এটিকে ডিফল্ট লগইন ব্রাউজার হিসেবে সংরক্ষণ করে ও Google সাইন-ইন খোলে");
        ui("No web browsers found.", "कोई वेब ब्राउज़र नहीं मिला।", "কোনো ওয়েব ব্রাউজার পাওয়া যায়নি।");
        ui("Auto-Pool", "ऑटो-पूल", "অটো-পুল");
        ui("⇅ Recent", "⇅ हाल के", "⇅ সাম্প্রতিক");
        ui("AUD !", "AUD !", "AUD !");
    }
}
