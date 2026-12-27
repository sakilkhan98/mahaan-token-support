.class public final Lcom/mahaan/tokensupport/premium/LanguageManager;
.super Ljava/lang/Object;
.source "LanguageManager.java"


# static fields
.field public static final KEY_LANG:Ljava/lang/String; = "language"

.field public static final LANG_BN:Ljava/lang/String; = "bn"

.field public static final LANG_EN:Ljava/lang/String; = "en"

.field public static final LANG_HI:Ljava/lang/String; = "hi"

.field public static final PREFS:Ljava/lang/String; = "mahaan_premium_prefs"

.field private static final P_ALL:Ljava/util/regex/Pattern;

.field private static final P_DONE_AGO:Ljava/util/regex/Pattern;

.field private static final P_EXPIRED_LINE:Ljava/util/regex/Pattern;

.field private static final P_EXPIRING_N:Ljava/util/regex/Pattern;

.field private static final P_FAVS:Ljava/util/regex/Pattern;

.field private static final P_FIX_ALL:Ljava/util/regex/Pattern;

.field private static final P_FIX_N:Ljava/util/regex/Pattern;

.field private static final P_FLEET:Ljava/util/regex/Pattern;

.field private static final P_FLEET_OK:Ljava/util/regex/Pattern;

.field private static final P_GMAIL_SUMMARY:Ljava/util/regex/Pattern;

.field private static final P_HEADER_SUB:Ljava/util/regex/Pattern;

.field private static final P_HEALTHY_N:Ljava/util/regex/Pattern;

.field private static final P_HOOKS:Ljava/util/regex/Pattern;

.field private static final P_NEEDS_FIX:Ljava/util/regex/Pattern;

.field private static final P_READY_N:Ljava/util/regex/Pattern;

.field private static final P_REFRESH:Ljava/util/regex/Pattern;

.field private static final P_SAVED_ACCOUNTS:Ljava/util/regex/Pattern;

.field private static final P_TIME_LEFT_M:Ljava/util/regex/Pattern;

.field private static final P_TIME_LEFT_S:Ljava/util/regex/Pattern;

.field private static final P_USED_AGO:Ljava/util/regex/Pattern;

.field private static final STRINGS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final UI_BN:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final UI_HI:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->STRINGS:Ljava/util/Map;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->UI_HI:Ljava/util/Map;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->UI_BN:Ljava/util/Map;

    .line 24
    const-string v0, "^SAVED ACCOUNTS \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_SAVED_ACCOUNTS:Ljava/util/regex/Pattern;

    .line 25
    const-string v0, "^(\\d+) hooks$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_HOOKS:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "^Needs Fix \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_NEEDS_FIX:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "^Fix All \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FIX_ALL:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "^\u21bb Refresh \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_REFRESH:Ljava/util/regex/Pattern;

    .line 29
    const-string v0, "^\u2605 Favs \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FAVS:Ljava/util/regex/Pattern;

    .line 30
    const-string v0, "^All \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_ALL:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "^Ready \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_READY_N:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "^Healthy \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_HEALTHY_N:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, "^Expiring \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_EXPIRING_N:Ljava/util/regex/Pattern;

    .line 34
    const-string v0, "^\u21bb Fix \\((\\d+)\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FIX_N:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "^(\\d+) Ready  \u00b7  (\\d+) Fix  \u00b7  (\\d+) Expiring/Expired$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FLEET:Ljava/util/regex/Pattern;

    .line 36
    const-string v0, "^(\\d+) Ready  \u00b7  (\\d+) Fix  \u00b7  Tokens Healthy$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FLEET_OK:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "^(\\d+) valid \u00b7 (\\d+) expired \u00b7 (\\d+) clone binding\\(s\\)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_GMAIL_SUMMARY:Ljava/util/regex/Pattern;

    .line 38
    const-string v0, "^v([0-9.]+) \u00b7 (\\d+) apps \u00b7 (\\d+) Gmail$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_HEADER_SUB:Ljava/util/regex/Pattern;

    .line 39
    const-string v0, "^(\\d+)m (\\d+)s left \u00b7 ends (.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_TIME_LEFT_M:Ljava/util/regex/Pattern;

    .line 40
    const-string v0, "^(\\d+)s left \u00b7 ends (.+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_TIME_LEFT_S:Ljava/util/regex/Pattern;

    .line 41
    const-string v0, "^used (.+) ago$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_USED_AGO:Ljava/util/regex/Pattern;

    .line 42
    const-string v0, "^\u2713 (\\d+)m ago$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_DONE_AGO:Ljava/util/regex/Pattern;

    .line 43
    const-string v0, "^Expired \\(expired (.+) ago\\) \u00b7 used (.+) ago$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_EXPIRED_LINE:Ljava/util/regex/Pattern;

    .line 224
    const-string v0, "settings"

    const-string v1, "Settings"

    const-string v2, "\u0938\u0947\u091f\u093f\u0902\u0917\u094d\u0938"

    const-string v3, "\u09b8\u09c7\u099f\u09bf\u0982\u09b8"

    invoke-static {v0, v1, v2, v3}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0915\u0902\u091f\u094d\u0930\u094b\u0932 \u0938\u0947\u0902\u091f\u0930"

    const-string v4, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0995\u09a8\u09cd\u099f\u09cd\u09b0\u09cb\u09b2 \u09b8\u09c7\u09a8\u09cd\u099f\u09be\u09b0"

    const-string v5, "settings_sub"

    const-string v6, "Premium control center"

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u090f\u0921\u093f\u0936\u0928"

    const-string v4, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u098f\u09a1\u09bf\u09b6\u09a8"

    const-string v5, "premium_edition"

    const-string v6, "PREMIUM EDITION"

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0938\u094d\u0925\u093f\u0924\u093f"

    const-string v4, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09b8\u09cd\u099f\u09cd\u09af\u09be\u099f\u09be\u09b8"

    const-string v5, "premium_status"

    const-string v6, "Premium Status"

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    const-string v0, "\u0938\u092d\u0940 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092e\u0949\u0921\u094d\u092f\u0942\u0932 \u0905\u0928\u0932\u0949\u0915 \u0939\u0948\u0902 \u0914\u0930 \u0939\u0930 \u092a\u0948\u091a \u0915\u093f\u090f \u0917\u090f \u0915\u094d\u0932\u094b\u0928 \u0915\u0947 \u0932\u093f\u090f \u0938\u0915\u094d\u0930\u093f\u092f \u0939\u0948\u0902\u0964"

    const-string v4, "\u09b8\u09ac \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09ae\u09a1\u09bf\u0989\u09b2 \u0986\u09a8\u09b2\u0995 \u0995\u09b0\u09be \u098f\u09ac\u0982 \u09aa\u09cd\u09b0\u09a4\u09bf\u099f\u09bf \u09aa\u09cd\u09af\u09be\u099a \u0995\u09b0\u09be \u0995\u09cd\u09b2\u09cb\u09a8\u09c7\u09b0 \u099c\u09a8\u09cd\u09af \u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc\u0964"

    const-string v5, "premium_status_desc"

    const-string v6, "All premium modules are unlocked and active for every patched clone."

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092e\u0949\u0921\u094d\u092f\u0942\u0932"

    const-string v4, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09ae\u09a1\u09bf\u0989\u09b2"

    const-string v5, "premium_modules"

    const-string v6, "Premium Modules"

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 233
    const-string v0, "\u0938\u0915\u094d\u0930\u093f\u092f"

    const-string v4, "\u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc"

    const-string v5, "active"

    const-string v6, "ACTIVE"

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    const-string v0, "\u0939\u092e\u0947\u0936\u093e \u091a\u093e\u0932\u0942"

    const-string v4, "\u09b8\u09b0\u09cd\u09ac\u09a6\u09be \u099a\u09be\u09b2\u09c1"

    const-string v5, "always_on"

    const-string v6, "ALWAYS ON"

    invoke-static {v5, v6, v0, v4}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 235
    const-string v0, "ready"

    const-string v4, "READY"

    const-string v5, "\u0924\u0948\u092f\u093e\u0930"

    const-string v6, "\u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4"

    invoke-static {v0, v4, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    const-string v0, "\u0921\u093e\u092f\u0932\u0949\u0917 \u0915\u093f\u0932\u0930"

    const-string v7, "\u09a1\u09be\u09af\u09bc\u09be\u09b2\u0997 \u0995\u09bf\u09b2\u09be\u09b0"

    const-string v8, "dialogue_killer"

    const-string v9, "Dialogue Killer"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 237
    const-string v0, "\u092a\u0948\u091a\u093f\u0902\u0917 \u0915\u0947 \u0926\u094c\u0930\u093e\u0928 \u0915\u094d\u0932\u094b\u0928 APK \u0915\u0947 \u0905\u0902\u0926\u0930 \u0930\u094b\u0915\u0928\u0947 \u0935\u093e\u0932\u0947 \u0921\u093e\u092f\u0932\u0949\u0917 \u0914\u0930 \u0939\u0941\u0915 \u0905\u092a\u0928\u0947 \u0906\u092a \u0939\u091f\u093e \u0926\u093f\u090f \u091c\u093e\u0924\u0947 \u0939\u0948\u0902\u0964 \u092c\u093f\u0932\u094d\u0921 \u092c\u093f\u0928\u093e \u0930\u0941\u0915\u093e\u0935\u091f \u092a\u0942\u0930\u093e \u0939\u094b\u0924\u093e \u0939\u0948\u0964"

    const-string v7, "\u09aa\u09cd\u09af\u09be\u099a\u09bf\u0982\u09af\u09bc\u09c7\u09b0 \u09b8\u09ae\u09af\u09bc \u0995\u09cd\u09b2\u09cb\u09a8 APK-\u098f\u09b0 \u09ad\u09bf\u09a4\u09b0\u09c7 \u09ac\u09be\u09a7\u09be \u09b8\u09c3\u09b7\u09cd\u099f\u09bf\u0995\u09be\u09b0\u09c0 \u09a1\u09be\u09af\u09bc\u09be\u09b2\u0997 \u0993 \u09b9\u09c1\u0995 \u09b8\u09cd\u09ac\u09af\u09bc\u0982\u0995\u09cd\u09b0\u09bf\u09af\u09bc\u09ad\u09be\u09ac\u09c7 \u09ac\u09a8\u09cd\u09a7 \u09b9\u09af\u09bc\u09c7 \u09af\u09be\u09af\u09bc\u0964 \u09ac\u09bf\u09b2\u09cd\u09a1 \u0995\u09cb\u09a8\u09cb \u09ac\u09be\u09a7\u09be \u099b\u09be\u09a1\u09bc\u09be\u0987 \u09b8\u09ae\u09cd\u09aa\u09a8\u09cd\u09a8 \u09b9\u09af\u09bc\u0964"

    const-string v8, "dialogue_killer_desc"

    const-string v9, "Automatically blocks blocking dialogs and hooks inside cloned APKs while patching. Builds finish without interruption."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    const-string v0, "\u092a\u094d\u0930\u094b\u091f\u0947\u0915\u094d\u0936\u0928 \u0915\u092e\u094d\u092a\u0948\u091f\u093f\u092c\u093f\u0932\u093f\u091f\u0940"

    const-string v7, "\u09aa\u09cd\u09b0\u09cb\u099f\u09c7\u0995\u09b6\u09a8 \u0995\u09ae\u09cd\u09aa\u09cd\u09af\u09be\u099f\u09bf\u09ac\u09bf\u09b2\u09bf\u099f\u09bf"

    const-string v8, "protection"

    const-string v9, "Protection Compatibility"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    const-string v0, "\u092a\u094d\u0930\u094b\u091f\u0947\u0915\u094d\u091f\u0947\u0921 \u092f\u093e \u090f\u0928\u094d\u0915\u094d\u0930\u093f\u092a\u094d\u091f\u0947\u0921 \u0915\u094d\u0932\u094b\u0928 \u0911\u091f\u094b\u092e\u0948\u091f\u093f\u0915 \u0938\u093f\u0917\u094d\u0928\u0947\u091a\u0930 \u0938\u094d\u092a\u0942\u092b, \u0907\u0902\u0938\u094d\u091f\u0949\u0932\u0930 \u0938\u094d\u092a\u0942\u092b, FLAG_SECURE \u092c\u093e\u092f\u092a\u093e\u0938, \u0935\u093f\u091c\u094d\u091e\u093e\u092a\u0928 \u092c\u0902\u0926 \u0914\u0930 \u0911\u0921\u093f\u092f\u094b-\u092b\u094b\u0915\u0938 \u092c\u093e\u092f\u092a\u093e\u0938 \u0915\u0947 \u0938\u093e\u0925 \u0906\u0938\u093e\u0928\u0940 \u0938\u0947 \u092a\u0948\u091a \u0939\u094b\u0924\u0947 \u0939\u0948\u0902\u0964"

    const-string v7, "\u09aa\u09cd\u09b0\u09cb\u099f\u09c7\u0995\u09cd\u099f\u09c7\u09a1 \u09ac\u09be \u098f\u09a8\u0995\u09cd\u09b0\u09bf\u09aa\u09cd\u099f\u09c7\u09a1 \u0995\u09cd\u09b2\u09cb\u09a8 \u0985\u099f\u09cb\u09ae\u09c7\u099f\u09bf\u0995 \u09b8\u09bf\u0997\u09a8\u09c7\u099a\u09be\u09b0 \u09b8\u09cd\u09aa\u09c1\u09ab, \u0987\u09a8\u09b8\u09cd\u099f\u09b2\u09be\u09b0 \u09b8\u09cd\u09aa\u09c1\u09ab, FLAG_SECURE \u09ac\u09be\u0987\u09aa\u09be\u09b8, \u09ac\u09bf\u099c\u09cd\u099e\u09be\u09aa\u09a8 \u09ac\u09a8\u09cd\u09a7 \u0993 \u0985\u09a1\u09bf\u0993-\u09ab\u09cb\u0995\u09be\u09b8 \u09ac\u09be\u0987\u09aa\u09be\u09b8\u09b8\u09b9 \u09b8\u09b9\u099c\u09c7\u0987 \u09aa\u09cd\u09af\u09be\u099a \u09b9\u09af\u09bc\u0964"

    const-string v8, "protection_desc"

    const-string v9, "Protected or encrypted clones patch smoothly with automatic signature spoof, installer spoof, FLAG_SECURE bypass, ads off and audio-focus bypass."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 246
    const-string v0, "\u091f\u094b\u0915\u0928 \u0938\u092a\u094b\u0930\u094d\u091f"

    const-string v7, "\u099f\u09cb\u0995\u09c7\u09a8 \u09b8\u09be\u09aa\u09cb\u09b0\u09cd\u099f"

    const-string v8, "token_support"

    const-string v9, "Token Support"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    const-string v0, "Gmail \u091f\u094b\u0915\u0928 \u092a\u0948\u091a \u0915\u093f\u090f \u0917\u090f \u0915\u094d\u0932\u094b\u0928 \u0924\u0915 \u0938\u0941\u0930\u0915\u094d\u0937\u093f\u0924 \u0930\u0942\u092a \u0938\u0947 \u092a\u0939\u0941\u0901\u091a\u093e\u090f \u091c\u093e\u0924\u0947 \u0939\u0948\u0902 \u2014 \u0928 \u0930\u0942\u091f, \u0928 Shizuku\u0964"

    const-string v7, "Gmail \u099f\u09cb\u0995\u09c7\u09a8 \u09aa\u09cd\u09af\u09be\u099a \u0995\u09b0\u09be \u0995\u09cd\u09b2\u09cb\u09a8\u09c7 \u09a8\u09bf\u09b0\u09be\u09aa\u09a6\u09c7 \u09aa\u09cc\u0981\u099b\u09c7 \u09af\u09be\u09af\u09bc \u2014 \u09b0\u09c1\u099f \u099b\u09be\u09a1\u09bc\u09be, Shizuku \u099b\u09be\u09a1\u09bc\u09be\u0964"

    const-string v8, "token_support_desc"

    const-string v9, "Gmail tokens are delivered safely to patched clones \u2014 no root, no Shizuku."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 251
    const-string v0, "\u092d\u093e\u0937\u093e"

    const-string v7, "\u09ad\u09be\u09b7\u09be"

    const-string v8, "language"

    const-string v9, "Language"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    const-string v0, "\u0905\u092a\u0928\u0940 \u0910\u092a \u092d\u093e\u0937\u093e \u091a\u0941\u0928\u0947\u0902\u0964 \u092c\u0926\u0932\u093e\u0935 \u0924\u0941\u0930\u0902\u0924 \u0932\u093e\u0917\u0942 \u0939\u094b\u0924\u0947 \u0939\u0948\u0902\u0964"

    const-string v7, "\u0986\u09aa\u09a8\u09be\u09b0 \u0985\u09cd\u09af\u09be\u09aa\u09c7\u09b0 \u09ad\u09be\u09b7\u09be \u09ac\u09c7\u099b\u09c7 \u09a8\u09bf\u09a8\u0964 \u09aa\u09b0\u09bf\u09ac\u09b0\u09cd\u09a4\u09a8 \u09b8\u0999\u09cd\u0997\u09c7 \u09b8\u0999\u09cd\u0997\u09c7 \u09aa\u09cd\u09b0\u09af\u09cb\u099c\u09cd\u09af \u09b9\u09af\u09bc\u0964"

    const-string v8, "language_desc"

    const-string v9, "Choose your app language. Changes apply instantly."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    const-string v0, "\u092d\u093e\u0937\u093e \u092c\u0926\u0932 \u0917\u0908"

    const-string v7, "\u09ad\u09be\u09b7\u09be \u09aa\u09b0\u09bf\u09ac\u09b0\u09cd\u09a4\u09a8 \u09b9\u09af\u09bc\u09c7\u099b\u09c7"

    const-string v8, "language_changed"

    const-string v9, "Language changed"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    const-string v0, "\u091a\u092f\u0928\u093f\u0924"

    const-string v7, "\u09a8\u09bf\u09b0\u09cd\u09ac\u09be\u099a\u09bf\u09a4"

    const-string v8, "language_selected"

    const-string v9, "Selected"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    const-string v0, "\u091a\u0941\u0928\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u091f\u0948\u092a \u0915\u0930\u0947\u0902"

    const-string v7, "\u09a8\u09bf\u09b0\u09cd\u09ac\u09be\u099a\u09a8 \u0995\u09b0\u09a4\u09c7 \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09c1\u09a8"

    const-string v8, "tap_to_select"

    const-string v9, "Tap to select"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    const-string v0, "\u0910\u092a \u0915\u0947 \u092c\u093e\u0930\u0947 \u092e\u0947\u0902"

    const-string v7, "\u0985\u09cd\u09af\u09be\u09aa \u09b8\u09ae\u09cd\u09aa\u09b0\u09cd\u0995\u09c7"

    const-string v8, "about"

    const-string v9, "About"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    const-string v0, "Gmail Clone Patch -Token Support \u090f\u0915 \u0938\u094d\u0935\u0924\u0902\u0924\u094d\u0930 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u091f\u0942\u0932\u0915\u093f\u091f \u0939\u0948, \u091c\u094b \u092c\u093f\u0928\u093e \u0930\u0942\u091f \u092f\u093e Shizuku \u0915\u0947 ShareChat \u0914\u0930 \u0905\u0928\u094d\u092f Gmail-\u0932\u0949\u0917\u093f\u0928 \u0915\u094d\u0932\u094b\u0928 APK \u0915\u094b \u092a\u0948\u091a \u0915\u0930\u0924\u093e \u0939\u0948\u0964 \u092f\u0939 \u0938\u093e\u092b\u093c \u091f\u094b\u0915\u0928 \u092c\u094d\u0930\u093f\u091c \u091c\u094b\u0921\u093c\u0924\u093e \u0939\u0948, Dialogue Killer \u0938\u0947 \u092a\u094d\u0930\u094b\u091f\u0947\u0915\u094d\u091f\u0947\u0921 \u0915\u094d\u0932\u094b\u0928 \u0905\u0928\u0932\u0949\u0915 \u0915\u0930\u0924\u093e \u0939\u0948 \u0914\u0930 \u092a\u0942\u0930\u0947 \u0915\u093e\u092e \u0915\u094b \u0924\u0947\u091c\u093c, \u0938\u0941\u0930\u0915\u094d\u0937\u093f\u0924 \u0935 \u0906\u0938\u093e\u0928 \u092c\u0928\u093e\u0924\u093e \u0939\u0948\u0964"

    const-string v7, "Gmail Clone Patch -Token Support \u098f\u0995\u099f\u09bf \u09b8\u09cd\u09ac\u09be\u09a7\u09c0\u09a8 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u099f\u09c1\u09b2\u0995\u09bf\u099f, \u09af\u09be \u09b0\u09c1\u099f \u09ac\u09be Shizuku \u099b\u09be\u09a1\u09bc\u09be\u0987 ShareChat \u0993 \u0985\u09a8\u09cd\u09af\u09be\u09a8\u09cd\u09af Gmail-\u09b2\u0997\u0987\u09a8 \u0995\u09cd\u09b2\u09cb\u09a8 APK \u09aa\u09cd\u09af\u09be\u099a \u0995\u09b0\u09c7\u0964 \u098f\u099f\u09bf \u09a8\u09bf\u09b0\u09cd\u09ad\u09b0\u09af\u09cb\u0997\u09cd\u09af \u099f\u09cb\u0995\u09c7\u09a8 \u09ac\u09cd\u09b0\u09bf\u099c \u09af\u09cb\u0997 \u0995\u09b0\u09c7, Dialogue Killer \u09a6\u09bf\u09af\u09bc\u09c7 \u09aa\u09cd\u09b0\u09cb\u099f\u09c7\u0995\u09cd\u099f\u09c7\u09a1 \u0995\u09cd\u09b2\u09cb\u09a8 \u0986\u09a8\u09b2\u0995 \u0995\u09b0\u09c7 \u098f\u09ac\u0982 \u09aa\u09c1\u09b0\u09cb \u0995\u09be\u099c\u0995\u09c7 \u09a6\u09cd\u09b0\u09c1\u09a4, \u09a8\u09bf\u09b0\u09be\u09aa\u09a6 \u0993 \u09b8\u09b9\u099c \u09b0\u09be\u0996\u09c7\u0964"

    const-string v8, "about_intro"

    const-string v9, "Gmail Clone Patch -Token Support is an independent premium toolkit for patching ShareChat and other Gmail-login clone APKs without root or Shizuku. It injects a clean token bridge, unlocks protected clones with Dialogue Killer, and keeps the whole workflow fast, safe and beautifully simple."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092e\u0947\u0902 \u0915\u094d\u092f\u093e \u0939\u0948"

    const-string v7, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae\u09c7 \u09af\u09be \u0986\u099b\u09c7"

    const-string v8, "about_features_title"

    const-string v9, "What\'s inside Premium"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    const-string v0, "\u2713 Gmail \u091f\u094b\u0915\u0928 \u092c\u094d\u0930\u093f\u091c (No-Shizuku)"

    const-string v7, "\u2713 Gmail \u099f\u09cb\u0995\u09c7\u09a8 \u09ac\u09cd\u09b0\u09bf\u099c (No-Shizuku)"

    const-string v8, "feature_1"

    const-string v9, "\u2713 Gmail Token Bridge (No-Shizuku)"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    const-string v0, "\u2713 \u0921\u093e\u092f\u0932\u0949\u0917 \u0915\u093f\u0932\u0930 \u2014 \u0930\u094b\u0915\u0928\u0947 \u0935\u093e\u0932\u0947 \u092a\u0949\u092a\u0905\u092a \u092c\u0902\u0926"

    const-string v7, "\u2713 \u09a1\u09be\u09af\u09bc\u09be\u09b2\u0997 \u0995\u09bf\u09b2\u09be\u09b0 \u2014 \u09ac\u09be\u09a7\u09be \u09a6\u09c7\u0993\u09af\u09bc\u09be \u09aa\u09aa\u0986\u09aa \u09ac\u09a8\u09cd\u09a7"

    const-string v8, "feature_2"

    const-string v9, "\u2713 Dialogue Killer \u2014 blocks blocking popups"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 267
    const-string v0, "\u2713 \u092a\u094d\u0930\u094b\u091f\u0947\u0915\u094d\u0936\u0928 \u0914\u0930 \u090f\u0928\u094d\u0915\u094d\u0930\u093f\u092a\u094d\u0936\u0928 \u0915\u092e\u094d\u092a\u0948\u091f\u093f\u092c\u093f\u0932\u093f\u091f\u0940"

    const-string v7, "\u2713 \u09aa\u09cd\u09b0\u09cb\u099f\u09c7\u0995\u09b6\u09a8 \u0993 \u098f\u09a8\u0995\u09cd\u09b0\u09bf\u09aa\u09b6\u09a8 \u0995\u09ae\u09cd\u09aa\u09cd\u09af\u09be\u099f\u09bf\u09ac\u09bf\u09b2\u09bf\u099f\u09bf"

    const-string v8, "feature_3"

    const-string v9, "\u2713 Protection & Encryption Compatibility"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 268
    const-string v0, "\u2713 \u0915\u094d\u0932\u094b\u0928 \u0930\u0947\u0938\u093f\u092a\u0940 \u0915\u0947 \u0938\u093e\u0925 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092a\u0948\u091a \u0938\u094d\u091f\u0942\u0921\u093f\u092f\u094b"

    const-string v7, "\u2713 \u0995\u09cd\u09b2\u09cb\u09a8 \u09b0\u09c7\u09b8\u09bf\u09aa\u09bf\u09b8\u09b9 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09aa\u09cd\u09af\u09be\u099a \u09b8\u09cd\u099f\u09c1\u09a1\u09bf\u0993"

    const-string v8, "feature_4"

    const-string v9, "\u2713 Premium Patch Studio with Clone Recipes"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    const-string v0, "\u2713 3 \u092d\u093e\u0937\u093e\u090f\u0901 \u2014 English, \u0939\u093f\u0928\u094d\u0926\u0940, \u09ac\u09be\u0982\u09b2\u09be"

    const-string v7, "\u2713 3 \u09ad\u09be\u09b7\u09be \u2014 English, \u0939\u093f\u0928\u094d\u0926\u0940, \u09ac\u09be\u0982\u09b2\u09be"

    const-string v8, "feature_5"

    const-string v9, "\u2713 3 Languages \u2014 English, Hindi, Bangla"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    const-string v0, "\u2713 \u092c\u093f\u0932\u094d\u091f-\u0907\u0928 APK \u0938\u093e\u0907\u0928\u093f\u0902\u0917 \u0914\u0930 \u0921\u093e\u092f\u0930\u0947\u0915\u094d\u091f \u0907\u0902\u0938\u094d\u091f\u0949\u0932\u0930"

    const-string v7, "\u2713 \u09ac\u09bf\u09b2\u09cd\u099f-\u0987\u09a8 APK \u09b8\u09be\u0987\u09a8\u09bf\u0982 \u0993 \u09b8\u09b0\u09be\u09b8\u09b0\u09bf \u0987\u09a8\u09b8\u09cd\u099f\u09b2\u09be\u09b0"

    const-string v8, "feature_6"

    const-string v9, "\u2713 Built-in APK signing & direct installer"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    const-string v0, "\u2713 \u0915\u0938\u094d\u091f\u092e \u0906\u0907\u0915\u0928, \u0915\u094d\u0932\u094b\u0928 \u092c\u0948\u091c \u0914\u0930 \u0921\u0940\u092a-\u0932\u093f\u0902\u0915 \u0906\u0907\u0938\u094b\u0932\u0947\u0936\u0928"

    const-string v7, "\u2713 \u0995\u09be\u09b8\u09cd\u099f\u09ae \u0986\u0987\u0995\u09a8, \u0995\u09cd\u09b2\u09cb\u09a8 \u09ac\u09cd\u09af\u09be\u099c \u0993 \u09a1\u09bf\u09aa-\u09b2\u09bf\u0982\u0995 \u0986\u0987\u09b8\u09cb\u09b2\u09c7\u09b6\u09a8"

    const-string v8, "feature_7"

    const-string v9, "\u2713 Custom icon, clone badges & deep-link isolation"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    const-string v0, "\u0915\u094d\u0930\u0947\u0921\u093f\u091f"

    const-string v7, "\u0995\u09cd\u09b0\u09c7\u09a1\u09bf\u099f"

    const-string v8, "credits"

    const-string v9, "Credits"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 273
    const-string v0, "credit"

    const-string v7, "Created by it\'s SakiL x mahan \u203c\ufe0f"

    invoke-static {v0, v7, v7, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    const-string v0, "\u0905\u092a\u0921\u0947\u091f, \u0938\u0939\u093e\u092f\u0924\u093e \u0914\u0930 \u0915\u092e\u094d\u092f\u0941\u0928\u093f\u091f\u0940 \u092e\u0926\u0926 \u0915\u0947 \u0932\u093f\u090f \u0939\u092e\u093e\u0930\u0947 \u091f\u0947\u0932\u0940\u0917\u094d\u0930\u093e\u092e \u0938\u0947 \u091c\u0941\u0921\u093c\u0947\u0902\u0964"

    const-string v7, "\u0986\u09aa\u09a1\u09c7\u099f, \u09b8\u09b9\u09be\u09af\u09bc\u09a4\u09be \u0993 \u0995\u09ae\u09bf\u0989\u09a8\u09bf\u099f\u09bf \u09b8\u09b9\u09be\u09af\u09bc\u09a4\u09be\u09b0 \u099c\u09a8\u09cd\u09af \u0986\u09ae\u09be\u09a6\u09c7\u09b0 \u099f\u09c7\u09b2\u09bf\u0997\u09cd\u09b0\u09be\u09ae\u09c7 \u09af\u09cb\u0997 \u09a6\u09bf\u09a8\u0964"

    const-string v8, "telegram_desc"

    const-string v9, "Join our Telegram for updates, support and community help."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    const-string v0, "\u091f\u0947\u0932\u0940\u0917\u094d\u0930\u093e\u092e \u0938\u0947 \u091c\u0941\u0921\u093c\u0947\u0902"

    const-string v7, "\u099f\u09c7\u09b2\u09bf\u0997\u09cd\u09b0\u09be\u09ae\u09c7 \u09af\u09cb\u0997 \u09a6\u09bf\u09a8"

    const-string v8, "join_telegram"

    const-string v9, "Join Telegram"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    const-string v0, "\u091f\u0947\u0932\u0940\u0917\u094d\u0930\u093e\u092e \u0932\u093f\u0902\u0915 \u0928\u0939\u0940\u0902 \u0916\u0941\u0932 \u0938\u0915\u093e"

    const-string v7, "\u099f\u09c7\u09b2\u09bf\u0997\u09cd\u09b0\u09be\u09ae \u09b2\u09bf\u0982\u0995 \u0996\u09cb\u09b2\u09be \u09af\u09be\u09af\u09bc\u09a8\u09bf"

    const-string v8, "telegram_error"

    const-string v9, "Could not open Telegram link"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    const-string v0, "\u0905\u0938\u094d\u0935\u0940\u0915\u0930\u0923"

    const-string v7, "\u09a6\u09be\u09ac\u09bf\u09a4\u09cd\u09af\u09be\u0997"

    const-string v8, "disclaimer"

    const-string v9, "Disclaimer"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    const-string v0, "\u092f\u0939 \u0910\u092a \u090f\u0915 \u0938\u094d\u0935\u0924\u0902\u0924\u094d\u0930 \u0925\u0930\u094d\u0921-\u092a\u093e\u0930\u094d\u091f\u0940 \u091f\u0942\u0932 \u0939\u0948\u0964 \u0907\u0938\u0915\u093e Google, Gmail, ShareChat \u092f\u093e \u0915\u093f\u0938\u0940 \u0905\u0928\u094d\u092f \u0909\u0932\u094d\u0932\u093f\u0916\u093f\u0924 \u0910\u092a/\u0915\u0902\u092a\u0928\u0940 \u0938\u0947 \u0915\u094b\u0908 \u0938\u0902\u092c\u0902\u0927, \u0938\u092e\u0930\u094d\u0925\u0928 \u092f\u093e \u092a\u094d\u0930\u093e\u092f\u094b\u091c\u0928 \u0928\u0939\u0940\u0902 \u0939\u0948\u0964"

    const-string v7, "\u098f\u0987 \u0985\u09cd\u09af\u09be\u09aa\u099f\u09bf \u098f\u0995\u099f\u09bf \u09b8\u09cd\u09ac\u09be\u09a7\u09c0\u09a8 \u09a4\u09c3\u09a4\u09c0\u09af\u09bc \u09aa\u0995\u09cd\u09b7\u09c7\u09b0 \u099f\u09c1\u09b2\u0964 Google, Gmail, ShareChat \u09ac\u09be \u0989\u09b2\u09cd\u09b2\u09bf\u0996\u09bf\u09a4 \u0995\u09cb\u09a8\u09cb \u0985\u09cd\u09af\u09be\u09aa/\u0995\u09cb\u09ae\u09cd\u09aa\u09be\u09a8\u09bf\u09b0 \u09b8\u0999\u09cd\u0997\u09c7 \u098f\u09b0 \u0995\u09cb\u09a8\u09cb \u09b8\u09ae\u09cd\u09aa\u09b0\u09cd\u0995, \u0985\u09a8\u09c1\u09ae\u09cb\u09a6\u09a8 \u09ac\u09be \u09aa\u09c3\u09b7\u09cd\u09a0\u09aa\u09cb\u09b7\u0995\u09a4\u09be \u09a8\u09c7\u0987\u0964"

    const-string v8, "disclaimer_1"

    const-string v9, "This app is an independent third-party tool. It is not affiliated with, endorsed by, or sponsored by Google, Gmail, ShareChat, or any other app or company mentioned."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    const-string v0, "\u0907\u0938 \u091f\u0942\u0932 \u0915\u093e \u0909\u092a\u092f\u094b\u0917 \u0915\u0947\u0935\u0932 \u0909\u0928\u094d\u0939\u0940\u0902 APK \u092a\u0930 \u0915\u0930\u0947\u0902 \u091c\u094b \u0906\u092a\u0915\u0947 \u092a\u093e\u0938 \u0939\u0948\u0902 \u092f\u093e \u091c\u093f\u0928\u094d\u0939\u0947\u0902 \u092c\u0926\u0932\u0928\u0947 \u0915\u0940 \u0905\u0928\u0941\u092e\u0924\u093f \u0939\u0948\u0964 \u0907\u0938\u0915\u0947 \u0909\u092a\u092f\u094b\u0917 \u0914\u0930 \u0938\u092d\u0940 \u0932\u093e\u0917\u0942 \u0915\u093e\u0928\u0942\u0928\u094b\u0902 \u0915\u093e \u092a\u093e\u0932\u0928 \u0915\u0930\u0928\u0947 \u0915\u0940 \u091c\u093c\u093f\u092e\u094d\u092e\u0947\u0926\u093e\u0930\u0940 \u092a\u0942\u0930\u0940 \u0924\u0930\u0939 \u0906\u092a\u0915\u0940 \u0939\u0948\u0964"

    const-string v7, "\u098f\u0987 \u099f\u09c1\u09b2 \u09b6\u09c1\u09a7\u09c1\u09ae\u09be\u09a4\u09cd\u09b0 \u0986\u09aa\u09a8\u09be\u09b0 \u09ae\u09be\u09b2\u09bf\u0995\u09be\u09a8\u09be\u09a7\u09c0\u09a8 \u09ac\u09be \u09aa\u09b0\u09bf\u09ac\u09b0\u09cd\u09a4\u09a8\u09c7\u09b0 \u0985\u09a8\u09c1\u09ae\u09a4\u09bf \u09b0\u09af\u09bc\u09c7\u099b\u09c7 \u098f\u09ae\u09a8 APK-\u09a4\u09c7 \u09ac\u09cd\u09af\u09ac\u09b9\u09be\u09b0 \u0995\u09b0\u09c1\u09a8\u0964 \u098f\u09b0 \u09ac\u09cd\u09af\u09ac\u09b9\u09be\u09b0 \u098f\u09ac\u0982 \u09aa\u09cd\u09b0\u09af\u09cb\u099c\u09cd\u09af \u09b8\u09ac \u0986\u0987\u09a8 \u09ae\u09c7\u09a8\u09c7 \u099a\u09b2\u09be\u09b0 \u09a6\u09be\u09af\u09bc\u09bf\u09a4\u09cd\u09ac \u09b8\u09ae\u09cd\u09aa\u09c2\u09b0\u09cd\u09a3 \u0986\u09aa\u09a8\u09be\u09b0\u0964"

    const-string v8, "disclaimer_2"

    const-string v9, "Use this tool only on APKs you own or have permission to modify. You are solely responsible for how you use it and for complying with all applicable laws."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    const-string v0, "\u091f\u094b\u0915\u0928 \u0938\u092a\u094b\u0930\u094d\u091f \u0915\u0947\u0935\u0932 \u0936\u0948\u0915\u094d\u0937\u093f\u0915 \u0914\u0930 \u0935\u094d\u092f\u0915\u094d\u0924\u093f\u0917\u0924 \u0909\u092a\u092f\u094b\u0917 \u0915\u0947 \u0932\u093f\u090f \u0939\u0948\u0964 \u0939\u092e \u0906\u092a\u0915\u093e \u0935\u094d\u092f\u0915\u094d\u0924\u093f\u0917\u0924 \u0921\u0947\u091f\u093e \u092f\u093e Gmail \u0915\u094d\u0930\u0947\u0921\u0947\u0902\u0936\u093f\u092f\u0932 \u090f\u0915\u0924\u094d\u0930, \u0938\u0902\u0917\u094d\u0930\u0939\u093f\u0924 \u092f\u093e \u0938\u093e\u091d\u093e \u0928\u0939\u0940\u0902 \u0915\u0930\u0924\u0947\u0964"

    const-string v7, "\u099f\u09cb\u0995\u09c7\u09a8 \u09b8\u09be\u09aa\u09cb\u09b0\u09cd\u099f \u09b6\u09c1\u09a7\u09c1\u09ae\u09be\u09a4\u09cd\u09b0 \u09b6\u09bf\u0995\u09cd\u09b7\u09be\u09ae\u09c2\u09b2\u0995 \u0993 \u09ac\u09cd\u09af\u0995\u09cd\u09a4\u09bf\u0997\u09a4 \u09ac\u09cd\u09af\u09ac\u09b9\u09be\u09b0\u09c7\u09b0 \u099c\u09a8\u09cd\u09af\u0964 \u0986\u09ae\u09b0\u09be \u0986\u09aa\u09a8\u09be\u09b0 \u09ac\u09cd\u09af\u0995\u09cd\u09a4\u09bf\u0997\u09a4 \u09a4\u09a5\u09cd\u09af \u09ac\u09be Gmail \u0995\u09cd\u09b0\u09c7\u09a1\u09c7\u09a8\u09b6\u09bf\u09af\u09bc\u09be\u09b2 \u09b8\u0982\u0997\u09cd\u09b0\u09b9, \u09b8\u0982\u09b0\u0995\u09cd\u09b7\u09a3 \u09ac\u09be \u09b6\u09c7\u09af\u09bc\u09be\u09b0 \u0995\u09b0\u09bf \u09a8\u09be\u0964"

    const-string v8, "disclaimer_3"

    const-string v9, "Token support is provided for educational and personal use only. We do not collect, store or share your personal data or Gmail credentials."

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 293
    const-string v0, "\u0938\u0902\u0938\u094d\u0915\u0930\u0923"

    const-string v7, "\u09b8\u0982\u09b8\u09cd\u0995\u09b0\u09a3"

    const-string v8, "version"

    const-string v9, "Version"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    const-string v0, "app_name"

    const-string v7, "Gmail Clone Patch -Token Support"

    invoke-static {v0, v7, v7, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0905\u0928\u0932\u0949\u0915 \u00b7 \u0938\u092d\u0940 \u092b\u0940\u091a\u0930\u094d\u0938 \u092e\u0941\u092b\u093c\u094d\u0924"

    const-string v7, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0986\u09a8\u09b2\u0995 \u00b7 \u09b8\u09ac \u09ab\u09bf\u099a\u09be\u09b0 \u09ab\u09cd\u09b0\u09bf"

    const-string v8, "premium_free_note"

    const-string v9, "Premium unlocked \u00b7 All features free"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    const-string v0, "\u0935\u093e\u092a\u0938"

    const-string v7, "\u09ab\u09bf\u09b0\u09c7 \u09af\u09be\u09a8"

    const-string v8, "back"

    const-string v9, "Back"

    invoke-static {v8, v9, v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    const-string v0, "made_with"

    const-string v7, "Made with \u2764\ufe0f by SakiL x mahan"

    invoke-static {v0, v7, v7, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    const-string v0, "open_settings"

    invoke-static {v0, v1, v2, v3}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    const-string v0, "\u091a\u093e\u0932\u0942"

    const-string v1, "\u099a\u09be\u09b2\u09c1"

    const-string v2, "status_on"

    const-string v3, "ON"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 300
    const-string v0, "\u0939\u094b\u092e"

    const-string v1, "\u09b9\u09cb\u09ae"

    const-string v2, "home"

    const-string v3, "Home"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092a\u094d\u0932\u093e\u0928"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09aa\u09cd\u09b2\u09cd\u09af\u09be\u09a8"

    const-string v2, "premium_plan"

    const-string v3, "Premium Plan"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    const-string v0, "\u0932\u0949\u0915\u094d\u0921"

    const-string v1, "\u09b2\u0995 \u0995\u09b0\u09be"

    const-string v2, "plan_locked_chip"

    const-string v3, "LOCKED"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    const-string v0, "PRO \u0938\u0915\u094d\u0930\u093f\u092f"

    const-string v1, "PRO \u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc"

    const-string v2, "plan_active_chip"

    const-string v3, "PRO ACTIVE"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0932\u0949\u0915\u094d\u0921"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09b2\u0995\u09a1"

    const-string v2, "locked_edition"

    const-string v3, "PREMIUM LOCKED"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092a\u094d\u0932\u093e\u0928 \u0932\u0949\u0915 \u0939\u0948"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09aa\u09cd\u09b2\u09cd\u09af\u09be\u09a8 \u09b2\u0995 \u0995\u09b0\u09be \u0986\u099b\u09c7"

    const-string v2, "premium_locked_title"

    const-string v3, "Premium Plan Locked"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const-string v0, "Dialogue Killer, Protection Compatibility \u0914\u0930 \u0938\u092d\u0940 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092e\u0949\u0921\u094d\u092f\u0942\u0932 \u0905\u0928\u0932\u0949\u0915 \u0915\u0930\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0905\u092a\u0928\u0940 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0915\u0940 \u0926\u0930\u094d\u091c \u0915\u0930\u0947\u0902\u0964"

    const-string v1, "Dialogue Killer, Protection Compatibility \u0993 \u09b8\u09ac \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09ae\u09a1\u09bf\u0989\u09b2 \u0986\u09a8\u09b2\u0995 \u0995\u09b0\u09a4\u09c7 \u0986\u09aa\u09a8\u09be\u09b0 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0995\u09c0 \u09a6\u09bf\u09a8\u0964"

    const-string v2, "premium_locked_desc"

    const-string v3, "Enter your premium key to unlock Dialogue Killer, Protection Compatibility and every premium module."

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0915\u0940 \u0926\u0930\u094d\u091c \u0915\u0930\u0947\u0902"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0995\u09c0 \u09a6\u09bf\u09a8"

    const-string v2, "enter_key"

    const-string v3, "Enter Premium Key"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    const-string v0, "key_hint"

    const-string v1, "MAHAAN-XXXX-XXXX-XXXX"

    invoke-static {v0, v1, v1, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0905\u0928\u0932\u0949\u0915 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0986\u09a8\u09b2\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "unlock_premium"

    const-string v3, "Unlock Premium"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 315
    const-string v0, "\u0917\u0932\u0924 \u0915\u0940\u0964 \u0915\u0943\u092a\u092f\u093e \u091c\u093e\u0902\u091a\u0915\u0930 \u092b\u093f\u0930 \u0915\u094b\u0936\u093f\u0936 \u0915\u0930\u0947\u0902\u0964"

    const-string v1, "\u09ad\u09c1\u09b2 \u0995\u09c0\u0964 \u09af\u09be\u099a\u09be\u0987 \u0995\u09b0\u09c7 \u0986\u09ac\u09be\u09b0 \u099a\u09c7\u09b7\u09cd\u099f\u09be \u0995\u09b0\u09c1\u09a8\u0964"

    const-string v2, "invalid_key"

    const-string v3, "Invalid key. Please check and try again."

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0905\u0928\u0932\u0949\u0915 \u0939\u094b \u0917\u092f\u093e \ud83c\udf89"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0986\u09a8\u09b2\u0995 \u09b9\u09af\u09bc\u09c7\u099b\u09c7 \ud83c\udf89"

    const-string v2, "premium_unlocked"

    const-string v3, "Premium Unlocked \ud83c\udf89"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    const-string v0, "\u0907\u0938 \u0921\u093f\u0935\u093e\u0907\u0938 \u092a\u0930 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0938\u0915\u094d\u0930\u093f\u092f \u0939\u0948\u0964 \u0938\u092d\u0940 \u092e\u0949\u0921\u094d\u092f\u0942\u0932 \u0905\u0928\u0932\u0949\u0915 \u0939\u0948\u0902 \u0914\u0930 \u0911\u091f\u094b\u092e\u0948\u091f\u093f\u0915 \u0905\u092a\u0921\u0947\u091f \u091a\u093e\u0932\u0942 \u0939\u0948\u0902\u0964"

    const-string v1, "\u098f\u0987 \u09a1\u09bf\u09ad\u09be\u0987\u09b8\u09c7 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0986\u099b\u09c7\u0964 \u09b8\u09ac \u09ae\u09a1\u09bf\u0989\u09b2 \u0986\u09a8\u09b2\u0995 \u0995\u09b0\u09be \u098f\u09ac\u0982 \u09b8\u09cd\u09ac\u09af\u09bc\u0982\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0986\u09aa\u09a1\u09c7\u099f \u099a\u09be\u09b2\u09c1 \u0986\u099b\u09c7\u0964"

    const-string v2, "premium_unlocked_desc"

    const-string v3, "Premium is active on this device. Every module is unlocked and automatic updates are enabled."

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    const-string v0, "\u0915\u0940 \u092b\u093c\u0949\u0930\u094d\u092e\u0947\u091f: MAHAAN-XXXX-XXXX-XXXX  \u00b7  \u091f\u0947\u0932\u0940\u0917\u094d\u0930\u093e\u092e \u0938\u092a\u094b\u0930\u094d\u091f \u0938\u0947 \u0915\u0940 \u0932\u0947\u0902"

    const-string v1, "\u0995\u09c0 \u09ab\u09b0\u09ae\u09cd\u09af\u09be\u099f: MAHAAN-XXXX-XXXX-XXXX  \u00b7  \u099f\u09c7\u09b2\u09bf\u0997\u09cd\u09b0\u09be\u09ae \u09b8\u09be\u09aa\u09cb\u09b0\u09cd\u099f \u09a5\u09c7\u0995\u09c7 \u0995\u09c0 \u09a8\u09bf\u09a8"

    const-string v2, "key_help"

    const-string v3, "Key format: MAHAAN-XXXX-XXXX-XXXX  \u00b7  Get a key from Telegram support"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    const-string v0, "\u0915\u0940 \u0939\u091f\u093e\u090f\u0901"

    const-string v1, "\u0995\u09c0 \u09a8\u09bf\u09b7\u09cd\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0995\u09b0\u09c1\u09a8"

    const-string v2, "deactivate_key"

    const-string v3, "Deactivate Key"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    const-string v0, "\u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0939\u091f\u093e\u090f\u0901?"

    const-string v1, "\u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09a8\u09bf\u09b7\u09cd\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0995\u09b0\u09ac\u09c7\u09a8?"

    const-string v2, "deactivate_title"

    const-string v3, "Deactivate Premium?"

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    const-string v0, "\u0935\u0948\u0927 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0915\u0940 \u0921\u093e\u0932\u0928\u0947 \u0924\u0915 \u0910\u092a \u092b\u093f\u0930 \u0938\u0947 \u0932\u0949\u0915 \u0939\u094b \u091c\u093e\u090f\u0917\u093e\u0964"

    const-string v1, "\u09ac\u09c8\u09a7 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0995\u09c0 \u09a8\u09be \u09a6\u09c7\u0993\u09af\u09bc\u09be \u09aa\u09b0\u09cd\u09af\u09a8\u09cd\u09a4 \u0985\u09cd\u09af\u09be\u09aa \u0986\u09ac\u09be\u09b0 \u09b2\u0995 \u09b9\u09af\u09bc\u09c7 \u09af\u09be\u09ac\u09c7\u0964"

    const-string v2, "deactivate_msg"

    const-string v3, "The app will be locked again until you enter a valid premium key."

    invoke-static {v2, v3, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    const-string v0, "\u09a8\u09bf\u09b7\u09cd\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0995\u09b0\u09c1\u09a8"

    const-string v1, "deactivate"

    const-string v2, "Deactivate"

    const-string v3, "\u0939\u091f\u093e\u090f\u0901"

    invoke-static {v1, v2, v3, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    const-string v0, "\u0938\u0915\u094d\u0930\u093f\u092f \u0915\u0940"

    const-string v1, "\u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0995\u09c0"

    const-string v2, "active_key_label"

    const-string v7, "Activated Key"

    invoke-static {v2, v7, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    const-string v0, "\u0907\u0938 \u0921\u093f\u0935\u093e\u0907\u0938 \u092a\u0930 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092e\u0949\u0921\u094d\u092f\u0942\u0932 \u0932\u0949\u0915 \u0939\u0948\u0902\u0964 \u0938\u092c \u0915\u0941\u091b \u0905\u0928\u0932\u0949\u0915 \u0915\u0930\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0915\u0940 \u0938\u0915\u094d\u0930\u093f\u092f \u0915\u0930\u0947\u0902\u0964"

    const-string v1, "\u098f\u0987 \u09a1\u09bf\u09ad\u09be\u0987\u09b8\u09c7 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09ae\u09a1\u09bf\u0989\u09b2 \u09b2\u0995 \u0995\u09b0\u09be \u0986\u099b\u09c7\u0964 \u09b8\u09ac \u0986\u09a8\u09b2\u0995 \u0995\u09b0\u09a4\u09c7 \u098f\u0995\u099f\u09bf \u0995\u09c0 \u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u0995\u09b0\u09c1\u09a8\u0964"

    const-string v2, "locked_status_desc"

    const-string v7, "Premium modules are locked on this device. Activate a key to unlock everything."

    invoke-static {v2, v7, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    const-string v0, "free_ready"

    invoke-static {v0, v4, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    const-string v0, "\u0910\u092a \u0905\u092a\u0921\u0947\u091f"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa \u0986\u09aa\u09a1\u09c7\u099f"

    const-string v2, "app_updates"

    const-string v4, "App Updates"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 347
    const-string v0, "GitHub Releases \u0938\u0947 \u091c\u0941\u0921\u093c\u093e \u0939\u0941\u0906\u0964 \u0928\u090f \u0938\u0902\u0938\u094d\u0915\u0930\u0923 \u0907\u0938\u0940 \u0910\u092a \u092a\u0930 \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0914\u0930 \u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0939\u094b\u0924\u0947 \u0939\u0948\u0902, \u0906\u092a\u0915\u0940 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u0915\u0940 \u0914\u0930 \u0921\u0947\u091f\u093e \u0938\u0941\u0930\u0915\u094d\u0937\u093f\u0924 \u0930\u0939\u0924\u093e \u0939\u0948\u0964"

    const-string v1, "GitHub Releases-\u098f\u09b0 \u09b8\u0999\u09cd\u0997\u09c7 \u09af\u09c1\u0995\u09cd\u09a4\u0964 \u09a8\u09a4\u09c1\u09a8 \u09b8\u0982\u09b8\u09cd\u0995\u09b0\u09a3 \u098f\u0987 \u0985\u09cd\u09af\u09be\u09aa\u09c7\u09b0 \u0989\u09aa\u09b0\u0987 \u09a1\u09be\u0989\u09a8\u09b2\u09cb\u09a1 \u0993 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u09b9\u09af\u09bc, \u0986\u09aa\u09a8\u09be\u09b0 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0995\u09c0 \u0993 \u09a1\u09c7\u099f\u09be \u0985\u0995\u09cd\u09b7\u09c1\u09a3\u09cd\u09a3 \u09a5\u09be\u0995\u09c7\u0964"

    const-string v2, "app_updates_desc"

    const-string v4, "Connected to GitHub Releases. New versions download and install over this app, keeping your premium key and saved data."

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    const-string v0, "\u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0938\u0902\u0938\u094d\u0915\u0930\u0923"

    const-string v1, "\u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09be \u09b8\u0982\u09b8\u09cd\u0995\u09b0\u09a3"

    const-string v2, "current_version"

    const-string v4, "Installed version"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 352
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u091c\u093e\u0902\u091a\u0947\u0902"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09c1\u09a8"

    const-string v2, "check_updates"

    const-string v4, "Check for Updates"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    const-string v0, "\u0905\u092d\u0940 \u0905\u092a\u0921\u0947\u091f \u0915\u0930\u0947\u0902"

    const-string v1, "\u098f\u0996\u09a8\u0987 \u0986\u09aa\u09a1\u09c7\u099f \u0995\u09b0\u09c1\u09a8"

    const-string v2, "update_now"

    const-string v4, "Update Now"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    const-string v0, "\u092c\u093e\u0926 \u092e\u0947\u0902"

    const-string v1, "\u09aa\u09b0\u09c7"

    const-string v2, "later"

    const-string v4, "Later"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    const-string v0, "GitHub \u092a\u0930 \u0928\u092f\u093e \u0930\u093f\u0932\u0940\u091c\u093c \u0922\u0942\u0901\u0922\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \'\u0905\u092a\u0921\u0947\u091f \u091c\u093e\u0902\u091a\u0947\u0902\' \u092a\u0930 \u091f\u0948\u092a \u0915\u0930\u0947\u0902\u0964"

    const-string v1, "GitHub-\u098f \u09a8\u09a4\u09c1\u09a8 \u09b0\u09bf\u09b2\u09bf\u099c \u0996\u09c1\u0981\u099c\u09a4\u09c7 \'\u0986\u09aa\u09a1\u09c7\u099f \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09c1\u09a8\' \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09c1\u09a8\u0964"

    const-string v2, "update_idle"

    const-string v4, "Tap Check for Updates to look for a new release on GitHub."

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    const-string v0, "GitHub \u0930\u093f\u0932\u0940\u091c\u093c \u091c\u093e\u0902\u091a \u0930\u0939\u0947 \u0939\u0948\u0902\u2026"

    const-string v1, "GitHub \u09b0\u09bf\u09b2\u09bf\u099c \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09be \u09b9\u099a\u09cd\u099b\u09c7\u2026"

    const-string v2, "update_checking"

    const-string v4, "Checking GitHub releases\u2026"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 360
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u091c\u093e\u0902\u091a \u0935\u093f\u092b\u0932"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u09ac\u09cd\u09af\u09b0\u09cd\u09a5"

    const-string v2, "update_error"

    const-string v4, "Update check failed"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    const-string v0, "\u0905\u092d\u0940 \u0915\u094b\u0908 \u0930\u093f\u0932\u0940\u091c\u093c \u092a\u094d\u0930\u0915\u093e\u0936\u093f\u0924 \u0928\u0939\u0940\u0902 \u0939\u0941\u0908 \u0939\u0948\u0964"

    const-string v1, "\u098f\u0996\u09a8\u09cb \u0995\u09cb\u09a8\u09cb \u09b0\u09bf\u09b2\u09bf\u099c \u09aa\u09cd\u09b0\u0995\u09be\u09b6\u09bf\u09a4 \u09b9\u09af\u09bc\u09a8\u09bf\u0964"

    const-string v2, "update_no_release"

    const-string v4, "No releases published yet."

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u0909\u092a\u0932\u092c\u094d\u0927 \u0939\u0948"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u0989\u09aa\u09b2\u09ac\u09cd\u09a7"

    const-string v2, "update_available_title"

    const-string v4, "Update Available"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    const-string v0, "GitHub \u092a\u0930 \u0928\u092f\u093e \u0938\u0902\u0938\u094d\u0915\u0930\u0923 \u0909\u092a\u0932\u092c\u094d\u0927 \u0939\u0948\u0964 \u0928\u090f \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u092b\u0940\u091a\u0930\u094d\u0938 \u092a\u093e\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0905\u092d\u0940 \u0905\u092a\u0921\u0947\u091f \u0915\u0930\u0947\u0902\u0964"

    const-string v1, "GitHub-\u098f \u09a8\u09a4\u09c1\u09a8 \u09b8\u0982\u09b8\u09cd\u0995\u09b0\u09a3 \u0989\u09aa\u09b2\u09ac\u09cd\u09a7\u0964 \u09a8\u09a4\u09c1\u09a8 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u09ab\u09bf\u099a\u09be\u09b0 \u09aa\u09c7\u09a4\u09c7 \u098f\u0996\u09a8\u0987 \u0986\u09aa\u09a1\u09c7\u099f \u0995\u09b0\u09c1\u09a8\u0964"

    const-string v2, "update_available_msg"

    const-string v4, "A new version is available on GitHub. Update now to get the latest premium features."

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    const-string v0, "\u0928\u092f\u093e \u0905\u092a\u0921\u0947\u091f \u0909\u092a\u0932\u092c\u094d\u0927 \u0939\u0948"

    const-string v1, "\u09a8\u09a4\u09c1\u09a8 \u0986\u09aa\u09a1\u09c7\u099f \u0989\u09aa\u09b2\u09ac\u09cd\u09a7"

    const-string v2, "update_available_status"

    const-string v4, "New update available"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    const-string v0, "\u0906\u092a \u0928\u0935\u0940\u0928\u0924\u092e \u0938\u0902\u0938\u094d\u0915\u0930\u0923 \u092a\u0930 \u0939\u0948\u0902"

    const-string v1, "\u0986\u09aa\u09a8\u09bf \u09b8\u09b0\u09cd\u09ac\u09b6\u09c7\u09b7 \u09b8\u0982\u09b8\u09cd\u0995\u09b0\u09a3\u09c7 \u0986\u099b\u09c7\u09a8"

    const-string v2, "update_latest"

    const-string v4, "You are on the latest version"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0939\u094b \u0930\u0939\u093e \u0939\u0948"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u09a1\u09be\u0989\u09a8\u09b2\u09cb\u09a1 \u09b9\u099a\u09cd\u099b\u09c7"

    const-string v2, "update_downloading"

    const-string v4, "Downloading update"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    const-string v0, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u092a\u0942\u0930\u093e \u2014 \u0907\u0902\u0938\u094d\u091f\u0949\u0932\u0930 \u0916\u0941\u0932 \u0930\u0939\u093e \u0939\u0948\u2026"

    const-string v1, "\u09a1\u09be\u0989\u09a8\u09b2\u09cb\u09a1 \u09b8\u09ae\u09cd\u09aa\u09a8\u09cd\u09a8 \u2014 \u0987\u09a8\u09b8\u09cd\u099f\u09b2\u09be\u09b0 \u0996\u09cb\u09b2\u09be \u09b9\u099a\u09cd\u099b\u09c7\u2026"

    const-string v2, "update_downloaded"

    const-string v4, "Download complete \u2014 opening installer\u2026"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u0935\u093f\u092b\u0932"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u09ac\u09cd\u09af\u09b0\u09cd\u09a5"

    const-string v2, "update_failed"

    const-string v4, "Update failed"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u092b\u093f\u0930 \u0938\u0947 \u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0915\u0930\u0947\u0902"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u0986\u09ac\u09be\u09b0 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "update_install_again"

    const-string v4, "Install Update Again"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    const-string v0, "\u2713 \u0915\u0940-\u0906\u0927\u093e\u0930\u093f\u0924 \u092a\u094d\u0930\u0940\u092e\u093f\u092f\u092e \u090f\u0915\u094d\u091f\u093f\u0935\u0947\u0936\u0928 \u0914\u0930 GitHub \u0911\u091f\u094b \u0905\u092a\u0921\u0947\u091f"

    const-string v1, "\u2713 \u0995\u09c0-\u09ad\u09bf\u09a4\u09cd\u09a4\u09bf\u0995 \u09aa\u09cd\u09b0\u09bf\u09ae\u09bf\u09af\u09bc\u09be\u09ae \u0985\u09cd\u09af\u09be\u0995\u09cd\u099f\u09bf\u09ad\u09c7\u09b6\u09a8 \u0993 GitHub \u0985\u099f\u09cb \u0986\u09aa\u09a1\u09c7\u099f"

    const-string v2, "feature_8"

    const-string v4, "\u2713 Key-based Premium Activation & GitHub Auto Updates"

    invoke-static {v2, v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    const-string v0, "\u0910\u092a\u094d\u0938"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa\u09b8"

    const-string v2, "Apps"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    const-string v0, "\u091c\u0940\u092e\u0947\u0932"

    const-string v1, "\u099c\u09bf\u09ae\u09c7\u0987\u09b2"

    const-string v2, "Gmail"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-string v0, "\u092a\u0948\u091a"

    const-string v1, "\u09aa\u09cd\u09af\u09be\u099a"

    const-string v2, "Patch"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    const-string v0, "\u091f\u0942\u0932\u094d\u0938"

    const-string v1, "\u099f\u09c1\u09b2\u09b8"

    const-string v2, "Tools"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    const-string v0, "\u21bb \u0938\u094d\u0915\u0948\u0928"

    const-string v1, "\u21bb \u09b8\u09cd\u0995\u09cd\u09af\u09be\u09a8"

    const-string v2, "\u21bb Scan"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    const-string v0, "\u0932\u0949\u0917\u093f\u0928 \u0928\u0939\u0940\u0902 \u0939\u0948"

    const-string v1, "\u09b2\u0997\u0987\u09a8 \u0995\u09b0\u09be \u09b9\u09af\u09bc\u09a8\u09bf"

    const-string v2, "Not logged in"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    const-string v0, "\u091c\u0940\u092e\u0947\u0932 \u091c\u094b\u0921\u093c\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0932\u0949\u0917\u093f\u0928 \u092a\u0930 \u091f\u0948\u092a \u0915\u0930\u0947\u0902"

    const-string v1, "\u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u09af\u09c1\u0995\u09cd\u09a4 \u0995\u09b0\u09a4\u09c7 \u09b2\u0997\u0987\u09a8\u09c7 \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Tap Login to connect Gmail"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    const-string v0, "\u09ac\u09a6\u09b2\u09be\u09a8"

    const-string v1, "Switch"

    const-string v2, "\u092c\u0926\u0932\u0947\u0902"

    invoke-static {v1, v2, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    const-string v0, "\u0938\u0915\u094d\u0930\u093f\u092f \u091c\u0940\u092e\u0947\u0932 \u092c\u0926\u0932\u0947\u0902"

    const-string v1, "\u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u09ac\u09a6\u09b2\u09be\u09a8"

    const-string v4, "Switch Active Gmail"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    const-string v0, "\u091a\u0941\u0928\u0947\u0902 \u0915\u093f \u0915\u094c\u0928 \u0938\u093e \u0938\u0939\u0947\u091c\u093e \u0917\u092f\u093e Gmail \u0935\u0948\u0936\u094d\u0935\u093f\u0915 \u0930\u0942\u092a \u0938\u0947 \u0938\u0915\u094d\u0930\u093f\u092f \u0930\u0939\u0947"

    const-string v1, "\u09a8\u09bf\u09b0\u09cd\u09ac\u09be\u099a\u09a8 \u0995\u09b0\u09c1\u09a8 \u0995\u09cb\u09a8 \u09b8\u09c7\u09ad \u0995\u09b0\u09be Gmail \u09ac\u09bf\u09b6\u09cd\u09ac\u09ac\u09cd\u09af\u09be\u09aa\u09c0 \u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u09a5\u09be\u0995\u09ac\u09c7"

    const-string v4, "Pick which saved Gmail is active globally"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    const-string v0, "\u0906\u0917\u0947"

    const-string v1, "\u09aa\u09b0\u09ac\u09b0\u09cd\u09a4\u09c0"

    const-string v4, "Next"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    const-string v0, "\u0915\u094b\u0908 \u0905\u0928\u094d\u092f \u0938\u0915\u094d\u0930\u093f\u092f Gmail \u0924\u0948\u092f\u093e\u0930 \u0928\u0939\u0940\u0902 \u0939\u0948\u0964"

    const-string v1, "\u0985\u09a8\u09cd\u09af \u0995\u09cb\u09a8\u09cb \u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc Gmail \u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4 \u09a8\u09c7\u0987\u0964"

    const-string v4, "No other active Gmail ready."

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    const-string v0, "\u0932\u0949\u0917\u093f\u0928"

    const-string v1, "\u09b2\u0997\u0987\u09a8"

    const-string v4, "Login"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    const-string v0, "\u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 \u091a\u0941\u0928\u0947\u0902"

    const-string v1, "\u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 \u09ac\u09be\u099b\u09c1\u09a8"

    const-string v4, "Choose Browser"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    const-string v0, "\u0916\u093e\u0924\u093e \u091a\u0941\u0928\u0947\u0902 \u092f\u093e Gmail \u091f\u0948\u092c \u092a\u0930 \u0938\u092d\u0940 \u092a\u094d\u0930\u092c\u0902\u0927\u093f\u0924 \u0915\u0930\u0947\u0902"

    const-string v1, "\u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u09ac\u09be\u099b\u09c1\u09a8 \u09ac\u09be Gmail \u099f\u09cd\u09af\u09be\u09ac\u09c7 \u09b8\u09ac \u09aa\u09b0\u09bf\u099a\u09be\u09b2\u09a8\u09be \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Tap an account or manage all on the Gmail tab"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    const-string v0, "\u0910\u092a, \u092a\u0948\u0915\u0947\u091c \u092f\u093e \u091c\u0940\u092e\u0947\u0932 \u0916\u094b\u091c\u0947\u0902..."

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa, \u09aa\u09cd\u09af\u09be\u0995\u09c7\u099c \u09ac\u09be \u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u0996\u09c1\u0981\u099c\u09c1\u09a8..."

    const-string v4, "Search apps, packages, or Gmail..."

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    const-string v0, "\u0915\u0949\u092e\u094d\u092a\u0948\u0915\u094d\u091f \u2713"

    const-string v1, "\u0995\u09ae\u09cd\u09aa\u09cd\u09af\u09be\u0995\u09cd\u099f \u2713"

    const-string v4, "Compact \u2713"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 393
    const-string v0, "\u0915\u093e\u0930\u094d\u0921\u094d\u0938"

    const-string v1, "\u0995\u09be\u09b0\u09cd\u09a1"

    const-string v4, "Cards"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    const-string v0, "\u091a\u0941\u0928\u0947\u0902"

    const-string v1, "\u09a8\u09bf\u09b0\u09cd\u09ac\u09be\u099a\u09a8"

    const-string v4, "Select"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    const-string v0, "\u0939\u094b \u0917\u092f\u093e"

    const-string v1, "\u09b8\u09ae\u09cd\u09aa\u09a8\u09cd\u09a8"

    const-string v4, "Done"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 396
    const-string v0, "+ \u0928\u092f\u093e \u091c\u0940\u092e\u0947\u0932 \u0932\u0949\u0917\u093f\u0928 \u0915\u0930\u0947\u0902"

    const-string v1, "+ \u09a8\u09a4\u09c1\u09a8 \u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u09b2\u0997\u0987\u09a8"

    const-string v4, "+ Login New Gmail"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    const-string v0, "\u21bb \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930 \u0939\u094b \u0930\u0939\u0947 \u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    const-string v1, "\u21bb \u09ae\u09c7\u09af\u09bc\u09be\u09a6 \u09b6\u09c7\u09b7 \u09b9\u0993\u09af\u09bc\u09be \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v4, "\u21bb Fix Expiring"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    const-string v0, "\u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921 \u0939\u091f\u093e\u090f\u0901"

    const-string v1, "\u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3 \u09ae\u09c1\u099b\u09c1\u09a8"

    const-string v4, "Purge Expired"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    const-string v0, "\u0915\u094b\u0908 \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921 \u0916\u093e\u0924\u093e \u0928\u0939\u0940\u0902"

    const-string v1, "\u0995\u09cb\u09a8\u09cb \u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3 \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u09a8\u09c7\u0987"

    const-string v4, "No expired accounts"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    const-string v0, "\u0908\u092e\u0947\u0932 \u092f\u093e \u0928\u093f\u0915\u0928\u0947\u092e \u0916\u094b\u091c\u0947\u0902..."

    const-string v1, "\u0987\u09ae\u09c7\u09b2 \u09ac\u09be \u09a1\u09be\u0995\u09a8\u09be\u09ae \u0996\u09c1\u0981\u099c\u09c1\u09a8..."

    const-string v4, "Search email or nickname..."

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 401
    const-string v0, "\u0938\u092d\u0940 \u0924\u0948\u092f\u093e\u0930 \u0915\u094d\u0932\u094b\u0928 \u092e\u0947\u0902 \u0916\u093e\u0924\u0947 \u0939\u0948\u0902 \u092f\u093e \u0914\u0930 \u0916\u093e\u0924\u0947 \u091c\u094b\u0921\u093c\u0947\u0902\u0964"

    const-string v1, "\u09b8\u09ac \u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4 \u0995\u09cd\u09b2\u09cb\u09a8\u09c7 \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u0986\u099b\u09c7 \u09ac\u09be \u0986\u09b0\u0993 \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u09af\u09cb\u0997 \u0995\u09b0\u09c1\u09a8\u0964"

    const-string v4, "All ready clones already have accounts or add more accounts."

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    const-string v0, "\u0907\u0902\u0938\u094d\u091f\u0949\u0932\u094d\u0921 \u0910\u092a \u091a\u0941\u0928\u0947\u0902"

    const-string v1, "\u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09be \u0985\u09cd\u09af\u09be\u09aa \u09ac\u09be\u099b\u09c1\u09a8"

    const-string v4, "Pick Installed App"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    const-string v0, "\u0906\u0907\u0915\u0928, \u0938\u0930\u094d\u091a \u0914\u0930 \u0936\u0940\u0932\u094d\u0921 \u091c\u093e\u0902\u091a \u0915\u0947 \u0938\u093e\u0925 \u0907\u0902\u0938\u094d\u091f\u0949\u0932\u094d\u0921 \u0910\u092a \u092c\u094d\u0930\u093e\u0909\u091c\u093c \u0915\u0930\u0947\u0902"

    const-string v1, "\u0986\u0987\u0995\u09a8, \u09b8\u09be\u09b0\u09cd\u099a \u0993 \u09b6\u09bf\u09b2\u09cd\u09a1 \u099a\u09c7\u0995\u09b8\u09b9 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09be \u0985\u09cd\u09af\u09be\u09aa \u09ac\u09cd\u09b0\u09be\u0989\u099c \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Browse installed apps with icons, search & shield check"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    const-string v0, "\u0938\u094d\u091f\u094b\u0930\u0947\u091c \u0938\u0947 .APK / \u092c\u0902\u0921\u0932 \u091a\u0941\u0928\u0947\u0902"

    const-string v1, "\u09b8\u09cd\u099f\u09cb\u09b0\u09c7\u099c \u09a5\u09c7\u0995\u09c7 .APK / \u09ac\u09be\u09a8\u09cd\u09a1\u09c7\u09b2 \u09ac\u09be\u099b\u09c1\u09a8"

    const-string v4, "Pick .APK / Bundle from Storage"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    const-string v0, "\u0921\u093e\u0909\u0928\u0932\u094b\u0921 \u0915\u093f\u092f\u093e \u0917\u092f\u093e \u0915\u094b\u0908 \u092d\u0940 ShareChat \u092f\u093e \u0915\u094d\u0932\u094b\u0928 APK \u0932\u094b\u0921 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09a1\u09be\u0989\u09a8\u09b2\u09cb\u09a1 \u0995\u09b0\u09be \u09af\u09c7\u0995\u09cb\u09a8\u09cb ShareChat \u09ac\u09be \u0995\u09cd\u09b2\u09cb\u09a8 APK \u09b2\u09cb\u09a1 \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Load any downloaded ShareChat or clone APK"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    const-string v0, "APK \u092b\u093c\u094b\u0932\u094d\u0921\u0930 \u0938\u094d\u0915\u0948\u0928 \u0915\u0930\u0947\u0902 (X-Ray)"

    const-string v1, "APK \u09ab\u09cb\u09b2\u09cd\u09a1\u09be\u09b0 \u09b8\u09cd\u0995\u09cd\u09af\u09be\u09a8 \u0995\u09b0\u09c1\u09a8 (X-Ray)"

    const-string v4, "Scan APK Folder (X-Ray)"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    const-string v0, "Downloads \u092f\u093e \u092c\u0948\u0915\u0905\u092a \u092b\u093c\u094b\u0932\u094d\u0921\u0930 \u092e\u0947\u0902 APK \u092c\u0948\u0915\u0905\u092a \u0915\u0940 \u092c\u0948\u091a \u091c\u093e\u0902\u091a \u0915\u0930\u0947\u0902"

    const-string v1, "Downloads \u09ac\u09be \u09ac\u09cd\u09af\u09be\u0995\u0986\u09aa \u09ab\u09cb\u09b2\u09cd\u09a1\u09be\u09b0\u09c7 APK \u09ac\u09cd\u09af\u09be\u0995\u0986\u09aa \u09ac\u09cd\u09af\u09be\u099a \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Batch inspect APK backups in Downloads or backup folders"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    const-string v0, "\u092c\u093e\u0939\u0930\u0940 APK / \u092c\u0902\u0921\u0932 \u0915\u0940 \u091c\u093e\u0902\u091a \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09be\u09b9\u09cd\u09af\u09bf\u0995 APK / \u09ac\u09be\u09a8\u09cd\u09a1\u09c7\u09b2 \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Inspect External APK / Bundle"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    const-string v0, "\u092c\u093f\u0932\u094d\u0921 \u0938\u0947 \u092a\u0939\u0932\u0947 Client ID, hook v12, v2+v3 \u0938\u0930\u094d\u091f \u0914\u0930 \u0915\u0949\u0928\u094d\u092b\u094d\u0932\u093f\u0915\u094d\u091f \u091c\u093e\u0902\u091a\u0947\u0902"

    const-string v1, "\u09ac\u09bf\u09b2\u09cd\u09a1\u09c7\u09b0 \u0986\u0997\u09c7 Client ID, hook v12, v2+v3 \u09b8\u09be\u09b0\u09cd\u099f \u0993 \u0995\u09a8\u09ab\u09cd\u09b2\u09bf\u0995\u09cd\u099f \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Check Client ID, hook v12, v2+v3 cert & conflicts before building"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    const-string v0, ".APK / \u0938\u094d\u092a\u094d\u0932\u093f\u091f .APKS \u092b\u093c\u093e\u0907\u0932 \u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0915\u0930\u0947\u0902"

    const-string v1, ".APK / \u09b8\u09cd\u09aa\u09cd\u09b2\u09bf\u099f .APKS \u09ab\u09be\u0987\u09b2 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09c1\u09a8"

    const-string v4, "Install .APK / Split .APKS File"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    const-string v0, "\u0938\u094d\u091f\u0948\u0902\u0921\u0905\u0932\u094b\u0928 APK \u0914\u0930 Play \u0938\u094d\u092a\u094d\u0932\u093f\u091f \u092c\u0902\u0921\u0932 \u0915\u0947 \u0932\u093f\u090f \u0921\u093e\u092f\u0930\u0947\u0915\u094d\u091f \u0907\u0902\u0938\u094d\u091f\u0949\u0932\u0930"

    const-string v1, "\u09b8\u09cd\u099f\u09cd\u09af\u09be\u09a8\u09cd\u09a1\u0985\u09cd\u09af\u09be\u09b2\u09cb\u09a8 APK \u0993 Play \u09b8\u09cd\u09aa\u09cd\u09b2\u09bf\u099f \u09ac\u09be\u09a8\u09cd\u09a1\u09c7\u09b2\u09c7\u09b0 \u099c\u09a8\u09cd\u09af \u09b8\u09b0\u09be\u09b8\u09b0\u09bf \u0987\u09a8\u09b8\u09cd\u099f\u09b2\u09be\u09b0"

    const-string v4, "Direct installer for standalone APKs & Play split bundles"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    const-string v0, "\u0938\u094d\u091f\u0942\u0921\u093f\u092f\u094b \u090f\u0915\u094d\u0938\u0947\u0902\u091f \u0930\u0902\u0917"

    const-string v1, "\u09b8\u09cd\u099f\u09c1\u09a1\u09bf\u0993 \u0985\u09cd\u09af\u09be\u0995\u09b8\u09c7\u09a8\u09cd\u099f \u09b0\u0999"

    const-string v4, "Accent Studio Color"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    const-string v0, "\u0926\u093f\u0916\u093e\u0935\u091f \u0914\u0930 \u090f\u0915\u094d\u0938\u0947\u0902\u091f \u0930\u0902\u0917"

    const-string v1, "\u099a\u09c7\u09b9\u09be\u09b0\u09be \u0993 \u0985\u09cd\u09af\u09be\u0995\u09b8\u09c7\u09a8\u09cd\u099f \u09b0\u0999"

    const-string v4, "APPEARANCE & ACCENT"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    const-string v0, "\u0932\u0949\u0917\u093f\u0928 \u0914\u0930 \u0911\u091f\u094b\u092e\u0947\u0936\u0928"

    const-string v1, "\u09b2\u0997\u0987\u09a8 \u0993 \u0985\u099f\u09cb\u09ae\u09c7\u09b6\u09a8"

    const-string v4, "LOGIN & AUTOMATION"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    const-string v0, "\u0921\u093f\u092b\u093c\u0949\u0932\u094d\u091f \u0932\u0949\u0917\u093f\u0928 \u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930"

    const-string v1, "\u09a1\u09bf\u09ab\u09b2\u09cd\u099f \u09b2\u0997\u0987\u09a8 \u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0"

    const-string v4, "Default Login Browser"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    const-string v0, "\u0938\u093f\u0938\u094d\u091f\u092e \u0921\u093f\u092b\u093c\u0949\u0932\u094d\u091f"

    const-string v1, "\u09b8\u09bf\u09b8\u09cd\u099f\u09c7\u09ae \u09a1\u09bf\u09ab\u09b2\u09cd\u099f"

    const-string v4, "System Default"

    invoke-static {v4, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    const-string v0, "Change"

    const-string v1, "\u09aa\u09b0\u09bf\u09ac\u09b0\u09cd\u09a4\u09a8"

    invoke-static {v0, v2, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    const-string v0, "\u0907\u0928-\u0910\u092a \u0915\u0938\u094d\u091f\u092e \u091f\u0948\u092c\u094d\u0938 \u0913\u0935\u0930\u0932\u0947"

    const-string v1, "\u0987\u09a8-\u0985\u09cd\u09af\u09be\u09aa \u0995\u09be\u09b8\u09cd\u099f\u09ae \u099f\u09cd\u09af\u09be\u09ac\u09b8 \u0993\u09ad\u09be\u09b0\u09b2\u09c7"

    const-string v2, "In-App Custom Tabs Overlay"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    const-string v0, "Google \u0932\u0949\u0917\u093f\u0928 \u0915\u094b \u0907\u0928-\u0910\u092a Chrome/\u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 \u0936\u0940\u091f \u092e\u0947\u0902 \u0930\u0916\u0947\u0902"

    const-string v1, "Google \u09b2\u0997\u0987\u09a8 \u0987\u09a8-\u0985\u09cd\u09af\u09be\u09aa Chrome/\u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 \u09b6\u09bf\u099f\u09c7 \u09b0\u09be\u0996\u09c1\u09a8"

    const-string v2, "Keep Google login inside an in-app Chrome/browser sheet"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    const-string v0, "\u091c\u0940\u092e\u0947\u0932 \u0932\u0949\u0917\u093f\u0928 \u0915\u0947 \u092c\u093e\u0926 \u091a\u0941\u0928\u093e \u0910\u092a \u0905\u092a\u0928\u0947 \u0906\u092a \u0916\u094b\u0932\u0947\u0902"

    const-string v1, "\u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u09b2\u0997\u0987\u09a8\u09c7\u09b0 \u09aa\u09b0 \u09a8\u09bf\u09b0\u09cd\u09ac\u09be\u099a\u09bf\u09a4 \u0985\u09cd\u09af\u09be\u09aa \u09b8\u09cd\u09ac\u09af\u09bc\u0982\u0995\u09cd\u09b0\u09bf\u09af\u09bc\u09ad\u09be\u09ac\u09c7 \u0996\u09c1\u09b2\u09c1\u09a8"

    const-string v2, "Auto-open selected app after Gmail login"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    const-string v0, "\u0932\u0949\u0917\u093f\u0928 \u0915\u0948\u092a\u094d\u091a\u0930 \u0939\u094b\u0924\u0947 \u0939\u0940 \u091a\u0941\u0928\u093e \u0915\u094d\u0932\u094b\u0928 \u0932\u0949\u0928\u094d\u091a \u0915\u0930\u0947\u0902"

    const-string v1, "\u09b2\u0997\u0987\u09a8 \u0995\u09cd\u09af\u09be\u09aa\u099a\u09be\u09b0 \u09b9\u0993\u09af\u09bc\u09be \u09ae\u09be\u09a4\u09cd\u09b0 \u09a8\u09bf\u09b0\u09cd\u09ac\u09be\u099a\u09bf\u09a4 \u0995\u09cd\u09b2\u09cb\u09a8 \u099a\u09be\u09b2\u09c1 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Launches your selected clone as soon as login captures"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    const-string v0, "OAuth \u0932\u093f\u0938\u0928\u0930 \u091a\u093e\u0932\u0942 \u0930\u0916\u0947\u0902 (:43213)"

    const-string v1, "OAuth \u09b2\u09bf\u09b8\u09c7\u09a8\u09be\u09b0 \u099a\u09be\u09b2\u09c1 \u09b0\u09be\u0996\u09c1\u09a8 (:43213)"

    const-string v2, "Keep OAuth listener running (:43213)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    const-string v0, "\u0932\u094b\u0915\u0932 \u0915\u0948\u092a\u094d\u091a\u0930 \u0938\u0947\u0935\u093e \u0915\u094b \u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u092e\u0947\u0902 \u0924\u0948\u092f\u093e\u0930 \u0930\u0916\u0947\u0902"

    const-string v1, "\u09b2\u09cb\u0995\u09be\u09b2 \u0995\u09cd\u09af\u09be\u09aa\u099a\u09be\u09b0 \u09b8\u09be\u09b0\u09cd\u09ad\u09bf\u09b8 \u09ac\u09cd\u09af\u09be\u0995\u0997\u09cd\u09b0\u09be\u0989\u09a8\u09cd\u09a1\u09c7 \u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4 \u09b0\u09be\u0996\u09c1\u09a8"

    const-string v2, "Keeps local capture service ready in the background"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    const-string v0, "\u091f\u094b\u0915\u0928 \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930 \u0939\u094b\u0928\u0947 \u0938\u0947 5 \u092e\u093f\u0928\u091f \u092a\u0939\u0932\u0947 \u0938\u0942\u091a\u093f\u0924 \u0915\u0930\u0947\u0902"

    const-string v1, "\u099f\u09cb\u0995\u09c7\u09a8 \u09ae\u09c7\u09af\u09bc\u09be\u09a6 \u09b6\u09c7\u09b7\u09c7\u09b0 5 \u09ae\u09bf\u09a8\u09bf\u099f \u0986\u0997\u09c7 \u099c\u09be\u09a8\u09be\u09a8"

    const-string v2, "Notify 5m before token expires"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    const-string v0, "\u0938\u0915\u094d\u0930\u093f\u092f \u091f\u094b\u0915\u0928 \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930 \u0939\u094b\u0928\u0947 \u0938\u0947 \u092a\u0939\u0932\u0947 \u0930\u093f\u092e\u093e\u0907\u0902\u0921\u0930 \u0938\u0942\u091a\u0928\u093e"

    const-string v1, "\u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u099f\u09cb\u0995\u09c7\u09a8 \u09ae\u09c7\u09af\u09bc\u09be\u09a6 \u09b6\u09c7\u09b7\u09c7\u09b0 \u0986\u0997\u09c7 \u09b0\u09bf\u09ae\u09be\u0987\u09a8\u09cd\u09a1\u09be\u09b0 \u09a8\u09cb\u099f\u09bf\u09ab\u09bf\u0995\u09c7\u09b6\u09a8"

    const-string v2, "Reminder notification before your active token expires"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    const-string v0, "\u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921 \u091f\u094b\u0915\u0928 \u0930\u094b\u0915\u0947\u0902"

    const-string v1, "\u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3 \u099f\u09cb\u0995\u09c7\u09a8 \u0986\u099f\u0995\u09be\u09a8"

    const-string v2, "Block expired tokens"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 427
    const-string v0, "\u092a\u0941\u0930\u093e\u0928\u0947 JWT \u092d\u0947\u091c\u0928\u0947 \u0915\u0947 \u092c\u091c\u093e\u092f \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921 \u091f\u094b\u0915\u0928 \u0930\u094b\u0915\u0947\u0902"

    const-string v1, "\u09aa\u09c1\u09b0\u09cb\u09a8\u09cb JWT \u09aa\u09be\u09a0\u09be\u09a8\u09cb\u09b0 \u09ac\u09a6\u09b2\u09c7 \u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3 \u099f\u09cb\u0995\u09c7\u09a8 \u0986\u099f\u0995\u09be\u09a8"

    const-string v2, "Withhold expired tokens instead of passing old JWTs"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 428
    const-string v0, "\u0938\u092d\u0940 \u092f\u0942\u091c\u093c\u0930 \u0910\u092a \u0938\u094d\u0915\u0948\u0928 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09b8\u09ac \u0987\u0989\u099c\u09be\u09b0 \u0985\u09cd\u09af\u09be\u09aa \u09b8\u09cd\u0995\u09cd\u09af\u09be\u09a8 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Scan all user apps"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    const-string v0, "\u0905\u0932\u0917 \u0928\u093e\u092e \u0935\u093e\u0932\u0947 \u092f\u093e \u0915\u0938\u094d\u091f\u092e \u092a\u0948\u0915\u0947\u091c \u0915\u094d\u0932\u094b\u0928 \u0916\u094b\u091c\u0947\u0902"

    const-string v1, "\u09ad\u09bf\u09a8\u09cd\u09a8 \u09a8\u09be\u09ae\u09c7\u09b0 \u09ac\u09be \u0995\u09be\u09b8\u09cd\u099f\u09ae \u09aa\u09cd\u09af\u09be\u0995\u09c7\u099c \u0995\u09cd\u09b2\u09cb\u09a8 \u0996\u09c1\u0981\u099c\u09c1\u09a8"

    const-string v2, "Find heavily renamed or custom package clones"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 430
    const-string v0, "OAUTH \u0915\u094d\u0932\u093e\u0907\u0902\u091f ID"

    const-string v1, "OAUTH \u0995\u09cd\u09b2\u09be\u09af\u09bc\u09c7\u09a8\u09cd\u099f ID"

    const-string v2, "OAUTH CLIENT ID"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    const-string v0, "\u0915\u094d\u0932\u093e\u0907\u0902\u091f ID \u092c\u0926\u0932\u0947\u0902 / \u091c\u094b\u0921\u093c\u0947\u0902"

    const-string v1, "\u0995\u09cd\u09b2\u09be\u09af\u09bc\u09c7\u09a8\u09cd\u099f ID \u09ac\u09a6\u09b2\u09be\u09a8 / \u09af\u09cb\u0997 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Switch / Add Client ID"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    const-string v0, "\u0910\u092a \u0938\u0947 \u0928\u093f\u0915\u093e\u0932\u0947\u0902"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa \u09a5\u09c7\u0995\u09c7 \u09ac\u09c7\u09b0 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Extract from App"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    const-string v0, "\u0938\u094d\u091f\u0942\u0921\u093f\u092f\u094b \u0921\u093e\u092f\u0917\u094d\u0928\u094b\u0938\u094d\u091f\u093f\u0915\u094d\u0938 \u0914\u0930 \u0938\u094d\u091f\u094b\u0930\u0947\u091c"

    const-string v1, "\u09b8\u09cd\u099f\u09c1\u09a1\u09bf\u0993 \u09a1\u09be\u09af\u09bc\u09be\u0997\u09a8\u09b8\u09cd\u099f\u09bf\u0995\u09b8 \u0993 \u09b8\u09cd\u099f\u09cb\u09b0\u09c7\u099c"

    const-string v2, "STUDIO DIAGNOSTICS & STORAGE"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    const-string v0, "\u0938\u094d\u091f\u094b\u0930\u0947\u091c \u0915\u0948\u0936 \u091c\u093e\u0902\u091a \u0930\u0939\u093e \u0939\u0948..."

    const-string v1, "\u09b8\u09cd\u099f\u09cb\u09b0\u09c7\u099c \u0995\u09cd\u09af\u09be\u09b6 \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09be \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v2, "Checking storage cache..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    const-string v0, "\u0915\u094d\u0932\u094b\u0928 \u092e\u0948\u091f\u094d\u0930\u093f\u0915\u094d\u0938"

    const-string v1, "\u0995\u09cd\u09b2\u09cb\u09a8 \u09ae\u09cd\u09af\u09be\u099f\u09cd\u09b0\u09bf\u0995\u09cd\u09b8"

    const-string v2, "Clone Matrix"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    const-string v0, "\u0921\u093e\u092f\u0917\u094d\u0928\u094b\u0938\u094d\u091f\u093f\u0915\u094d\u0938"

    const-string v1, "\u09a1\u09be\u09af\u09bc\u09be\u0997\u09a8\u09b8\u09cd\u099f\u09bf\u0995\u09b8"

    const-string v2, "Diagnostics"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 437
    const-string v0, "\u092c\u0928\u0947 APK"

    const-string v1, "\u09a4\u09c8\u09b0\u09bf APK"

    const-string v2, "Built APKs"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    const-string v0, "\u091f\u0947\u092e\u094d\u092a \u0938\u093e\u092b\u093c \u0915\u0930\u0947\u0902"

    const-string v1, "\u099f\u09c7\u09ae\u09cd\u09aa \u09aa\u09b0\u09bf\u09b7\u09cd\u0995\u09be\u09b0"

    const-string v2, "Sweep Temp"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    const-string v0, "\u092a\u094d\u0930\u094b\u0935\u093e\u0907\u0921\u0930 \u0939\u0947\u0932\u094d\u0925 \u0914\u0930 \u0939\u093e\u0932 \u0915\u0940 \u092a\u0941\u0932"

    const-string v1, "\u09aa\u09cd\u09b0\u09cb\u09ad\u09be\u0987\u09a1\u09be\u09b0 \u09b9\u09c7\u09b2\u09a5 \u0993 \u09b8\u09be\u09ae\u09cd\u09aa\u09cd\u09b0\u09a4\u09bf\u0995 \u09aa\u09c1\u09b2"

    const-string v2, "PROVIDER HEALTH & RECENT PULLS"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    const-string v0, "\u0905\u092d\u0940 \u091c\u093e\u0902\u091a\u0947\u0902"

    const-string v1, "\u098f\u0996\u09a8\u0987 \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be"

    const-string v2, "Test Now"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    const-string v0, "\u0938\u093e\u092b\u093c \u0915\u0930\u0947\u0902"

    const-string v1, "\u09aa\u09b0\u09bf\u09b7\u09cd\u0995\u09be\u09b0"

    const-string v2, "Clear"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    const-string v0, "\u0935\u0949\u0932\u094d\u091f \u092c\u0948\u0915\u0905\u092a \u0914\u0930 \u091f\u094b\u0915\u0928"

    const-string v1, "\u09ad\u09b2\u09cd\u099f \u09ac\u09cd\u09af\u09be\u0995\u0986\u09aa \u0993 \u099f\u09cb\u0995\u09c7\u09a8"

    const-string v2, "VAULT BACKUP & TOKENS"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 443
    const-string v0, "\u0935\u0949\u0932\u094d\u091f \u090f\u0915\u094d\u0938\u092a\u094b\u0930\u094d\u091f \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ad\u09b2\u09cd\u099f \u098f\u0995\u09cd\u09b8\u09aa\u09cb\u09b0\u09cd\u099f \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Export Vault"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 444
    const-string v0, "\u0935\u0949\u0932\u094d\u091f \u0907\u092e\u094d\u092a\u094b\u0930\u094d\u091f \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ad\u09b2\u09cd\u099f \u0987\u09ae\u09aa\u09cb\u09b0\u09cd\u099f \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Import Vault"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 445
    const-string v0, "\u091f\u094b\u0915\u0928 \u0938\u093e\u092b\u093c \u0915\u0930\u0947\u0902"

    const-string v1, "\u099f\u09cb\u0995\u09c7\u09a8 \u09aa\u09b0\u09bf\u09b7\u09cd\u0995\u09be\u09b0"

    const-string v2, "Clear Tokens"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    const-string v0, "\u090f\u0915\u094d\u091f\u093f\u0935\u093f\u091f\u0940 \u0932\u0949\u0917"

    const-string v1, "\u0985\u09cd\u09af\u09be\u0995\u09cd\u099f\u09bf\u09ad\u09bf\u099f\u09bf \u09b2\u0997"

    const-string v2, "ACTIVITY LOG"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    const-string v0, "\u0915\u0949\u092a\u0940"

    const-string v1, "\u0995\u09aa\u09bf"

    const-string v2, "Copy"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    const-string v0, "Mahaan \u091f\u094b\u0915\u0928 \u0932\u0949\u0917"

    const-string v1, "Mahaan \u099f\u09cb\u0995\u09c7\u09a8 \u09b2\u0997"

    const-string v2, "Mahaan Token Log"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 449
    const-string v0, "\u0932\u0949\u0917 \u0915\u0949\u092a\u0940 \u0939\u094b \u0917\u092f\u093e"

    const-string v1, "\u09b2\u0997 \u0995\u09aa\u09bf \u09b9\u09af\u09bc\u09c7\u099b\u09c7"

    const-string v2, "Log copied"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    const-string v0, "\u0926\u093f\u0916\u093e\u090f\u0901 \u25be"

    const-string v1, "\u09a6\u09c7\u0996\u09be\u09a8 \u25be"

    const-string v2, "Show \u25be"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    const-string v0, "\u091b\u093f\u092a\u093e\u090f\u0901 \u25b4"

    const-string v1, "\u09b2\u09c1\u0995\u09be\u09a8 \u25b4"

    const-string v2, "Hide \u25b4"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    const-string v0, "Clean Builds"

    const-string v1, "\u092c\u093f\u0932\u094d\u0921 \u0938\u093e\u092b\u093c \u0915\u0930\u0947\u0902"

    const-string v2, "\u09ac\u09bf\u09b2\u09cd\u09a1 \u09aa\u09b0\u09bf\u09b7\u09cd\u0995\u09be\u09b0"

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    const-string v4, "\u0938\u0947\u0932\u094d\u092b \u091f\u0947\u0938\u094d\u091f"

    const-string v7, "\u09b8\u09c7\u09b2\u09ab \u099f\u09c7\u09b8\u09cd\u099f"

    const-string v8, "Self Test"

    invoke-static {v8, v4, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    const-string v4, "\u091c\u0940\u092e\u0947\u0932 \u0916\u093e\u0924\u0947"

    const-string v7, "\u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f"

    const-string v8, "GMAIL ACCOUNTS"

    invoke-static {v8, v4, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    const-string v4, "No Gmail connected"

    const-string v7, "\u0915\u094b\u0908 \u091c\u0940\u092e\u0947\u0932 \u091c\u0941\u0921\u093c\u093e \u0928\u0939\u0940\u0902 \u0939\u0948"

    const-string v8, "\u0995\u09cb\u09a8\u09cb \u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u09af\u09c1\u0995\u09cd\u09a4 \u09a8\u09c7\u0987"

    invoke-static {v4, v7, v8}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 456
    const-string v9, "\u0916\u093e\u0924\u093e \u091c\u094b\u0921\u093c\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u092f\u0939\u093e\u0901 \u091f\u0948\u092a \u0915\u0930\u0947\u0902 \u092f\u093e \u0932\u0949\u0917\u093f\u0928 \u0915\u0930\u0947\u0902"

    const-string v10, "\u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u09af\u09c1\u0995\u09cd\u09a4 \u0995\u09b0\u09a4\u09c7 \u098f\u0996\u09be\u09a8\u09c7 \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09c1\u09a8 \u09ac\u09be \u09b2\u0997\u0987\u09a8 \u0995\u09b0\u09c1\u09a8"

    const-string v11, "Tap here or Login to connect an account"

    invoke-static {v11, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 457
    const-string v9, "\u21bb \u0930\u0940\u092b\u093c\u094d\u0930\u0947\u0936"

    const-string v10, "\u21bb \u09b0\u09bf\u09ab\u09cd\u09b0\u09c7\u09b6"

    const-string v11, "\u21bb Refresh"

    invoke-static {v11, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    const-string v9, "\u091f\u094b\u0915\u0928 \u0938\u094d\u0935\u0938\u094d\u0925 \u0939\u0948\u0902"

    const-string v10, "\u099f\u09cb\u0995\u09c7\u09a8 \u09b8\u09c1\u09b8\u09cd\u09a5 \u0986\u099b\u09c7"

    const-string v11, "Tokens Healthy"

    invoke-static {v11, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    const-string v9, "\u0924\u094d\u0935\u0930\u093f\u0924 \u0936\u0941\u0930\u0941\u0906\u0924 \u0917\u093e\u0907\u0921"

    const-string v10, "\u09a6\u09cd\u09b0\u09c1\u09a4 \u09b6\u09c1\u09b0\u09c1 \u0997\u09be\u0987\u09a1"

    const-string v12, "QUICK START GUIDE"

    invoke-static {v12, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    const-string v9, "1. \u0905\u092a\u0928\u0947 Gmail \u0916\u093e\u0924\u0947 \u0938\u0947 \u0938\u093e\u0907\u0928 \u0907\u0928 \u0915\u0930\u0947\u0902"

    const-string v10, "1. \u0986\u09aa\u09a8\u09be\u09b0 Gmail \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u09a6\u09bf\u09af\u09bc\u09c7 \u09b8\u09be\u0987\u09a8 \u0987\u09a8 \u0995\u09b0\u09c1\u09a8"

    const-string v12, "1. Sign in with your Gmail account"

    invoke-static {v12, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    const-string v9, "2. ShareChat APK \u092a\u0948\u091a \u092f\u093e \u0915\u094d\u0932\u094b\u0928 \u0915\u0930\u0947\u0902"

    const-string v10, "2. ShareChat APK \u09aa\u09cd\u09af\u09be\u099a \u09ac\u09be \u0995\u09cd\u09b2\u09cb\u09a8 \u0995\u09b0\u09c1\u09a8"

    const-string v12, "2. Patch or clone a ShareChat APK"

    invoke-static {v12, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 462
    const-string v9, "\u2713 1. Gmail \u0916\u093e\u0924\u093e \u091c\u0941\u0921\u093c \u0917\u092f\u093e"

    const-string v10, "\u2713 1. Gmail \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f \u09af\u09c1\u0995\u09cd\u09a4 \u09b9\u09af\u09bc\u09c7\u099b\u09c7"

    const-string v12, "\u2713 1. Gmail account connected"

    invoke-static {v12, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 463
    const-string v9, "\u2713 2. \u0915\u092e \u0938\u0947 \u0915\u092e \u090f\u0915 \u0915\u094d\u0932\u094b\u0928 \u092a\u0948\u091a \u0939\u094b \u0917\u092f\u093e"

    const-string v10, "\u2713 2. \u0985\u09a8\u09cd\u09a4\u09a4 \u098f\u0995\u099f\u09bf \u0995\u09cd\u09b2\u09cb\u09a8 \u09aa\u09cd\u09af\u09be\u099a \u09b9\u09af\u09bc\u09c7\u099b\u09c7"

    const-string v12, "\u2713 2. At least one clone patched"

    invoke-static {v12, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    const-string v9, "\u0910\u092a \u0932\u094b\u0921 \u0939\u094b \u0930\u0939\u0947 \u0939\u0948\u0902..."

    const-string v10, "\u0985\u09cd\u09af\u09be\u09aa \u09b2\u09cb\u09a1 \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v12, "Loading apps..."

    invoke-static {v12, v9, v10}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    const-string v9, "Ready"

    invoke-static {v9, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    const-string v5, "\u092a\u0941\u0930\u093e\u0928\u093e"

    const-string v6, "\u09aa\u09c1\u09b0\u09cb\u09a8\u09cb"

    const-string v9, "Legacy"

    invoke-static {v9, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 467
    const-string v5, "\u092a\u0948\u091a \u0928\u0939\u0940\u0902 \u0939\u0941\u0906"

    const-string v6, "\u09aa\u09cd\u09af\u09be\u099a \u09b9\u09af\u09bc\u09a8\u09bf"

    const-string v9, "Not Patched"

    invoke-static {v9, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 468
    const-string v5, "\u0938\u0941\u0930\u0915\u094d\u0937\u093f\u0924"

    const-string v6, "\u09b8\u09c1\u09b0\u0995\u09cd\u09b7\u09bf\u09a4"

    const-string v9, "Shielded"

    invoke-static {v9, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 469
    const-string v5, "\u092a\u0941\u0930\u093e\u0928\u0947 \u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    const-string v6, "\u09aa\u09c1\u09b0\u09cb\u09a8\u09cb \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v9, "Fix Outdated"

    invoke-static {v9, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    const-string v5, "\u091c\u0940\u092e\u0947\u0932 \u092a\u093f\u0928 \u0915\u0930\u0947\u0902"

    const-string v6, "\u099c\u09bf\u09ae\u09c7\u0987\u09b2 \u09aa\u09bf\u09a8 \u0995\u09b0\u09c1\u09a8"

    const-string v9, "Pin Gmail"

    invoke-static {v9, v5, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 472
    const-string v0, "\u092c\u093f\u0932\u094d\u091f APK \u0915\u0948\u0936 \u0916\u093e\u0932\u0940 \u0939\u0948"

    const-string v1, "\u09ac\u09bf\u09b2\u09cd\u099f APK \u0995\u09cd\u09af\u09be\u09b6 \u0996\u09be\u09b2\u09bf"

    const-string v2, "Built APK cache is empty"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    const-string v0, "\u0910\u092a \u0932\u094b\u0921 \u0939\u094b \u0930\u0939\u0947 \u0939\u0948\u0902..."

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa \u09b2\u09cb\u09a1 \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v2, "Loading apps..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    const-string v0, "\u0905\u092a\u0921\u0947\u091f"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f"

    const-string v2, "Update"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    const-string v0, "\u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Fix"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 476
    const-string v0, "\u091c\u093e\u0902\u091a\u0947\u0902"

    const-string v1, "\u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be"

    const-string v2, "Check"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 477
    const-string v0, "\u0907\u0902\u0938\u094d\u091f\u0949\u0932"

    const-string v1, "\u0987\u09a8\u09b8\u09cd\u099f\u09b2"

    const-string v2, "Install"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    const-string v0, "\u0936\u0947\u092f\u0930"

    const-string v1, "\u09b6\u09c7\u09af\u09bc\u09be\u09b0"

    const-string v2, "Share"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    const-string v0, "\u0916\u094b\u0932\u0947\u0902"

    const-string v1, "\u0996\u09c1\u09b2\u09c1\u09a8"

    const-string v2, "Open"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 480
    const-string v0, "\u0905\u092a\u0921\u0947\u091f \u091c\u093c\u0930\u0942\u0930\u0940"

    const-string v1, "\u0986\u09aa\u09a1\u09c7\u099f \u09aa\u09cd\u09b0\u09af\u09bc\u09cb\u099c\u09a8"

    const-string v2, "Update needed"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    const-string v0, "\u092a\u0948\u091a \u0928\u0939\u0940\u0902 \u0939\u0941\u0906"

    const-string v1, "\u09aa\u09cd\u09af\u09be\u099a \u09b9\u09af\u09bc\u09a8\u09bf"

    const-string v2, "Unpatched"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 482
    const-string v0, "1-\u091f\u0948\u092a \u0905\u092a\u0921\u0947\u091f"

    const-string v1, "1-\u099f\u09cd\u09af\u09be\u09aa \u0986\u09aa\u09a1\u09c7\u099f"

    const-string v2, "1-Tap Update"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 483
    const-string v0, "\u0932\u093e\u0907\u0935 \u0916\u094b\u0932\u0947\u0902"

    const-string v1, "\u09b2\u09be\u0987\u09ad \u0996\u09c1\u09b2\u09c1\u09a8"

    const-string v2, "Open Live"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    const-string v0, "APK \u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u092e\u0947\u0902 \u092a\u0948\u091a \u0939\u094b \u0930\u0939\u093e \u0939\u0948..."

    const-string v1, "APK \u09ac\u09cd\u09af\u09be\u0995\u0997\u09cd\u09b0\u09be\u0989\u09a8\u09cd\u09a1\u09c7 \u09aa\u09cd\u09af\u09be\u099a \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v2, "Patching APK in background..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    const-string v0, "\u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u092c\u093f\u0932\u094d\u0921 \u0915\u0924\u093e\u0930 \u0930\u0926\u094d\u0926 \u0939\u094b \u0930\u0939\u0940 \u0939\u0948..."

    const-string v1, "\u09ac\u09cd\u09af\u09be\u0995\u0997\u09cd\u09b0\u09be\u0989\u09a8\u09cd\u09a1 \u09ac\u09bf\u09b2\u09cd\u09a1 \u09b8\u09be\u09b0\u09bf \u09ac\u09be\u09a4\u09bf\u09b2 \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v2, "Cancelling background build queue..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 486
    const-string v0, "\u0905\u092d\u0940 \u0915\u094b\u0908 \u092c\u093f\u0932\u094d\u091f APK \u0915\u0948\u0936 \u092e\u0947\u0902 \u0928\u0939\u0940\u0902 \u0939\u0948\u0964 \u092a\u0948\u091a \u092f\u093e \u0915\u094d\u0932\u094b\u0928 \u0915\u0930\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u090a\u092a\u0930 \u0910\u092a, APK \u092b\u093c\u093e\u0907\u0932 \u092f\u093e \u092b\u093c\u094b\u0932\u094d\u0921\u0930 \u091a\u0941\u0928\u0947\u0902\u0964"

    const-string v1, "\u098f\u0996\u09a8\u0993 \u0995\u09cb\u09a8\u09cb \u09ac\u09bf\u09b2\u09cd\u099f APK \u0995\u09cd\u09af\u09be\u09b6\u09c7 \u09a8\u09c7\u0987\u0964 \u09aa\u09cd\u09af\u09be\u099a \u09ac\u09be \u0995\u09cd\u09b2\u09cb\u09a8 \u0995\u09b0\u09a4\u09c7 \u0989\u09aa\u09b0\u09c7 \u0985\u09cd\u09af\u09be\u09aa, APK \u09ab\u09be\u0987\u09b2 \u09ac\u09be \u09ab\u09cb\u09b2\u09cd\u09a1\u09be\u09b0 \u09ac\u09be\u099b\u09c1\u09a8\u0964"

    const-string v2, "No built APKs cached yet. Pick an app, APK file, or folder above to patch or clone."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 487
    const-string v0, "\u0905\u092d\u0940 \u0915\u094b\u0908 \u092a\u0941\u0932 \u0930\u093f\u0915\u0949\u0930\u094d\u0921 \u0928\u0939\u0940\u0902 \u0939\u0948\u0964 \'\u0905\u092d\u0940 \u091c\u093e\u0902\u091a\u0947\u0902\' \u092a\u0930 \u091f\u0948\u092a \u0915\u0930\u0947\u0902 \u092f\u093e \u092a\u0948\u091a \u0915\u093f\u092f\u093e ShareChat \u0915\u094d\u0932\u094b\u0928 \u0916\u094b\u0932\u0947\u0902\u0964"

    const-string v1, "\u098f\u0996\u09a8\u0993 \u0995\u09cb\u09a8\u09cb \u09aa\u09c1\u09b2 \u09b0\u09c7\u0995\u09b0\u09cd\u09a1 \u09a8\u09c7\u0987\u0964 \'\u098f\u0996\u09a8\u0987 \u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be\' \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09c1\u09a8 \u09ac\u09be \u09aa\u09cd\u09af\u09be\u099a \u0995\u09b0\u09be ShareChat \u0995\u09cd\u09b2\u09cb\u09a8 \u0996\u09c1\u09b2\u09c1\u09a8\u0964"

    const-string v2, "No pulls recorded yet. Tap \'Test Now\' or open a patched ShareChat clone."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 488
    const-string v0, "\u0938\u092d\u0940 \u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09b8\u09ac \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Fix All"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    const-string v0, "\u0906\u092a\u0915\u0940 \u0916\u094b\u091c \u092f\u093e \u092b\u093c\u093f\u0932\u094d\u091f\u0930 \u0938\u0947 \u0915\u094b\u0908 \u0910\u092a \u092e\u0947\u0932 \u0928\u0939\u0940\u0902 \u0916\u093e\u0924\u093e\u0964"

    const-string v1, "\u0986\u09aa\u09a8\u09be\u09b0 \u09b8\u09be\u09b0\u09cd\u099a \u09ac\u09be \u09ab\u09bf\u09b2\u09cd\u099f\u09be\u09b0\u09c7 \u0995\u09cb\u09a8\u09cb \u0985\u09cd\u09af\u09be\u09aa \u09ae\u09c7\u09b2\u09c7\u09a8\u09bf\u0964"

    const-string v2, "No apps match your search or filter."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    const-string v0, "\u21c5 \u0939\u093e\u0932 \u0915\u0947"

    const-string v1, "\u21c5 \u09b8\u09be\u09ae\u09cd\u09aa\u09cd\u09b0\u09a4\u09bf\u0995"

    const-string v2, "\u21c5 Recent"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    const-string v0, "\u21c5 \u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    const-string v1, "\u21c5 \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "\u21c5 Fix"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    const-string v0, "\u21c5 \u0938\u094d\u092e\u093e\u0930\u094d\u091f"

    const-string v1, "\u21c5 \u09b8\u09cd\u09ae\u09be\u09b0\u09cd\u099f"

    const-string v2, "\u21c5 Smart"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    const-string v0, "\u092c\u0902\u0926 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09a8\u09cd\u09a7 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Close"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    const-string v0, "\u0930\u0926\u094d\u0926 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09be\u09a4\u09bf\u09b2"

    const-string v2, "Cancel"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    const-string v0, "\u0938\u0939\u0947\u091c\u0947\u0902"

    const-string v1, "\u09b8\u0982\u09b0\u0995\u09cd\u09b7\u09a3"

    const-string v2, "Save"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    const-string v0, "\u0930\u094b\u0915\u0947\u0902"

    const-string v1, "\u09a5\u09be\u09ae\u09be\u09a8"

    const-string v2, "Stop"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 497
    const-string v0, "\u091b\u094b\u0921\u093c\u0947\u0902"

    const-string v1, "\u098f\u09a1\u09bc\u09bf\u09af\u09bc\u09c7 \u09af\u09be\u09a8"

    const-string v2, "Skip"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    const-string v0, "\u0930\u094b\u0915\u0947\u0902"

    const-string v1, "\u09a5\u09be\u09ae\u09be\u09a8"

    const-string v2, "Stop"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    const-string v0, "\u092a\u0948\u091a \u0914\u0930 \u0915\u094d\u0932\u094b\u0928 \u0938\u094d\u091f\u0942\u0921\u093f\u092f\u094b"

    const-string v1, "\u09aa\u09cd\u09af\u09be\u099a \u0993 \u0995\u09cd\u09b2\u09cb\u09a8 \u09b8\u09cd\u099f\u09c1\u09a1\u09bf\u0993"

    const-string v2, "Patch & Clone Studio"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    const-string v0, "APK \u092a\u0948\u091a \u0939\u094b \u0930\u0939\u093e \u0939\u0948..."

    const-string v1, "APK \u09aa\u09cd\u09af\u09be\u099a \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v2, "Patching APK..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 503
    const-string v0, "\u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u092e\u0947\u0902 \u091a\u0932 \u0930\u0939\u093e \u0939\u0948..."

    const-string v1, "\u09ac\u09cd\u09af\u09be\u0995\u0997\u09cd\u09b0\u09be\u0989\u09a8\u09cd\u09a1\u09c7 \u099a\u09b2\u099b\u09c7..."

    const-string v2, "Running in background..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 504
    const-string v0, "\u0905\u092d\u0940 \u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0915\u0930\u0947\u0902"

    const-string v1, "\u098f\u0996\u09a8\u0987 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Install Now"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 505
    const-string v0, "\u0930\u0941\u0915 \u0930\u0939\u093e \u0939\u0948..."

    const-string v1, "\u09a5\u09be\u09ae\u099b\u09c7..."

    const-string v2, "Stopping..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    const-string v0, "\u0938\u0915\u094d\u0930\u093f\u092f \u092c\u093f\u0932\u094d\u0921 \u0915\u0924\u093e\u0930 \u0930\u0926\u094d\u0926 \u0939\u094b \u0930\u0939\u0940 \u0939\u0948..."

    const-string v1, "\u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u09ac\u09bf\u09b2\u09cd\u09a1 \u09b8\u09be\u09b0\u09bf \u09ac\u09be\u09a4\u09bf\u09b2 \u09b9\u099a\u09cd\u099b\u09c7..."

    const-string v2, "Cancelling active build queue..."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    const-string v0, "\u0938\u094d\u091f\u0948\u0902\u0921\u0930\u094d\u0921 OAuth"

    const-string v1, "\u09b8\u09cd\u099f\u09cd\u09af\u09be\u09a8\u09cd\u09a1\u09be\u09b0\u09cd\u09a1 OAuth"

    const-string v2, "Standard OAuth"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    const-string v0, "Gmail \u092b\u093f\u0915\u094d\u0938 \u091c\u093c\u0930\u0942\u0930\u0940"

    const-string v1, "Gmail \u09ab\u09bf\u0995\u09cd\u09b8 \u09aa\u09cd\u09b0\u09af\u09bc\u09cb\u099c\u09a8"

    const-string v2, "Needs Gmail Fix"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    const-string v0, "v2+v3 \u0938\u093e\u0907\u0928\u094d\u0921"

    const-string v1, "v2+v3 \u09b8\u09be\u0987\u09a8\u09a1"

    const-string v2, "Signed v2+v3"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 510
    const-string v0, "\u092e\u0948\u0928\u093f\u092b\u093c\u0947\u0938\u094d\u091f \u0920\u0940\u0915"

    const-string v1, "\u09ae\u09cd\u09af\u09be\u09a8\u09bf\u09ab\u09c7\u09b8\u09cd\u099f \u09a0\u09bf\u0995"

    const-string v2, "Manifest OK"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 511
    const-string v0, "MahaanHook \u0920\u0940\u0915"

    const-string v1, "MahaanHook \u09a0\u09bf\u0995"

    const-string v2, "MahaanHook OK"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 512
    const-string v0, "\u0939\u0941\u0915 \u0928\u0939\u0940\u0902"

    const-string v1, "\u09b9\u09c1\u0995 \u09a8\u09c7\u0987"

    const-string v2, "No hook"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 513
    const-string v0, "APK X-Ray \u0914\u0930 \u0935\u093f\u0936\u094d\u0932\u0947\u0937\u0923 \u25be"

    const-string v1, "APK X-Ray \u0993 \u09ac\u09bf\u09b6\u09cd\u09b2\u09c7\u09b7\u09a3 \u25be"

    const-string v2, "APK X-Ray & Breakdown \u25be"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    const-string v0, "APK X-Ray \u0914\u0930 \u0935\u093f\u0936\u094d\u0932\u0947\u0937\u0923 \u25b4"

    const-string v1, "APK X-Ray \u0993 \u09ac\u09bf\u09b6\u09cd\u09b2\u09c7\u09b7\u09a3 \u25b4"

    const-string v2, "APK X-Ray & Breakdown \u25b4"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    const-string v0, "1-\u091f\u0948\u092a \u0910\u092a \u0920\u0940\u0915 \u0915\u0930\u0947\u0902"

    const-string v1, "1-\u099f\u09cd\u09af\u09be\u09aa \u0985\u09cd\u09af\u09be\u09aa \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "1-Tap Fix App"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 516
    const-string v0, "+1 \u0915\u094d\u0932\u094b\u0928 \u0905\u092d\u0940"

    const-string v1, "+1 \u0995\u09cd\u09b2\u09cb\u09a8 \u098f\u0996\u09a8\u0987"

    const-string v2, "+1 Clone Now"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 517
    const-string v0, "+ \u0935\u0930\u094d\u0924\u092e\u093e\u0928 \u0938\u0939\u0947\u091c\u0947\u0902"

    const-string v1, "+ \u09ac\u09b0\u09cd\u09a4\u09ae\u09be\u09a8 \u09b8\u0982\u09b0\u0995\u09cd\u09b7\u09a3"

    const-string v2, "+ Save Current"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 518
    const-string v0, "Gmail \u091f\u094b\u0915\u0928 \u092b\u093f\u0915\u094d\u0938 \u0907\u0902\u091c\u0947\u0915\u094d\u091f \u0915\u0930\u0947\u0902 (No-Shizuku)"

    const-string v1, "Gmail \u099f\u09cb\u0995\u09c7\u09a8 \u09ab\u09bf\u0995\u09cd\u09b8 \u0987\u09a8\u099c\u09c7\u0995\u09cd\u099f \u0995\u09b0\u09c1\u09a8 (No-Shizuku)"

    const-string v2, "Inject Gmail Token Fix (No-Shizuku)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 519
    const-string v0, "Gmail \u091f\u094b\u0915\u0928 \u092b\u093f\u0915\u094d\u0938 \u0907\u0902\u091c\u0947\u0915\u094d\u091f \u0915\u0930\u0947\u0902"

    const-string v1, "Gmail \u099f\u09cb\u0995\u09c7\u09a8 \u09ab\u09bf\u0995\u09cd\u09b8 \u0987\u09a8\u099c\u09c7\u0995\u09cd\u099f \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Inject Gmail Token Fix"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 520
    const-string v0, "MahaanHook v12 \u0915\u0947 \u091c\u093c\u0930\u093f\u090f \u0911\u091f\u094b-\u0932\u0949\u0917\u093f\u0928 (GMS + OneTap + CredMgr)"

    const-string v1, "MahaanHook v12-\u098f\u09b0 \u09ae\u09be\u09a7\u09cd\u09af\u09ae\u09c7 \u0985\u099f\u09cb-\u09b2\u0997\u0987\u09a8 (GMS + OneTap + CredMgr)"

    const-string v2, "Auto-login via MahaanHook v12 (GMS + OneTap + CredMgr)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    const-string v0, "\u092a\u094d\u0930\u094b\u0935\u093e\u0907\u0921\u0930 \u0914\u0930 \u092a\u0930\u092e\u093f\u0936\u0928 \u091f\u0915\u0930\u093e\u0935 \u0911\u091f\u094b-\u092b\u093f\u0915\u094d\u0938 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09aa\u09cd\u09b0\u09cb\u09ad\u09be\u0987\u09a1\u09be\u09b0 \u0993 \u09aa\u09be\u09b0\u09ae\u09bf\u09b6\u09a8 \u09b8\u0982\u0998\u09b0\u09cd\u09b7 \u0985\u099f\u09cb-\u09ab\u09bf\u0995\u09cd\u09b8 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Auto-Fix Provider & Perm Collisions"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    const-string v0, "\u0915\u094d\u0932\u094b\u0928 \u0915\u0947 \u0905\u0902\u0926\u0930 \u0932\u0949\u0917\u093f\u0928 \u091f\u094b\u0938\u094d\u091f \u0926\u093f\u0916\u093e\u090f\u0901"

    const-string v1, "\u0995\u09cd\u09b2\u09cb\u09a8\u09c7\u09b0 \u09ad\u09bf\u09a4\u09b0\u09c7 \u09b2\u0997\u0987\u09a8 \u099f\u09cb\u09b8\u09cd\u099f \u09a6\u09c7\u0996\u09be\u09a8"

    const-string v2, "Show Login Toast Inside Clone"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 523
    const-string v0, "\u091b\u094b\u091f\u093e APK"

    const-string v1, "\u099b\u09cb\u099f APK"

    const-string v2, "Smaller APK"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 524
    const-string v0, "Android 11-16 \u0910\u092a \u0935\u093f\u091c\u093c\u093f\u092c\u093f\u0932\u093f\u091f\u0940"

    const-string v1, "Android 11-16 \u0985\u09cd\u09af\u09be\u09aa \u09ad\u09bf\u099c\u09bf\u09ac\u09bf\u09b2\u09bf\u099f\u09bf"

    const-string v2, "Android 11-16 App Visibility"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 525
    const-string v0, "QUERY_ALL_PACKAGES \u0907\u0902\u091c\u0947\u0915\u094d\u091f \u0915\u0930\u0947\u0902 \u0924\u093e\u0915\u093f \u091f\u094b\u0915\u0928 \u092c\u094d\u0930\u093f\u091c \u0915\u092d\u0940 \u091b\u093f\u092a\u0947 \u0928\u0939\u0940\u0902"

    const-string v1, "QUERY_ALL_PACKAGES \u0987\u09a8\u099c\u09c7\u0995\u09cd\u099f \u0995\u09b0\u09c1\u09a8 \u09af\u09be\u09a4\u09c7 \u099f\u09cb\u0995\u09c7\u09a8 \u09ac\u09cd\u09b0\u09bf\u099c \u0995\u0996\u09a8\u09cb \u09b2\u09c1\u0995\u09bf\u09af\u09bc\u09c7 \u09a8\u09be \u09a5\u09be\u0995\u09c7"

    const-string v2, "Inject QUERY_ALL_PACKAGES so token bridge never hides"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    const-string v0, "\u0938\u094d\u092a\u094d\u0932\u093f\u091f \u092e\u0930\u094d\u091c \u0915\u0930\u0947\u0902 \u2192 \u0938\u093f\u0902\u0917\u0932 \u092f\u0942\u0928\u093f\u0935\u0930\u094d\u0938\u0932 .APK"

    const-string v1, "\u09b8\u09cd\u09aa\u09cd\u09b2\u09bf\u099f \u09ae\u09be\u09b0\u09cd\u099c \u0995\u09b0\u09c1\u09a8 \u2192 \u098f\u0995\u0995 \u0987\u0989\u09a8\u09bf\u09ad\u09be\u09b0\u09cd\u09b8\u09be\u09b2 .APK"

    const-string v2, "Merge Splits \u2192 Single Universal .APK"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 527
    const-string v0, "\u090f\u0921\u0935\u093e\u0902\u0938 \u091f\u094d\u0935\u0940\u0915\u094d\u0938, \u0938\u0940\u0921 \u0914\u0930 \u092c\u0948\u091a \u25be"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09a1\u09ad\u09be\u09a8\u09cd\u09b8 \u099f\u09c1\u0987\u0995\u09b8, \u09b8\u09bf\u09a1 \u0993 \u09ac\u09cd\u09af\u09be\u099a \u25be"

    const-string v2, "Advanced Tweaks, Seed & Batch \u25be"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    const-string v0, "\u090f\u0921\u0935\u093e\u0902\u0938 \u091f\u094d\u0935\u0940\u0915\u094d\u0938, \u0938\u0940\u0921 \u0914\u0930 \u092c\u0948\u091a \u25b4"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09a1\u09ad\u09be\u09a8\u09cd\u09b8 \u099f\u09c1\u0987\u0995\u09b8, \u09b8\u09bf\u09a1 \u0993 \u09ac\u09cd\u09af\u09be\u099a \u25b4"

    const-string v2, "Advanced Tweaks, Seed & Batch \u25b4"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    const-string v0, "\u0939\u0930 \u0915\u094d\u0932\u094b\u0928 \u0915\u0947 \u0932\u093f\u090f \u092f\u0942\u0928\u093f\u0915 Android ID"

    const-string v1, "\u09aa\u09cd\u09b0\u09a4\u09bf\u099f\u09bf \u0995\u09cd\u09b2\u09cb\u09a8\u09c7\u09b0 \u099c\u09a8\u09cd\u09af \u0987\u0989\u09a8\u09bf\u0995 Android ID"

    const-string v2, "Unique Android ID per Clone"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    const-string v0, "\u0921\u0940\u092a-\u0932\u093f\u0902\u0915 \u0906\u0907\u0938\u094b\u0932\u0947\u0936\u0928 (\u0915\u094d\u0932\u094b\u0928)"

    const-string v1, "\u09a1\u09bf\u09aa-\u09b2\u09bf\u0982\u0995 \u0986\u0987\u09b8\u09cb\u09b2\u09c7\u09b6\u09a8 (\u0995\u09cd\u09b2\u09cb\u09a8)"

    const-string v2, "Deep-Link Isolation (Clones)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    const-string v0, "\u0935\u0947\u092c autoVerify \u0932\u093f\u0902\u0915 \u0939\u091f\u093e\u090f\u0901 \u0924\u093e\u0915\u093f \u0915\u094d\u0932\u094b\u0928 ShareChat URL \u0939\u093e\u0908\u091c\u0948\u0915 \u0928 \u0915\u0930\u0947\u0902"

    const-string v1, "\u0993\u09af\u09bc\u09c7\u09ac autoVerify \u09b2\u09bf\u0982\u0995 \u09b8\u09b0\u09be\u09a8 \u09af\u09be\u09a4\u09c7 \u0995\u09cd\u09b2\u09cb\u09a8 ShareChat URL \u09b9\u09be\u0987\u099c\u09cd\u09af\u09be\u0995 \u09a8\u09be \u0995\u09b0\u09c7"

    const-string v2, "Strip web autoVerify links so clones never hijack ShareChat URLs"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    const-string v0, "\u092e\u094d\u092f\u0942\u091c\u093c\u093f\u0915 \u091a\u0932\u0924\u093e \u0930\u0939\u0947"

    const-string v1, "\u09ae\u09bf\u0989\u099c\u09bf\u0995 \u099a\u09b2\u09a4\u09c7 \u09a5\u09be\u0995\u09c1\u0995"

    const-string v2, "Keep Music Playing"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    const-string v0, "\u0938\u094d\u0915\u094d\u0930\u0940\u0928\u0936\u0949\u091f \u0915\u0940 \u0905\u0928\u0941\u092e\u0924\u093f \u0926\u0947\u0902"

    const-string v1, "\u09b8\u09cd\u0995\u09cd\u09b0\u09bf\u09a8\u09b6\u099f\u09c7\u09b0 \u0985\u09a8\u09c1\u09ae\u09a4\u09bf \u09a6\u09bf\u09a8"

    const-string v2, "Allow Screenshots"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    const-string v0, "FLAG_SECURE \u092c\u094d\u0932\u0948\u0915 \u0938\u094d\u0915\u094d\u0930\u0940\u0928 \u092a\u094d\u0930\u094b\u091f\u0947\u0915\u094d\u0936\u0928 \u092c\u093e\u092f\u092a\u093e\u0938 \u0915\u0930\u0947\u0902"

    const-string v1, "FLAG_SECURE \u09ac\u09cd\u09b2\u09cd\u09af\u09be\u0995 \u09b8\u09cd\u0995\u09cd\u09b0\u09bf\u09a8 \u09aa\u09cd\u09b0\u09cb\u099f\u09c7\u0995\u09b6\u09a8 \u09ac\u09be\u0987\u09aa\u09be\u09b8 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Bypass FLAG_SECURE black screen protection"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    const-string v0, "\u0935\u093f\u091c\u094d\u091e\u093e\u092a\u0928 SDK \u092c\u0902\u0926 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09bf\u099c\u09cd\u099e\u09be\u09aa\u09a8 SDK \u09ac\u09a8\u09cd\u09a7 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Disable Ads SDK"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 536
    const-string v0, "\u0915\u094d\u0932\u094b\u0928 \u0915\u0947 \u0905\u0902\u0926\u0930 MobileAds \u0907\u0928\u093f\u0936\u093f\u092f\u0932\u093e\u0907\u091c\u093c\u0947\u0936\u0928 \u091b\u094b\u0921\u093c\u0947\u0902"

    const-string v1, "\u0995\u09cd\u09b2\u09cb\u09a8\u09c7\u09b0 \u09ad\u09bf\u09a4\u09b0\u09c7 MobileAds \u0987\u09a8\u09bf\u09b6\u09bf\u09af\u09bc\u09be\u09b2\u09be\u0987\u099c\u09c7\u09b6\u09a8 \u098f\u09a1\u09bc\u09bf\u09af\u09bc\u09c7 \u09af\u09be\u09a8"

    const-string v2, "Skip MobileAds initialization inside clone"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    const-string v0, "Play Store \u0907\u0902\u0938\u094d\u091f\u0949\u0932\u0930 \u0938\u094d\u092a\u0942\u092b \u0915\u0930\u0947\u0902"

    const-string v1, "Play Store \u0987\u09a8\u09b8\u09cd\u099f\u09b2\u09be\u09b0 \u09b8\u09cd\u09aa\u09c1\u09ab \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Spoof Play Store Installer"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 538
    const-string v0, "package-installer \u091c\u093e\u0902\u091a \u092e\u0947\u0902 com.android.vending \u0930\u093f\u092a\u094b\u0930\u094d\u091f \u0915\u0930\u0947\u0902"

    const-string v1, "package-installer \u099a\u09c7\u0995\u09c7 com.android.vending \u09b0\u09bf\u09aa\u09cb\u09b0\u09cd\u099f \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Report com.android.vending to package-installer checks"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 539
    const-string v0, "\u0910\u092a \u0938\u093f\u0917\u094d\u0928\u0947\u091a\u0930 \u0938\u094d\u092a\u0942\u092b \u0915\u0930\u0947\u0902 (Java \u091c\u093e\u0902\u091a)"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa \u09b8\u09bf\u0997\u09a8\u09c7\u099a\u09be\u09b0 \u09b8\u09cd\u09aa\u09c1\u09ab \u0995\u09b0\u09c1\u09a8 (Java \u099a\u09c7\u0995)"

    const-string v2, "Spoof App Signature (Java Checks)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 540
    const-string v0, "\u091f\u0930\u094d\u092c\u094b \u0938\u093e\u0907\u0928 (minSdk 24+ \u092a\u0930 v2 + v3)"

    const-string v1, "\u099f\u09be\u09b0\u09cd\u09ac\u09cb \u09b8\u09be\u0987\u09a8 (minSdk 24+ \u098f v2 + v3)"

    const-string v2, "Turbo Sign (v2 + v3 when minSdk 24+)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 541
    const-string v0, "\u091f\u093e\u0930\u094d\u0917\u0947\u091f OAuth Client ID (\u0935\u0948\u0915\u0932\u094d\u092a\u093f\u0915 \u0913\u0935\u0930\u0930\u093e\u0907\u0921)"

    const-string v1, "\u099f\u09be\u09b0\u09cd\u0997\u09c7\u099f OAuth Client ID (\u0990\u099a\u09cd\u099b\u09bf\u0995 \u0993\u09ad\u09be\u09b0\u09b0\u09be\u0987\u09a1)"

    const-string v2, "Target OAuth Client ID (optional override)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 542
    const-string v0, "\u0911\u091f\u094b-\u0921\u093f\u091f\u0947\u0915\u094d\u091f\u0947\u0921 Client ID"

    const-string v1, "\u0985\u099f\u09cb-\u09a1\u09bf\u099f\u09c7\u0995\u09cd\u099f\u09c7\u09a1 Client ID"

    const-string v2, "Auto-detected Client ID"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    const-string v0, "\u092c\u0948\u091a \u0915\u094d\u0932\u094b\u0928 \u0915\u0924\u093e\u0930:"

    const-string v1, "\u09ac\u09cd\u09af\u09be\u099a \u0995\u09cd\u09b2\u09cb\u09a8 \u09b8\u09be\u09b0\u09bf:"

    const-string v2, "Batch Clone Queue:"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    const-string v0, "\u0924\u0948\u092f\u093e\u0930 \u2014 \u0910\u092a \u092c\u0926\u0932\u0928\u0947 \u092a\u0930 \u092d\u0940 \u092b\u094b\u0930\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u0938\u0947\u0935\u093e \u092e\u0947\u0902 \u091a\u0932\u0924\u093e \u0939\u0948\u0964"

    const-string v1, "\u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4 \u2014 \u0985\u09cd\u09af\u09be\u09aa \u09ac\u09a6\u09b2\u09be\u09b2\u09c7\u0993 \u09ab\u09cb\u09b0\u0997\u09cd\u09b0\u09be\u0989\u09a8\u09cd\u09a1 \u09b8\u09be\u09b0\u09cd\u09ad\u09bf\u09b8\u09c7 \u099a\u09b2\u09c7\u0964"

    const-string v2, "Ready \u2014 runs in foreground service even if you switch apps."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 545
    const-string v0, "\u092a\u0948\u091a \u0915\u093f\u092f\u093e APK \u092c\u0928\u093e\u090f\u0901"

    const-string v1, "\u09aa\u09cd\u09af\u09be\u099a \u0995\u09b0\u09be APK \u09a4\u09c8\u09b0\u09bf \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Build Patched APK"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    const-string v0, "\u0938\u094b\u0930\u094d\u0938 APK \u0928\u0939\u0940\u0902 \u092e\u093f\u0932\u093e\u0964"

    const-string v1, "\u09b8\u09cb\u09b0\u09cd\u09b8 APK \u09a8\u09c7\u0987\u0964"

    const-string v2, "Source APK missing."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 547
    const-string v0, "\u0910\u092a \u092e\u0947\u0902 \u092a\u094d\u0930\u094b\u091f\u0947\u0915\u094d\u0936\u0928 \u0936\u0940\u0932\u094d\u0921 \u0939\u0948"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa\u09c7 \u09aa\u09cd\u09b0\u09cb\u099f\u09c7\u0995\u09b6\u09a8 \u09b6\u09bf\u09b2\u09cd\u09a1 \u0986\u099b\u09c7"

    const-string v2, "App Has Protection Shield"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    const-string v0, "\u091c\u093e\u0902\u091a\u0947\u0902"

    const-string v1, "\u09aa\u09b0\u09c0\u0995\u09cd\u09b7\u09be \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Inspect"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 549
    const-string v0, "\u092c\u0948\u0915\u0917\u094d\u0930\u093e\u0909\u0902\u0921 \u092e\u0947\u0902 \u092c\u093f\u0932\u094d\u0921 \u0939\u094b \u0930\u0939\u093e \u0939\u0948"

    const-string v1, "\u09ac\u09cd\u09af\u09be\u0995\u0997\u09cd\u09b0\u09be\u0989\u09a8\u09cd\u09a1\u09c7 \u09ac\u09bf\u09b2\u09cd\u09a1 \u09b9\u099a\u09cd\u099b\u09c7"

    const-string v2, "Building in background"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    const-string v0, "\u0914\u0930 \u092c\u093f\u0932\u094d\u0921 \u0915\u0930\u0947\u0902"

    const-string v1, "\u0986\u09b0\u0993 \u09ac\u09bf\u09b2\u09cd\u09a1 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Build Another"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 551
    const-string v0, "\u0930\u0926\u094d\u0926 \u0939\u094b \u0917\u092f\u093e\u0964"

    const-string v1, "\u09ac\u09be\u09a4\u09bf\u09b2 \u09b9\u09af\u09bc\u09c7\u099b\u09c7\u0964"

    const-string v2, "Cancelled."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    const-string v0, "\u092c\u093f\u0932\u094d\u0921 \u0930\u0926\u094d\u0926 \u0939\u094b \u0917\u092f\u093e\u0964"

    const-string v1, "\u09ac\u09bf\u09b2\u09cd\u09a1 \u09ac\u09be\u09a4\u09bf\u09b2 \u09b9\u09af\u09bc\u09c7\u099b\u09c7\u0964"

    const-string v2, "Build cancelled."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 553
    const-string v0, "Dismiss"

    const-string v1, "\u09b8\u09b0\u09bf\u09af\u09bc\u09c7 \u09a6\u09bf\u09a8"

    invoke-static {v0, v3, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 554
    const-string v0, "\u092c\u093f\u0932\u094d\u0921 \u0924\u0948\u092f\u093e\u0930 \u2713"

    const-string v1, "\u09ac\u09bf\u09b2\u09cd\u09a1 \u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4 \u2713"

    const-string v2, "Build Ready \u2713"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 555
    const-string v0, "\u0938\u0924\u094d\u092f\u093e\u092a\u093f\u0924 \u2713"

    const-string v1, "\u09af\u09be\u099a\u09be\u0987\u0995\u09c3\u09a4 \u2713"

    const-string v2, "Verified \u2713"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    const-string v0, "\u091a\u0947\u0924\u093e\u0935\u0928\u0940"

    const-string v1, "\u09b8\u09a4\u09b0\u09cd\u0995\u09a4\u09be"

    const-string v2, "Warning"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    const-string v0, "\u092c\u093f\u0932\u094d\u0921 \u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09bf\u09b2\u09cd\u09a1 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Install Build"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 558
    const-string v0, "\u092e\u094c\u091c\u0942\u0926\u093e \u0939\u091f\u093e\u0915\u0930 \u0907\u0902\u0938\u094d\u091f\u0949\u0932 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09bf\u09a6\u09cd\u09af\u09ae\u09be\u09a8 \u09b8\u09b0\u09bf\u09af\u09bc\u09c7 \u0987\u09a8\u09b8\u09cd\u099f\u09b2 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Uninstall Existing & Install"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 559
    const-string v0, "\u0907\u0938 \u0930\u0942\u092a \u092e\u0947\u0902 \u0938\u0939\u0947\u091c\u0947\u0902"

    const-string v1, "\u098f\u09ad\u09be\u09ac\u09c7 \u09b8\u0982\u09b0\u0995\u09cd\u09b7\u09a3"

    const-string v2, "Save As"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    const-string v0, "\u0938\u093f\u0938\u094d\u091f\u092e \u0907\u0902\u0938\u094d\u091f\u0949\u0932"

    const-string v1, "\u09b8\u09bf\u09b8\u09cd\u099f\u09c7\u09ae \u0987\u09a8\u09b8\u09cd\u099f\u09b2"

    const-string v2, "Sys Install"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 561
    const-string v0, "\u0938\u0941\u091d\u093e\u092f\u093e \u0917\u092f\u093e \u0905\u0928\u092c\u093e\u0909\u0902\u0921 Gmail:"

    const-string v1, "\u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09be\u09ac\u09bf\u09a4 \u0986\u09a8\u09ac\u09be\u0989\u09a8\u09cd\u09a1 Gmail:"

    const-string v2, "Suggested unbound Gmail:"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 562
    const-string v0, "\u0915\u0938\u094d\u091f\u092e \u092b\u093c\u094b\u091f\u094b"

    const-string v1, "\u0995\u09be\u09b8\u09cd\u099f\u09ae \u099b\u09ac\u09bf"

    const-string v2, "Custom Photo"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    const-string v0, "\u091f\u093f\u0902\u091f\u0947\u0921"

    const-string v1, "\u099f\u09bf\u09a8\u09cd\u099f\u09c7\u09a1"

    const-string v2, "Tinted"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    const-string v0, "\u092e\u0942\u0932"

    const-string v1, "\u09ae\u09c2\u09b2"

    const-string v2, "Orig"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 565
    const-string v0, "\u092a\u093f\u0932"

    const-string v1, "\u09aa\u09bf\u09b2"

    const-string v2, "Pill"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 566
    const-string v0, "\u0938\u0930\u094d\u0915\u0932"

    const-string v1, "\u09b8\u09be\u09b0\u09cd\u0995\u09c7\u09b2"

    const-string v2, "Circle"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 567
    const-string v0, "\u0930\u093f\u092c\u0928"

    const-string v1, "\u09b0\u09bf\u09ac\u09a8"

    const-string v2, "Ribbon"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    const-string v0, "\u0938\u0939\u0947\u091c\u0947\u0902"

    const-string v1, "\u09b8\u0982\u09b0\u0995\u09cd\u09b7\u09a3"

    const-string v2, "Save"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    const-string v0, "\u0928\u093e\u092e \u092c\u0926\u0932\u0947\u0902"

    const-string v1, "\u09a8\u09be\u09ae \u09aa\u09b0\u09bf\u09ac\u09b0\u09cd\u09a4\u09a8"

    const-string v2, "Rename"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 570
    const-string v0, "\u0930\u0947\u0938\u093f\u092a\u0940 \u0915\u093e \u0928\u093e\u092e \u092c\u0926\u0932\u0947\u0902"

    const-string v1, "\u09b0\u09c7\u09b8\u09bf\u09aa\u09bf \u09a8\u09be\u09ae \u09aa\u09b0\u09bf\u09ac\u09b0\u09cd\u09a4\u09a8"

    const-string v2, "Rename Recipe"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 571
    const-string v0, "\u0930\u0947\u0938\u093f\u092a\u0940 \u0939\u091f\u093e\u090f\u0901"

    const-string v1, "\u09b0\u09c7\u09b8\u09bf\u09aa\u09bf \u09ae\u09c1\u099b\u09c1\u09a8"

    const-string v2, "Delete recipe"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    const-string v0, "\u0930\u0940\u0938\u0947\u091f"

    const-string v1, "\u09b0\u09bf\u09b8\u09c7\u099f"

    const-string v2, "Reset"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 573
    const-string v0, "\u0930\u0948\u0902\u0921\u092e"

    const-string v1, "\u09b0\u200d\u09cd\u09af\u09be\u09a8\u09cd\u09a1\u09ae"

    const-string v2, "Random"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    const-string v0, "\u092a\u0948\u0915\u0947\u091c \u0928\u093e\u092e"

    const-string v1, "\u09aa\u09cd\u09af\u09be\u0995\u09c7\u099c \u09a8\u09be\u09ae"

    const-string v2, "Package Name"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 575
    const-string v0, "\u0910\u092a \u0928\u093e\u092e (\u0935\u0948\u0915\u0932\u094d\u092a\u093f\u0915)"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa\u09c7\u09b0 \u09a8\u09be\u09ae (\u0990\u099a\u09cd\u099b\u09bf\u0995)"

    const-string v2, "App Name (optional)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 576
    const-string v0, "\u092e\u0942\u0932 \u0930\u0916\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u0916\u093e\u0932\u0940 \u091b\u094b\u0921\u093c\u0947\u0902"

    const-string v1, "\u09ae\u09c2\u09b2 \u09b0\u09be\u0996\u09a4\u09c7 \u0996\u09be\u09b2\u09bf \u09b0\u09be\u0996\u09c1\u09a8"

    const-string v2, "Leave empty to keep original"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    const-string v0, "\u0935\u0939\u0940 \u092a\u0948\u0915\u0947\u091c"

    const-string v1, "\u098f\u0995\u0987 \u09aa\u09cd\u09af\u09be\u0995\u09c7\u099c"

    const-string v2, "Same Pkg"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    const-string v0, "\u0938\u094d\u091f\u093f\u0915\u0930 \u0915\u094d\u0932\u094b\u0928"

    const-string v1, "\u09b8\u09cd\u099f\u09bf\u0995\u09be\u09b0 \u0995\u09cd\u09b2\u09cb\u09a8"

    const-string v2, "Sticker Clone"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    const-string v0, "\u0938\u094d\u091f\u093f\u0915\u0930"

    const-string v1, "\u09b8\u09cd\u099f\u09bf\u0995\u09be\u09b0"

    const-string v2, "Sticker"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    const-string v0, "\u0910\u092a \u0928\u093e\u092e"

    const-string v1, "\u0985\u09cd\u09af\u09be\u09aa\u09c7\u09b0 \u09a8\u09be\u09ae"

    const-string v2, "App Name"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 581
    const-string v0, "\u0906\u0907\u0915\u0928 \u091f\u093f\u0902\u091f \u0914\u0930 \u092c\u0948\u091c \u0938\u094d\u091f\u0948\u092e\u094d\u092a"

    const-string v1, "\u0986\u0987\u0995\u09a8 \u099f\u09bf\u09a8\u09cd\u099f \u0993 \u09ac\u09cd\u09af\u09be\u099c \u09b8\u09cd\u099f\u09cd\u09af\u09be\u09ae\u09cd\u09aa"

    const-string v2, "Icon Tint & Badge Stamp"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 582
    const-string v0, "\u0932\u0949\u0928\u094d\u091a\u0930 \u0906\u0907\u0915\u0928 \u091a\u0941\u0928\u0947\u0902"

    const-string v1, "\u09b2\u099e\u09cd\u099a\u09be\u09b0 \u0986\u0987\u0995\u09a8 \u09ac\u09be\u099b\u09c1\u09a8"

    const-string v2, "Choose Launcher Icon"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 583
    const-string v0, "\u092c\u0948\u091c \u092a\u093f\u0932 \u0930\u0902\u0917 \u0914\u0930 \u0906\u0915\u093e\u0930"

    const-string v1, "\u09ac\u09cd\u09af\u09be\u099c \u09aa\u09bf\u09b2 \u09b0\u0999 \u0993 \u0986\u0995\u09be\u09b0"

    const-string v2, "Badge Pill Color & Shape"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 584
    const-string v0, "\u0935\u093f\u092b\u0932"

    const-string v1, "\u09ac\u09cd\u09af\u09b0\u09cd\u09a5"

    const-string v2, "Failed"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 587
    const-string v0, "\u0932\u093f\u0902\u0915 / JWT \u092a\u0947\u0938\u094d\u091f \u0915\u0930\u0947\u0902"

    const-string v1, "\u09b2\u09bf\u0982\u0995 / JWT \u09aa\u09c7\u09b8\u09cd\u099f \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Paste Link / JWT"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 588
    const-string v0, "\u0911\u091f\u094b-\u0905\u0938\u093e\u0907\u0928"

    const-string v1, "\u0985\u099f\u09cb-\u0985\u09cd\u09af\u09be\u09b8\u09be\u0987\u09a8"

    const-string v2, "Auto-Assign"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    const-string v0, "\u0938\u0915\u094d\u0930\u093f\u092f \u2713"

    const-string v1, "\u09b8\u0995\u09cd\u09b0\u09bf\u09af\u09bc \u2713"

    const-string v2, "Active \u2713"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 590
    const-string v0, "\u0909\u092a\u092f\u094b\u0917 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09cd\u09af\u09ac\u09b9\u09be\u09b0 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Use"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    const-string v0, "\u0915\u094d\u0932\u0947\u092e\u094d\u0938"

    const-string v1, "\u0995\u09cd\u09b2\u09c7\u0987\u09ae\u09b8"

    const-string v2, "Claims"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    const-string v0, "\u270e \u0928\u093e\u092e"

    const-string v1, "\u270e \u09a8\u09be\u09ae"

    const-string v2, "\u270e Name"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 593
    const-string v0, "JWT"

    invoke-static {v0, v0, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 594
    const-string v0, "\u091f\u094b\u0915\u0928 \u0938\u094d\u0935\u0938\u094d\u0925 \u0939\u0948\u0902"

    const-string v1, "\u099f\u09cb\u0995\u09c7\u09a8 \u09b8\u09c1\u09b8\u09cd\u09a5 \u0986\u099b\u09c7"

    invoke-static {v11, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 595
    const-string v0, "ShareChat AUD \u2713"

    invoke-static {v0, v0, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 596
    invoke-static {v4, v7, v8}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    const-string v0, "\u0938\u093f\u0938\u094d\u091f\u092e \u0921\u093f\u092b\u093c\u0949\u0932\u094d\u091f \u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 (\u091a\u0941\u0928\u0928\u0947 \u0915\u0947 \u0932\u093f\u090f \u091f\u0948\u092a \u0915\u0930\u0947\u0902)"

    const-string v1, "\u09b8\u09bf\u09b8\u09cd\u099f\u09c7\u09ae \u09a1\u09bf\u09ab\u09b2\u09cd\u099f \u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 (\u09ac\u09be\u099b\u09a4\u09c7 \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09c1\u09a8)"

    const-string v2, "System Default Browser (tap to choose)"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 598
    const-string v0, "\u091c\u092c \u092d\u0940 \u0906\u092a Gmail \u0938\u0947 \u0932\u0949\u0917\u093f\u0928 \u091f\u0948\u092a \u0915\u0930\u0947\u0902, \u0905\u092a\u0928\u0947 \u0906\u092a \u0909\u092a\u092f\u094b\u0917 \u0939\u094b\u0917\u093e"

    const-string v1, "\u09af\u0996\u09a8\u0987 \u0986\u09aa\u09a8\u09bf Gmail \u09a6\u09bf\u09af\u09bc\u09c7 \u09b2\u0997\u0987\u09a8 \u099f\u09cd\u09af\u09be\u09aa \u0995\u09b0\u09ac\u09c7\u09a8, \u09b8\u09cd\u09ac\u09af\u09bc\u0982\u0995\u09cd\u09b0\u09bf\u09af\u09bc\u09ad\u09be\u09ac\u09c7 \u09ac\u09cd\u09af\u09ac\u09b9\u09c3\u09a4 \u09b9\u09ac\u09c7"

    const-string v2, "Used automatically whenever you tap Login with Gmail"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 599
    const-string v0, "\u0938\u093f\u0938\u094d\u091f\u092e \u0921\u093f\u092b\u093c\u0949\u0932\u094d\u091f \u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 \u0909\u092a\u092f\u094b\u0917 \u0939\u094b \u0930\u0939\u093e \u0939\u0948"

    const-string v1, "\u09b8\u09bf\u09b8\u09cd\u099f\u09c7\u09ae \u09a1\u09bf\u09ab\u09b2\u09cd\u099f \u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 \u09ac\u09cd\u09af\u09ac\u09b9\u09c3\u09a4 \u09b9\u099a\u09cd\u099b\u09c7"

    const-string v2, "Using System Default browser"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 600
    const-string v0, "\u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 \u0938\u0947 \u0932\u0949\u0917\u093f\u0928 \u0915\u0930\u0947\u0902"

    const-string v1, "\u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 \u09a6\u09bf\u09af\u09bc\u09c7 \u09b2\u0997\u0987\u09a8 \u0995\u09b0\u09c1\u09a8"

    const-string v2, "Login with Browser"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    const-string v0, "\u0907\u0938\u0947 \u0921\u093f\u092b\u093c\u0949\u0932\u094d\u091f \u0932\u0949\u0917\u093f\u0928 \u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 \u0915\u0947 \u0930\u0942\u092a \u092e\u0947\u0902 \u0938\u0939\u0947\u091c\u0924\u093e \u0939\u0948 \u0914\u0930 Google \u0938\u093e\u0907\u0928-\u0907\u0928 \u0916\u094b\u0932\u0924\u093e \u0939\u0948"

    const-string v1, "\u098f\u099f\u09bf\u0995\u09c7 \u09a1\u09bf\u09ab\u09b2\u09cd\u099f \u09b2\u0997\u0987\u09a8 \u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 \u09b9\u09bf\u09b8\u09c7\u09ac\u09c7 \u09b8\u0982\u09b0\u0995\u09cd\u09b7\u09a3 \u0995\u09b0\u09c7 \u0993 Google \u09b8\u09be\u0987\u09a8-\u0987\u09a8 \u0996\u09cb\u09b2\u09c7"

    const-string v2, "Saves as your default login browser & opens Google sign-in"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    const-string v0, "\u0915\u094b\u0908 \u0935\u0947\u092c \u092c\u094d\u0930\u093e\u0909\u091c\u093c\u0930 \u0928\u0939\u0940\u0902 \u092e\u093f\u0932\u093e\u0964"

    const-string v1, "\u0995\u09cb\u09a8\u09cb \u0993\u09af\u09bc\u09c7\u09ac \u09ac\u09cd\u09b0\u09be\u0989\u099c\u09be\u09b0 \u09aa\u09be\u0993\u09af\u09bc\u09be \u09af\u09be\u09af\u09bc\u09a8\u09bf\u0964"

    const-string v2, "No web browsers found."

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 603
    const-string v0, "\u0911\u091f\u094b-\u092a\u0942\u0932"

    const-string v1, "\u0985\u099f\u09cb-\u09aa\u09c1\u09b2"

    const-string v2, "Auto-Pool"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 604
    const-string v0, "\u21c5 \u0939\u093e\u0932 \u0915\u0947"

    const-string v1, "\u21c5 \u09b8\u09be\u09ae\u09cd\u09aa\u09cd\u09b0\u09a4\u09bf\u0995"

    const-string v2, "\u21c5 Recent"

    invoke-static {v2, v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 605
    const-string v0, "AUD !"

    invoke-static {v0, v0, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    return-void
.end method

.method private static add(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 214
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->STRINGS:Ljava/util/Map;

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    return-void
.end method

.method public static getLanguage(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 53
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "language"

    const-string v1, "en"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 54
    const-string v0, "hi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "bn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_1e

    .line 57
    :cond_1d
    return-object v1

    .line 55
    :cond_1e
    :goto_1e
    return-object p0
.end method

.method private static indexOf(Ljava/lang/String;)I
    .registers 2

    .line 79
    const-string v0, "hi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 80
    const/4 p0, 0x1

    return p0

    .line 82
    :cond_a
    const-string v0, "bn"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    .line 83
    const/4 p0, 0x2

    return p0

    .line 85
    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static languageLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 69
    const-string p0, "hi"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_b

    .line 70
    const-string p0, "\u0939\u093f\u0928\u094d\u0926\u0940 (Hindi)"

    return-object p0

    .line 72
    :cond_b
    const-string p0, "bn"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    .line 73
    const-string p0, "\u09ac\u09be\u0982\u09b2\u09be (Bangla)"

    return-object p0

    .line 75
    :cond_16
    const-string p0, "English"

    return-object p0
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 49
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "mahaan_premium_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static setLanguage(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 61
    nop

    .line 62
    const-string v0, "hi"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "bn"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_15

    :cond_12
    const-string p1, "en"

    goto :goto_16

    .line 63
    :cond_15
    :goto_15
    nop

    .line 65
    :goto_16
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "language"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 66
    return-void
.end method

.method public static tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 90
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->STRINGS:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 91
    if-nez v0, :cond_b

    .line 92
    return-object p1

    .line 94
    :cond_b
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->getLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->indexOf(Ljava/lang/String;)I

    move-result p0

    aget-object p0, v0, p0

    return-object p0
.end method

.method private static translateDynamic(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 115
    const-string v0, "hi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 116
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_SAVED_ACCOUNTS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 117
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v2, ")"

    const/4 v3, 0x1

    if-eqz v1, :cond_3b

    .line 118
    if-eqz p0, :cond_1f

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0938\u0939\u0947\u091c\u0947 \u0917\u090f \u0916\u093e\u0924\u0947 ("

    goto :goto_26

    :cond_1f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09b8\u09c7\u09ad \u0995\u09b0\u09be \u0985\u09cd\u09af\u09be\u0995\u09be\u0989\u09a8\u09cd\u099f ("

    :goto_26
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :cond_3b
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_HOOKS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_71

    .line 122
    if-eqz p0, :cond_59

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0939\u0941\u0915"

    goto :goto_68

    :cond_59
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09b9\u09c1\u0995"

    :goto_68
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 124
    :cond_71
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_NEEDS_FIX:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_a3

    .line 126
    if-eqz p0, :cond_87

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0920\u0940\u0915 \u0915\u0930\u0928\u093e \u0939\u0948 ("

    goto :goto_8e

    :cond_87
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09a0\u09bf\u0995 \u0995\u09b0\u09be \u09a6\u09b0\u0995\u09be\u09b0 ("

    :goto_8e
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 128
    :cond_a3
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FIX_ALL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 129
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_d5

    .line 130
    if-eqz p0, :cond_b9

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0938\u092d\u0940 \u0920\u0940\u0915 \u0915\u0930\u0947\u0902 ("

    goto :goto_c0

    :cond_b9
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09b8\u09ac \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8 ("

    :goto_c0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 132
    :cond_d5
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_REFRESH:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 133
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_107

    .line 134
    if-eqz p0, :cond_eb

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u21bb \u0930\u0940\u092b\u093c\u094d\u0930\u0947\u0936 ("

    goto :goto_f2

    :cond_eb
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u21bb \u09b0\u09bf\u09ab\u09cd\u09b0\u09c7\u09b6 ("

    :goto_f2
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :cond_107
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FAVS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 137
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_139

    .line 138
    if-eqz p0, :cond_11d

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u2605 \u092a\u0938\u0902\u0926\u0940\u0926\u093e ("

    goto :goto_124

    :cond_11d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u2605 \u09aa\u09cd\u09b0\u09bf\u09af\u09bc ("

    :goto_124
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :cond_139
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_ALL:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_16b

    .line 142
    if-eqz p0, :cond_14f

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0938\u092d\u0940 ("

    goto :goto_156

    :cond_14f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09b8\u09ac ("

    :goto_156
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 144
    :cond_16b
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_READY_N:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 145
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_19d

    .line 146
    if-eqz p0, :cond_181

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0924\u0948\u092f\u093e\u0930 ("

    goto :goto_188

    :cond_181
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4 ("

    :goto_188
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 148
    :cond_19d
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_HEALTHY_N:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 149
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_1cf

    .line 150
    if-eqz p0, :cond_1b3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0938\u094d\u0935\u0938\u094d\u0925 ("

    goto :goto_1ba

    :cond_1b3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09b8\u09c1\u09b8\u09cd\u09a5 ("

    :goto_1ba
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :cond_1cf
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_EXPIRING_N:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 153
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_201

    .line 154
    if-eqz p0, :cond_1e5

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u0938\u092e\u093e\u092a\u094d\u0924 \u0939\u094b \u0930\u0939\u0947 ("

    goto :goto_1ec

    :cond_1e5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09ae\u09c7\u09af\u09bc\u09be\u09a6 \u09b6\u09c7\u09b7 \u09b9\u099a\u09cd\u099b\u09c7 ("

    :goto_1ec
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 156
    :cond_201
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FIX_N:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_233

    .line 158
    if-eqz p0, :cond_217

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u21bb \u0920\u0940\u0915 \u0915\u0930\u0947\u0902 ("

    goto :goto_21e

    :cond_217
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u21bb \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8 ("

    :goto_21e
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 160
    :cond_233
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FLEET:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v2, " \u0924\u0948\u092f\u093e\u0930  \u00b7  "

    const-string v4, " \u09aa\u09cd\u09b0\u09b8\u09cd\u09a4\u09c1\u09a4  \u00b7  "

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eqz v1, :cond_2ab

    .line 162
    if-eqz p0, :cond_279

    .line 163
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0920\u0940\u0915 \u0915\u0930\u0947\u0902  \u00b7  "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930/\u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2aa

    .line 164
    :cond_279
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8  \u00b7  "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 162
    :goto_2aa
    return-object p0

    .line 166
    :cond_2ab
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_FLEET_OK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_301

    .line 168
    if-eqz p0, :cond_2dd

    .line 169
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0920\u0940\u0915 \u0915\u0930\u0947\u0902  \u00b7  \u091f\u094b\u0915\u0928 \u0938\u094d\u0935\u0938\u094d\u0925"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_300

    .line 170
    :cond_2dd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09a0\u09bf\u0995 \u0995\u09b0\u09c1\u09a8  \u00b7  \u099f\u09cb\u0995\u09c7\u09a8 \u09b8\u09c1\u09b8\u09cd\u09a5"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 168
    :goto_300
    return-object p0

    .line 172
    :cond_301
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_GMAIL_SUMMARY:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 173
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_377

    .line 174
    if-eqz p0, :cond_343

    .line 175
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u092e\u093e\u0928\u094d\u092f \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0915\u094d\u0932\u094b\u0928 \u092c\u093e\u0907\u0902\u0921\u093f\u0902\u0917"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_376

    .line 176
    :cond_343
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09ac\u09c8\u09a7 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0995\u09cd\u09b2\u09cb\u09a8 \u09ac\u09be\u0987\u09a8\u09cd\u09a1\u09bf\u0982"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 174
    :goto_376
    return-object p0

    .line 178
    :cond_377
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_HEADER_SUB:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 179
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_3f5

    .line 180
    const-string p1, " \u00b7 "

    const-string v1, "v"

    if-eqz p0, :cond_3bf

    .line 181
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0910\u092a\u094d\u0938 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u091c\u0940\u092e\u0947\u0932"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3f4

    .line 182
    :cond_3bf
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0985\u09cd\u09af\u09be\u09aa\u09b8 \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u099c\u09bf\u09ae\u09c7\u0987\u09b2"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 180
    :goto_3f4
    return-object p0

    .line 184
    :cond_3f5
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_TIME_LEFT_M:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 185
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v2, "\u0938\u0947 \u092c\u091a\u093e \u00b7 \u0938\u092e\u093e\u092a\u094d\u0924 "

    const-string v4, "\u09b8\u09c7 \u09ac\u09be\u0995\u09bf \u00b7 \u09b6\u09c7\u09b7 "

    if-eqz v1, :cond_45f

    .line 186
    if-eqz p0, :cond_433

    .line 187
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u092e\u093f "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_45e

    .line 188
    :cond_433
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u09ae\u09bf "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 186
    :goto_45e
    return-object p0

    .line 190
    :cond_45f
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_TIME_LEFT_S:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 191
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_4a9

    .line 192
    if-eqz p0, :cond_48b

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_4a8

    .line 194
    :cond_48b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 192
    :goto_4a8
    return-object p0

    .line 196
    :cond_4a9
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_USED_AGO:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 197
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const-string v2, " \u092a\u0939\u0932\u0947 \u0909\u092a\u092f\u094b\u0917"

    const-string v4, " \u0986\u0997\u09c7 \u09ac\u09cd\u09af\u09ac\u09b9\u09c3\u09a4"

    if-eqz v1, :cond_4e3

    .line 198
    if-eqz p0, :cond_4cd

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_4de

    :cond_4cd
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_4de
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 200
    :cond_4e3
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_DONE_AGO:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_523

    .line 202
    const-string p1, "\u2713 "

    if-eqz p0, :cond_507

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u092e\u093f\u0928\u091f \u092a\u0939\u0932\u0947"

    goto :goto_51a

    :cond_507
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u09ae\u09bf\u09a8\u09bf\u099f \u0986\u0997\u09c7"

    :goto_51a
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 204
    :cond_523
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->P_EXPIRED_LINE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 205
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_585

    .line 206
    if-eqz p0, :cond_55b

    .line 207
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u090f\u0915\u094d\u0938\u092a\u093e\u092f\u0930\u094d\u0921 ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u092a\u0939\u0932\u0947 \u0938\u092e\u093e\u092a\u094d\u0924) \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_584

    .line 208
    :cond_55b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "\u09ae\u09c7\u09af\u09bc\u09be\u09a6\u09cb\u09a4\u09cd\u09a4\u09c0\u09b0\u09cd\u09a3 ("

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " \u0986\u0997\u09c7 \u09b6\u09c7\u09b7) \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 206
    :goto_584
    return-object p0

    .line 210
    :cond_585
    return-object p1
.end method

.method public static translateUi(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 99
    if-eqz p1, :cond_31

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_31

    .line 102
    :cond_9
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->getLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 103
    const-string v0, "en"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 104
    return-object p1

    .line 106
    :cond_16
    const-string v0, "hi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->UI_HI:Ljava/util/Map;

    goto :goto_23

    :cond_21
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->UI_BN:Ljava/util/Map;

    .line 107
    :goto_23
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 108
    if-eqz v0, :cond_2c

    .line 109
    return-object v0

    .line 111
    :cond_2c
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->translateDynamic(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 100
    :cond_31
    :goto_31
    if-nez p1, :cond_35

    const-string p1, ""

    :cond_35
    return-object p1
.end method

.method private static ui(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 218
    sget-object v0, Lcom/mahaan/tokensupport/premium/LanguageManager;->UI_HI:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 219
    sget-object p1, Lcom/mahaan/tokensupport/premium/LanguageManager;->UI_BN:Ljava/util/Map;

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    return-void
.end method
