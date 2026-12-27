.class public final Lcom/mahaan/tokensupport/premium/LicenseManager;
.super Ljava/lang/Object;
.source "LicenseManager.java"


# static fields
.field public static final KEY_ACTIVATED_KEY:Ljava/lang/String; = "premium_key_masked"

.field public static final KEY_UNLOCKED:Ljava/lang/String; = "premium_unlocked"

.field public static final KEY_UNLOCKED_AT:Ljava/lang/String; = "premium_unlocked_at"

.field private static final REALM:Ljava/lang/String; = "MahaanPremiumKeyRealm"

.field private static final VALID_HASHES:[Ljava/lang/String;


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

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static compact(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 71
    const-string v0, ""

    if-nez p0, :cond_5

    .line 72
    return-object v0

    .line 74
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

    .line 48
    const-string v0, ""

    if-nez p0, :cond_5

    .line 49
    return-object v0

    .line 52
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

    .line 53
    :catchall_10
    move-exception p0

    .line 54
    return-object v0
.end method

.method public static getUnlockedAt(Landroid/content/Context;)J
    .registers 4

    .line 59
    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    .line 60
    return-wide v0

    .line 63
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

    .line 64
    :catchall_10
    move-exception p0

    .line 65
    return-wide v0
.end method

.method public static isUnlocked(Landroid/content/Context;)Z
    .registers 4

    .line 37
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 38
    return v0

    .line 41
    :cond_4
    :try_start_4
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "premium_unlocked"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->getMaskedKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0
    :try_end_18
    .catchall {:try_start_4 .. :try_end_18} :catchall_1c

    if-nez p0, :cond_1b

    const/4 v0, 0x1

    :cond_1b
    return v0

    .line 42
    :catchall_1c
    move-exception p0

    .line 43
    return v0
.end method

.method public static isValidKey(Ljava/lang/String;)Z
    .registers 6

    .line 84
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->compact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 85
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_e

    .line 86
    return v2

    .line 89
    :cond_e
    :try_start_e
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 90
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

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 92
    move v1, v2

    :goto_40
    array-length v3, p0

    if-ge v1, v3, :cond_5a

    .line 93
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    .line 94
    const/16 v4, 0x10

    if-ge v3, v4, :cond_50

    .line 95
    const/16 v4, 0x30

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 97
    :cond_50
    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    .line 99
    :cond_5a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 100
    move v0, v2

    :goto_5f
    sget-object v1, Lcom/mahaan/tokensupport/premium/LicenseManager;->VALID_HASHES:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_73

    .line 101
    sget-object v1, Lcom/mahaan/tokensupport/premium/LicenseManager;->VALID_HASHES:[Ljava/lang/String;

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_6c
    .catchall {:try_start_e .. :try_end_6c} :catchall_74

    if-eqz v1, :cond_70

    .line 102
    const/4 p0, 0x1

    return p0

    .line 100
    :cond_70
    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    .line 106
    :cond_73
    goto :goto_75

    .line 105
    :catchall_74
    move-exception p0

    .line 107
    :goto_75
    return v2
.end method

.method public static lock(Landroid/content/Context;)V
    .registers 4

    .line 125
    if-nez p0, :cond_3

    .line 126
    return-void

    .line 128
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 129
    const-string v0, "premium_unlocked"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 130
    const-string v0, "premium_key_masked"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 131
    const-string v0, "premium_unlocked_at"

    const-wide/16 v1, 0x0

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 132
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 133
    return-void
.end method

.method public static mask(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 78
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->compact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 79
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

    .line 80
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

    .line 33
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static unlock(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    .line 112
    if-eqz p0, :cond_30

    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isValidKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_30

    .line 115
    :cond_9
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/LicenseManager;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 116
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 117
    const-string v0, "premium_unlocked"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 118
    const-string v0, "premium_key_masked"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string p1, "premium_unlocked_at"

    invoke-interface {p0, p1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 120
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 121
    return v1

    .line 113
    :cond_30
    :goto_30
    const/4 p0, 0x0

    return p0
.end method
