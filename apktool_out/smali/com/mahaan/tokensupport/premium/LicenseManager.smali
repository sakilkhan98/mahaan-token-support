.class public final Lcom/mahaan/tokensupport/premium/LicenseManager;
.super Ljava/lang/Object;
.source "LicenseManager.java"


# static fields
.field public static final KEY_ACTIVATED_KEY:Ljava/lang/String; = "premium_key_masked"

.field public static final KEY_UNLOCKED:Ljava/lang/String; = "premium_unlocked"

.field public static final KEY_UNLOCKED_AT:Ljava/lang/String; = "premium_unlocked_at"

.field private static final REALM:Ljava/lang/String; = "MahaanPremiumKeyRealm"

.field private static final VALID_HASHES:[Ljava/lang/String;

.field private static volatile activeCache:Z

.field private static volatile appContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 18
    const-string v0, "be9a3b97678738a031dbc270d84eec5eb40ed2ef985d0340e784595c9094c7d6"

    const-string v1, "182977e4cfe176eb08329e3f9c4e38f2a5986b1758192e8557abb3da9cc8f267"

    const-string v2, "0bed559081be10b423b2b7808b6e623b9001f072faf63c5faf77e6a9c2bd1700"

    const-string v3, "b1a4d583c1b22918489a8751d2d28d2605b3d78617d64fb8fe31e8b01f54c28a"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/premium/LicenseManager;->VALID_HASHES:[Ljava/lang/String;

    .line 30
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    return-void
.end method

.method public static compact(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 110
    const-string v0, ""

    if-nez p0, :cond_5

    .line 111
    return-object v0

    .line 113
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "-"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, " "

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "_"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMaskedKey(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 87
    const-string v0, ""

    if-nez p0, :cond_5

    .line 88
    return-object v0

    .line 91
    :cond_5
    :try_start_5
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "premium_key_masked"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    return-object p0

    .line 92
    :catchall_10
    move-exception p0

    .line 93
    return-object v0
.end method

.method public static getUnlockedAt(Landroid/content/Context;)J
    .registers 4

    .line 98
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    .line 99
    return-wide v0

    .line 102
    :cond_5
    :try_start_5
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "premium_unlocked_at"

    invoke-interface {p0, v2, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_f
    .catchall {:try_start_5 .. :try_end_f} :catchall_10

    return-wide v0

    .line 103
    :catchall_10
    move-exception p0

    .line 104
    return-wide v0
.end method

.method public static isPremiumActive()Z
    .registers 1

    .line 73
    sget-object v0, Lcom/mahaan/tokensupport/premium/LicenseManager;->appContext:Landroid/content/Context;

    .line 74
    if-nez v0, :cond_7

    .line 75
    sget-boolean v0, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z

    return v0

    .line 78
    :cond_7
    :try_start_7
    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->readUnlocked(Landroid/content/Context;)Z

    move-result v0

    .line 79
    sput-boolean v0, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_e

    .line 80
    return v0

    .line 81
    :catchall_e
    move-exception v0

    .line 82
    sget-boolean v0, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z

    return v0
.end method

.method public static isUnlocked(Landroid/content/Context;)Z
    .registers 1

    .line 54
    if-nez p0, :cond_7

    .line 55
    invoke-static {}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isPremiumActive()Z

    move-result p0

    return p0

    .line 58
    :cond_7
    :try_start_7
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->readUnlocked(Landroid/content/Context;)Z

    move-result p0

    .line 59
    sput-boolean p0, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_e

    .line 60
    return p0

    .line 61
    :catchall_e
    move-exception p0

    .line 62
    const/4 p0, 0x0

    sput-boolean p0, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z

    .line 63
    return p0
.end method

.method public static isValidKey(Ljava/lang/String;)Z
    .registers 6

    .line 123
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->compact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 124
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_e

    .line 125
    return v2

    .line 128
    :cond_e
    :try_start_e
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 129
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "|"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "MahaanPremiumKeyRealm"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "UTF-8"

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 131
    move v1, v2

    :goto_40
    array-length v3, p0

    if-ge v1, v3, :cond_5a

    .line 132
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    .line 133
    const/16 v4, 0x10

    if-ge v3, v4, :cond_50

    .line 134
    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 136
    :cond_50
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    .line 138
    :cond_5a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 139
    move v0, v2

    :goto_5f
    sget-object v1, Lcom/mahaan/tokensupport/premium/LicenseManager;->VALID_HASHES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_73

    .line 140
    sget-object v1, Lcom/mahaan/tokensupport/premium/LicenseManager;->VALID_HASHES:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_6c
    .catchall {:try_start_e .. :try_end_6c} :catchall_74

    if-eqz v1, :cond_70

    .line 141
    const/4 p0, 0x1

    return p0

    .line 139
    :cond_70
    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    .line 145
    :cond_73
    goto :goto_75

    .line 144
    :catchall_74
    move-exception p0

    .line 146
    :goto_75
    return v2
.end method

.method public static lock(Landroid/content/Context;)V
    .registers 5

    .line 165
    if-nez p0, :cond_3

    .line 166
    return-void

    .line 168
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 169
    const-string v0, "premium_unlocked"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 170
    const-string v0, "premium_key_masked"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 171
    const-string v0, "premium_unlocked_at"

    const-wide/16 v2, 0x0

    invoke-interface {p0, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 172
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 173
    sput-boolean v1, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z

    .line 174
    return-void
.end method

.method public static mask(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 117
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->compact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 118
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-gt v0, v1, :cond_e

    const-string p0, "\u2022\u2022\u2022\u2022"

    goto :goto_17

    :cond_e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 119
    :goto_17
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MAHAAN-\u2022\u2022\u2022\u2022-\u2022\u2022\u2022\u2022-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 1

    .line 36
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->rememberContext(Landroid/content/Context;)V

    .line 37
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static readUnlocked(Landroid/content/Context;)Z
    .registers 4

    .line 48
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 49
    const-string v0, "premium_unlocked"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 50
    const-string v0, "premium_key_masked"

    const-string v2, ""

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1d

    const/4 v1, 0x1

    goto :goto_1e

    :cond_1d
    nop

    .line 49
    :goto_1e
    return v1
.end method

.method public static rememberContext(Landroid/content/Context;)V
    .registers 2

    .line 41
    if-eqz p0, :cond_b

    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 43
    if-eqz v0, :cond_9

    move-object p0, v0

    :cond_9
    sput-object p0, Lcom/mahaan/tokensupport/premium/LicenseManager;->appContext:Landroid/content/Context;

    .line 45
    :cond_b
    return-void
.end method

.method public static unlock(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    .line 151
    if-eqz p0, :cond_32

    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isValidKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_32

    .line 154
    :cond_9
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/LicenseManager;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 155
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 156
    const-string v0, "premium_unlocked"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 157
    const-string v0, "premium_key_masked"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string p1, "premium_unlocked_at"

    invoke-interface {p0, p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 159
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 160
    sput-boolean v1, Lcom/mahaan/tokensupport/premium/LicenseManager;->activeCache:Z

    .line 161
    return v1

    .line 152
    :cond_32
    :goto_32
    const/4 p0, 0x0

    return p0
.end method
