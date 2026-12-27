.class public final Lcom/mahaan/tokensupport/AppScanner;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/AppScanner$Candidate;,
        Lcom/mahaan/tokensupport/AppScanner$AppEntry;,
        Lcom/mahaan/tokensupport/AppScanner$ScanResult;,
        Lcom/mahaan/tokensupport/AppScanner$SupportMode;,
        Lcom/mahaan/tokensupport/AppScanner$BrowserOption;
    }
.end annotation


# static fields
.field private static final CACHE_PREFIX:Ljava/lang/String; = "apk_v12_"

.field private static final FLAG_LEGACY_EXTRA:I = 0x10

.field private static final FLAG_LEGACY_FILE:I = 0x8

.field private static final FLAG_MAHAAN_HELPER:I = 0x4

.field private static final FLAG_MAHAAN_HOOK:I = 0x20

.field private static final FLAG_MAHAAN_HOOK_V10:I = 0x100

.field private static final FLAG_MAHAAN_HOOK_V11:I = 0x400

.field private static final FLAG_MAHAAN_HOOK_V12:I = 0x800

.field private static final FLAG_MAHAAN_HOOK_V8:I = 0x40

.field private static final FLAG_MAHAAN_HOOK_V9:I = 0x80

.field private static final FLAG_MS_HOOK:I = 0x2

.field private static final FLAG_PROVIDER:I = 0x1

.field private static final FLAG_VMP_SHIELD:I = 0x200

.field private static final MAX_PAT_LEN:I

.field private static final PATTERNS:[[B


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 100
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 101
    const-string v1, "com.mahaan.tokensupport.provider"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    const-string v1, "Lcom/msmods/hook/MsTokenHook;"

    .line 102
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    const-string v1, "MahaanTokenHelper"

    .line 103
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v4

    const-string v1, "web_google_token.txt"

    .line 104
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    const-string v1, "WEB_ID_TOKEN"

    .line 105
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    const-string v1, "Lcom/mahaan/hook/MahaanHook;"

    .line 106
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    const-string v1, "MAHAAN_HOOK_V8"

    .line 107
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    const-string v1, "MAHAAN_HOOK_V9"

    .line 108
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    const-string v1, "MAHAAN_HOOK_V10"

    .line 109
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    const-string v1, "MAHAAN_HOOK_V11"

    .line 110
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v11

    const-string v1, "MAHAAN_HOOK_V12"

    .line 111
    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    filled-new-array/range {v2 .. v12}, [[B

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/AppScanner;->PATTERNS:[[B

    .line 117
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v4, v0, v2

    .line 118
    array-length v5, v4

    if-le v5, v3, :cond_0

    array-length v3, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 120
    :cond_1
    sput v3, Lcom/mahaan/tokensupport/AppScanner;->MAX_PAT_LEN:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/AppScanner$Candidate;Landroid/content/SharedPreferences;)Lcom/mahaan/tokensupport/AppScanner$AppEntry;
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppScanner;->inspectCandidate(Lcom/mahaan/tokensupport/AppScanner$Candidate;Landroid/content/SharedPreferences;)Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$200(Ljava/lang/String;)I
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/mahaan/tokensupport/AppScanner;->dexOrder(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static classify(IZ)Lcom/mahaan/tokensupport/AppScanner$SupportMode;
    .locals 1

    and-int/lit8 v0, p0, 0x27

    if-eqz v0, :cond_0

    .line 572
    sget-object p0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-object p0

    :cond_0
    and-int/lit8 p0, p0, 0x18

    if-eqz p0, :cond_1

    .line 575
    sget-object p0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->LEGACY_FILE:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-object p0

    :cond_1
    if-eqz p1, :cond_2

    .line 578
    sget-object p0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->UNPATCHED_SHARECHAT:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-object p0

    .line 580
    :cond_2
    sget-object p0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-object p0
.end method

.method private static collectInstalledPackages(Landroid/content/pm/PackageManager;Ljava/lang/String;Lcom/mahaan/tokensupport/AppScanner$ScanResult;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageManager;",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/AppScanner$ScanResult;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/content/pm/PackageInfo;",
            ">;"
        }
    .end annotation

    .line 229
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    .line 231
    :try_start_0
    invoke-virtual {p0, v1}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 233
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/PackageInfo;

    if-eqz v3, :cond_0

    .line 234
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 235
    iget-object v4, v3, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 240
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getInstalledPackages fallback ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p2, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->error:Ljava/lang/String;

    .line 245
    :cond_1
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 246
    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x20000

    .line 247
    invoke-virtual {p0, v2, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 249
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :catchall_1
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 250
    iget-object v3, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v3, :cond_3

    goto :goto_1

    .line 253
    :cond_3
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 254
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v4, :cond_2

    .line 256
    :try_start_2
    invoke-virtual {p0, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 258
    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_2
    move-exception p0

    .line 266
    iget-object p1, p2, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->error:Ljava/lang/String;

    if-nez p1, :cond_4

    .line 267
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    iput-object p0, p2, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->error:Ljava/lang/String;

    :cond_4
    return-object v0
.end method

.method public static compareNatural(Ljava/lang/String;Ljava/lang/String;)I
    .locals 13

    .line 487
    const-string v0, ""

    if-nez p0, :cond_0

    move-object p0, v0

    :cond_0
    if-nez p1, :cond_1

    move-object p1, v0

    .line 491
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 492
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v3, v0, :cond_c

    if-ge v4, v1, :cond_c

    .line 494
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 495
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 496
    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-eqz v7, :cond_a

    move v5, v3

    :goto_1
    if-ge v5, v0, :cond_2

    .line 498
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move v6, v4

    :goto_2
    if-ge v6, v1, :cond_3

    .line 500
    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isDigit(C)Z

    move-result v7

    if-eqz v7, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    move v7, v3

    :goto_3
    const/16 v8, 0x30

    if-ge v7, v5, :cond_4

    .line 503
    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_4

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_4
    move v9, v4

    :goto_4
    if-ge v9, v6, :cond_5

    .line 505
    invoke-virtual {p1, v9}, Ljava/lang/String;->charAt(I)C

    move-result v10

    if-ne v10, v8, :cond_5

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_5
    sub-int v8, v5, v7

    sub-int v10, v6, v9

    if-eq v8, v10, :cond_6

    .line 509
    invoke-static {v8, v10}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_6
    move v10, v2

    :goto_5
    if-ge v10, v8, :cond_8

    add-int v11, v7, v10

    .line 512
    invoke-virtual {p0, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    add-int v12, v9, v10

    .line 513
    invoke-virtual {p1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v12

    if-eq v11, v12, :cond_7

    .line 515
    invoke-static {v11, v12}, Ljava/lang/Character;->compare(CC)I

    move-result p0

    return p0

    :cond_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_8
    sub-int v3, v5, v3

    sub-int v4, v6, v4

    sub-int/2addr v3, v4

    if-eqz v3, :cond_9

    return v3

    :cond_9
    move v3, v5

    move v4, v6

    goto/16 :goto_0

    .line 525
    :cond_a
    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    .line 526
    invoke-static {v6}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v6

    if-eq v5, v6, :cond_b

    .line 528
    invoke-static {v5, v6}, Ljava/lang/Character;->compare(CC)I

    move-result p0

    return p0

    :cond_b
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_c
    sub-int/2addr v0, v3

    sub-int/2addr v1, v4

    .line 534
    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private static dexOrder(Ljava/lang/String;)I
    .locals 2

    .line 735
    const-string v0, "classes.dex"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p0, 0x7fffffff

    return p0

    .line 738
    :cond_0
    const-string v0, "classes"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".dex"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 740
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static findInstalledBrowsers(Landroid/content/Context;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$BrowserOption;",
            ">;"
        }
    .end annotation

    .line 394
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 395
    new-instance v1, Landroid/content/Intent;

    const-string v2, "https://accounts.google.com"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 396
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/high16 v3, 0x20000

    .line 398
    :try_start_0
    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    .line 399
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 400
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 402
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_0
    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 404
    :try_start_1
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v5, :cond_1

    goto :goto_0

    .line 407
    :cond_1
    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz v5, :cond_0

    .line 408
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    invoke-interface {v3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    .line 411
    :cond_2
    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 412
    new-instance v6, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;

    invoke-direct {v6}, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;-><init>()V

    .line 413
    iput-object v5, v6, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->packageName:Ljava/lang/String;

    .line 414
    invoke-virtual {v4, v0}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 415
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_3
    iput-object v5, v6, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->label:Ljava/lang/String;

    .line 416
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_1
    :cond_4
    return-object v2
.end method

.method private static hasPreviousPositiveCache(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    .locals 3

    .line 538
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "apk_v12_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 539
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 540
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "apk_v5_"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/16 p0, 0x3a

    .line 542
    invoke-virtual {v0, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    const/4 p1, 0x0

    if-lez p0, :cond_1

    const/4 v1, 0x1

    add-int/2addr p0, v1

    .line 545
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-lez p0, :cond_1

    return v1

    :catch_0
    :cond_1
    return p1
.end method

.method private static hasShareChatActivities(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 554
    :try_start_0
    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 555
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    if-eqz p0, :cond_2

    .line 556
    array-length p1, p0

    move v2, v0

    :goto_0
    if-ge v2, p1, :cond_2

    aget-object v3, p0, v2

    if-eqz v3, :cond_1

    .line 557
    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 558
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 559
    const-string v4, "sharechat"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "in.mohalla."

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    :cond_0
    return v1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_0
    :cond_2
    return v0
.end method

.method private static hasShareChatActivitiesFast(Ljava/lang/String;Landroid/content/SharedPreferences;)Z
    .locals 0

    .line 642
    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/AppScanner;->hasPreviousPositiveCache(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static indexOf([BI[B)Z
    .locals 7

    .line 776
    array-length v0, p2

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return v0

    .line 780
    :cond_0
    aget-byte v1, p2, v0

    move v2, v0

    :goto_0
    if-gt v2, p1, :cond_4

    .line 782
    aget-byte v3, p0, v2

    if-eq v3, v1, :cond_1

    goto :goto_2

    :cond_1
    const/4 v3, 0x1

    move v4, v3

    .line 786
    :goto_1
    array-length v5, p2

    if-ge v4, v5, :cond_3

    add-int v5, v2, v4

    .line 787
    aget-byte v5, p0, v5

    aget-byte v6, p2, v4

    if-eq v5, v6, :cond_2

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    return v3

    :cond_4
    return v0
.end method

.method private static inspectCandidate(Lcom/mahaan/tokensupport/AppScanner$Candidate;Landroid/content/SharedPreferences;)Lcom/mahaan/tokensupport/AppScanner$AppEntry;
    .locals 11

    .line 304
    const-string v0, ""

    const-string v1, ":"

    const-string v2, "apk_v12_"

    const/4 v3, 0x0

    :try_start_0
    iget-object v4, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pi:Landroid/content/pm/PackageInfo;

    invoke-static {v4}, Lcom/mahaan/tokensupport/AppScanner;->versionCodeCompat(Landroid/content/pm/PackageInfo;)J

    move-result-wide v4

    .line 305
    iget-object v6, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pi:Landroid/content/pm/PackageInfo;

    iget-wide v6, v6, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    .line 306
    iget-object v8, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v8, v8, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-eqz v8, :cond_0

    new-instance v8, Ljava/io/File;

    iget-object v9, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object v9, v9, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v8

    goto :goto_0

    :cond_0
    const-wide/16 v8, 0x0

    .line 307
    :goto_0
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pkg:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 308
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 309
    invoke-static {p1, v2, v0}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 312
    invoke-virtual {v6, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v7, :cond_1

    .line 314
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    :cond_1
    const/4 v6, -0x1

    :goto_1
    if-gez v6, :cond_2

    .line 319
    :try_start_2
    iget-object v6, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->ai:Landroid/content/pm/ApplicationInfo;

    invoke-static {v6}, Lcom/mahaan/tokensupport/AppScanner;->scanApplicationPaths(Landroid/content/pm/ApplicationInfo;)I

    move-result v6

    .line 320
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 323
    :cond_2
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->looksRelevant:Z

    invoke-static {v6, p1}, Lcom/mahaan/tokensupport/AppScanner;->classify(IZ)Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move-result-object p1

    .line 324
    sget-object v1, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne p1, v1, :cond_3

    return-object v3

    .line 328
    :cond_3
    new-instance v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/AppScanner$AppEntry;-><init>()V

    .line 329
    iget-object v2, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pkg:Ljava/lang/String;

    iput-object v2, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    .line 330
    iget-object v2, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->label:Ljava/lang/String;

    iput-object v2, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    .line 331
    iget-object v2, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pi:Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_4

    move-object v0, v2

    :cond_4
    iput-object v0, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    .line 332
    iput-wide v4, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    .line 333
    iput-object p1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 334
    invoke-static {v1, v6}, Lcom/mahaan/tokensupport/AppScanner;->populateEntryFlags(Lcom/mahaan/tokensupport/AppScanner$AppEntry;I)V

    .line 335
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$Candidate;->ai:Landroid/content/pm/ApplicationInfo;

    iget-object p1, p0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz p1, :cond_5

    array-length v0, p1

    if-lez v0, :cond_5

    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    .line 336
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iput-object p0, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    .line 337
    iput-object p1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object v1

    :catchall_0
    return-object v3
.end method

.method public static isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    .line 475
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 479
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_1
    :goto_0
    return v0
.end method

.method public static listAllUserAppsForPatching(Landroid/content/Context;)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation

    .line 584
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 585
    const-string v1, "support"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 586
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 587
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 588
    new-instance v4, Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    invoke-direct {v4}, Lcom/mahaan/tokensupport/AppScanner$ScanResult;-><init>()V

    invoke-static {v0, p0, v4}, Lcom/mahaan/tokensupport/AppScanner;->collectInstalledPackages(Landroid/content/pm/PackageManager;Ljava/lang/String;Lcom/mahaan/tokensupport/AppScanner$ScanResult;)Ljava/util/Map;

    move-result-object v4

    .line 589
    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :catchall_0
    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PackageInfo;

    .line 591
    :try_start_0
    iget-object v6, v5, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v6, :cond_1

    goto :goto_0

    .line 593
    :cond_1
    iget-object v7, v5, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v7, :cond_0

    .line 594
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_0

    .line 595
    :cond_2
    iget v8, v6, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v9, v8, 0x1

    if-eqz v9, :cond_3

    and-int/lit16 v8, v8, 0x80

    if-nez v8, :cond_3

    goto :goto_0

    .line 598
    :cond_3
    invoke-virtual {v6, v0}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 599
    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_4
    move-object v8, v7

    .line 600
    :goto_1
    new-instance v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {v9}, Lcom/mahaan/tokensupport/AppScanner$AppEntry;-><init>()V

    .line 601
    iput-object v7, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    .line 602
    iput-object v8, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    .line 603
    iget-object v10, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v11, ""

    if-eqz v10, :cond_5

    goto :goto_2

    :cond_5
    move-object v10, v11

    :goto_2
    :try_start_1
    iput-object v10, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    .line 604
    invoke-static {v5}, Lcom/mahaan/tokensupport/AppScanner;->versionCodeCompat(Landroid/content/pm/PackageInfo;)J

    move-result-wide v12

    iput-wide v12, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    .line 605
    iget-object v5, v6, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iput-object v5, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    .line 606
    iget-object v5, v6, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    iput-object v5, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    const/4 v6, 0x1

    if-eqz v5, :cond_6

    .line 607
    array-length v5, v5

    if-lez v5, :cond_6

    move v5, v6

    goto :goto_3

    :cond_6
    move v5, v2

    :goto_3
    iput-boolean v5, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    .line 609
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "apk_v12_"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v11}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 610
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 611
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "apk_v6_"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v11}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_7
    const/16 v10, 0x3a

    .line 614
    invoke-virtual {v5, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ltz v10, :cond_8

    add-int/lit8 v10, v10, 0x1

    .line 617
    :try_start_2
    invoke-virtual {v5, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catch_0
    :cond_8
    move v5, v2

    .line 621
    :goto_4
    :try_start_3
    invoke-static {v9, v5}, Lcom/mahaan/tokensupport/AppScanner;->populateEntryFlags(Lcom/mahaan/tokensupport/AppScanner$AppEntry;I)V

    .line 622
    invoke-static {v7, v8, v11}, Lcom/mahaan/tokensupport/AppScanner;->looksShareChatOrMod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_a

    invoke-static {v7, v1}, Lcom/mahaan/tokensupport/AppScanner;->hasShareChatActivitiesFast(Ljava/lang/String;Landroid/content/SharedPreferences;)Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_5

    :cond_9
    move v6, v2

    .line 623
    :cond_a
    :goto_5
    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/AppScanner;->classify(IZ)Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move-result-object v5

    iput-object v5, v9, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 624
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_0

    .line 628
    :cond_b
    new-instance p0, Lcom/mahaan/tokensupport/AppScanner$3;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/AppScanner$3;-><init>()V

    invoke-static {v3, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v3
.end method

.method public static loadCachedList(Landroid/content/Context;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation

    .line 345
    const-string v0, "support"

    const/4 v1, 0x0

    move-object/from16 v2, p0

    invoke-virtual {v2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 346
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 347
    const-string v3, "supported_list"

    const-string v4, ""

    invoke-static {v0, v3, v4}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 348
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 349
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto/16 :goto_8

    .line 352
    :cond_0
    const-string v6, ","

    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    move v7, v1

    :goto_0
    if-ge v7, v6, :cond_8

    aget-object v8, v3, v7

    .line 353
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    :catchall_0
    :goto_1
    move-object/from16 p0, v2

    goto/16 :goto_7

    .line 357
    :cond_1
    :try_start_0
    invoke-virtual {v2, v8, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v9

    .line 358
    iget-object v10, v9, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v10, :cond_2

    goto :goto_1

    .line 362
    :cond_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "apk_v12_"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v11, v4}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x3a

    .line 364
    invoke-virtual {v11, v12}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v12
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ltz v12, :cond_3

    add-int/lit8 v12, v12, 0x1

    .line 367
    :try_start_1
    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    :cond_3
    move v11, v1

    .line 371
    :goto_2
    :try_start_2
    invoke-virtual {v10, v2}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v12

    if-eqz v12, :cond_4

    .line 372
    invoke-interface {v12}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_3

    :cond_4
    move-object v12, v8

    .line 373
    :goto_3
    invoke-static {v2, v8}, Lcom/mahaan/tokensupport/AppScanner;->resolveLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v13

    if-eqz v13, :cond_5

    .line 374
    invoke-virtual {v13}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v14

    if-eqz v14, :cond_5

    .line 375
    invoke-virtual {v13}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v13

    goto :goto_4

    :cond_5
    move-object v13, v4

    .line 376
    :goto_4
    new-instance v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {v14}, Lcom/mahaan/tokensupport/AppScanner$AppEntry;-><init>()V

    .line 377
    iput-object v8, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    .line 378
    iput-object v12, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    .line 379
    iget-object v15, v9, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v15, :cond_6

    goto :goto_5

    :cond_6
    move-object v15, v4

    :goto_5
    iput-object v15, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 p0, v2

    .line 380
    :try_start_3
    invoke-static {v9}, Lcom/mahaan/tokensupport/AppScanner;->versionCodeCompat(Landroid/content/pm/PackageInfo;)J

    move-result-wide v1

    iput-wide v1, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    .line 381
    invoke-static {v14, v11}, Lcom/mahaan/tokensupport/AppScanner;->populateEntryFlags(Lcom/mahaan/tokensupport/AppScanner$AppEntry;I)V

    .line 382
    invoke-static {v8, v12, v13}, Lcom/mahaan/tokensupport/AppScanner;->looksShareChatOrMod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    invoke-static {v11, v1}, Lcom/mahaan/tokensupport/AppScanner;->classify(IZ)Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move-result-object v1

    iput-object v1, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 383
    iget-object v1, v10, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v1, :cond_7

    array-length v2, v1

    if-lez v2, :cond_7

    const/4 v2, 0x1

    goto :goto_6

    :cond_7
    const/4 v2, 0x0

    :goto_6
    iput-boolean v2, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    .line 384
    iget-object v2, v10, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    iput-object v2, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    .line 385
    iput-object v1, v14, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    .line 386
    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :goto_7
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v2, p0

    const/4 v1, 0x0

    goto/16 :goto_0

    :cond_8
    :goto_8
    return-object v5
.end method

.method private static looksShareChatOrMod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 646
    const-string v0, ""

    if-eqz p0, :cond_0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p1, :cond_1

    .line 647
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    move-object p1, v0

    :goto_1
    if-eqz p2, :cond_2

    .line 648
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 649
    :cond_2
    const-string p2, "sharechat"

    invoke-virtual {v0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "in.mohalla"

    .line 650
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "com.mahaan"

    .line 651
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "inmahaaan"

    .line 652
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 653
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 654
    const-string v0, "mahaan"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "sticker"

    .line 655
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "riox"

    .line 656
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "msmods"

    .line 657
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "greedy"

    .line 658
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 659
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4

    .line 660
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "sticker clone"

    .line 661
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    :goto_2
    const/4 p0, 0x1

    return p0
.end method

.method public static needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 465
    :cond_0
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHook:Z

    if-eqz v1, :cond_1

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV12:Z

    if-nez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private static populateEntryFlags(Lcom/mahaan/tokensupport/AppScanner$AppEntry;I)V
    .locals 3

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 449
    :goto_0
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasProviderMarker:Z

    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    .line 450
    :goto_1
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHook:Z

    and-int/lit16 v0, p1, 0x800

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_2

    :cond_2
    move v0, v1

    .line 451
    :goto_2
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV12:Z

    and-int/lit16 v0, p1, 0xc00

    if-eqz v0, :cond_3

    move v0, v2

    goto :goto_3

    :cond_3
    move v0, v1

    .line 452
    :goto_3
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV11:Z

    and-int/lit16 v0, p1, 0xd00

    if-eqz v0, :cond_4

    move v0, v2

    goto :goto_4

    :cond_4
    move v0, v1

    .line 453
    :goto_4
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV10:Z

    and-int/lit16 v0, p1, 0xd80

    if-eqz v0, :cond_5

    move v0, v2

    goto :goto_5

    :cond_5
    move v0, v1

    .line 454
    :goto_5
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV9:Z

    and-int/lit16 v0, p1, 0xdc0

    if-eqz v0, :cond_6

    move v0, v2

    goto :goto_6

    :cond_6
    move v0, v1

    .line 455
    :goto_6
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV8:Z

    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_7

    move v0, v2

    goto :goto_7

    :cond_7
    move v0, v1

    .line 456
    :goto_7
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMsHook:Z

    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_8

    move v0, v2

    goto :goto_8

    :cond_8
    move v0, v1

    .line 457
    :goto_8
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHelper:Z

    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_9

    move v0, v2

    goto :goto_9

    :cond_9
    move v0, v1

    .line 458
    :goto_9
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasLegacyFile:Z

    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_a

    move v0, v2

    goto :goto_a

    :cond_a
    move v0, v1

    .line 459
    :goto_a
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasLegacyExtra:Z

    and-int/lit16 p1, p1, 0x200

    if-eqz p1, :cond_b

    move v1, v2

    .line 460
    :cond_b
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    return-void
.end method

.method public static resolveLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;
    .locals 4

    .line 427
    const-string v0, "android.intent.category.LAUNCHER"

    const-string v1, "android.intent.action.MAIN"

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 428
    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-eqz v3, :cond_0

    return-object v2

    .line 431
    :cond_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 432
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 433
    invoke-virtual {v2, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 434
    invoke-virtual {p0, v2, p1}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 435
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v2, :cond_1

    .line 436
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/ResolveInfo;

    iget-object p0, p0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 437
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 438
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 439
    iget-object v0, p0, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p0, 0x10000000

    .line 440
    invoke-virtual {p1, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static saveSupportedList(Landroid/content/SharedPreferences;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)V"
        }
    .end annotation

    .line 800
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 801
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 802
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0x2c

    .line 803
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 805
    :cond_0
    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 807
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "supported_list"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static scanApplicationPaths(Landroid/content/pm/ApplicationInfo;)I
    .locals 5

    .line 666
    iget-object v0, p0, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 667
    invoke-static {v0}, Lcom/mahaan/tokensupport/AppScanner;->scanSingleApk(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    and-int/lit8 v2, v0, 0x1

    if-nez v2, :cond_2

    .line 669
    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->splitSourceDirs:[Ljava/lang/String;

    if-eqz p0, :cond_2

    .line 670
    array-length v2, p0

    :goto_1
    if-ge v1, v2, :cond_2

    aget-object v3, p0, v1

    if-eqz v3, :cond_1

    .line 671
    const-string v4, ".apk"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 672
    invoke-static {v3}, Lcom/mahaan/tokensupport/AppScanner;->scanSingleApk(Ljava/lang/String;)I

    move-result v3

    or-int/2addr v0, v3

    and-int/lit8 v3, v0, 0x1

    if-eqz v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return v0
.end method

.method private static scanCandidatesParallel(Ljava/util/List;Landroid/content/SharedPreferences;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$Candidate;",
            ">;",
            "Landroid/content/SharedPreferences;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)V"
        }
    .end annotation

    .line 275
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x3

    .line 278
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 279
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 280
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 282
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$Candidate;

    .line 283
    new-instance v3, Lcom/mahaan/tokensupport/AppScanner$2;

    invoke-direct {v3, v2, p1}, Lcom/mahaan/tokensupport/AppScanner$2;-><init>(Lcom/mahaan/tokensupport/AppScanner$Candidate;Landroid/content/SharedPreferences;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 290
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p1, 0x0

    :catchall_0
    :cond_2
    :goto_1
    if-ge p1, p0, :cond_3

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 p1, p1, 0x1

    check-cast v2, Ljava/util/concurrent/Future;

    .line 292
    :try_start_0
    invoke-interface {v2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    if-eqz v2, :cond_2

    .line 294
    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 299
    :cond_3
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method public static scanInstalledApps(Landroid/content/Context;Z)Lcom/mahaan/tokensupport/AppScanner$ScanResult;
    .locals 16

    .line 127
    new-instance v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/AppScanner$ScanResult;-><init>()V

    .line 128
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 129
    const-string v2, "support"

    const/4 v3, 0x0

    move-object/from16 v4, p0

    invoke-virtual {v4, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 130
    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 132
    invoke-static {v1, v4, v0}, Lcom/mahaan/tokensupport/AppScanner;->collectInstalledPackages(Landroid/content/pm/PackageManager;Ljava/lang/String;Lcom/mahaan/tokensupport/AppScanner$ScanResult;)Ljava/util/Map;

    move-result-object v5

    .line 133
    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v6

    iput v6, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->totalPackages:I

    .line 135
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 136
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 138
    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/PackageInfo;

    .line 140
    :try_start_0
    iget-object v10, v8, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-nez v10, :cond_0

    goto :goto_0

    .line 144
    :cond_0
    iget-object v11, v8, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v11, :cond_9

    .line 145
    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "com.msmods.patcher"

    .line 146
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_9

    const-string v12, "com.msmods.tokenpatcher"

    .line 147
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    goto :goto_5

    .line 151
    :cond_1
    iget v12, v10, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v13, v12, 0x1

    if-eqz v13, :cond_2

    and-int/lit16 v12, v12, 0x80

    if-nez v12, :cond_2

    move v12, v9

    goto :goto_1

    :cond_2
    move v12, v3

    .line 154
    :goto_1
    invoke-static {v1, v11}, Lcom/mahaan/tokensupport/AppScanner;->resolveLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 155
    invoke-virtual {v13}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v14

    if-eqz v14, :cond_3

    .line 156
    invoke-virtual {v13}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v14

    goto :goto_2

    :cond_3
    const-string v14, ""

    .line 157
    :goto_2
    invoke-virtual {v10, v1}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v15

    if-eqz v15, :cond_4

    .line 158
    invoke-interface {v15}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v15

    goto :goto_3

    :cond_4
    move-object v15, v11

    :goto_3
    if-nez v12, :cond_5

    .line 161
    iget v3, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->userApps:I

    add-int/2addr v3, v9

    iput v3, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->userApps:I

    .line 164
    :cond_5
    invoke-static {v11, v15, v14}, Lcom/mahaan/tokensupport/AppScanner;->looksShareChatOrMod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 165
    invoke-static {v2, v11}, Lcom/mahaan/tokensupport/AppScanner;->hasPreviousPositiveCache(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_4

    :cond_6
    const/4 v9, 0x0

    :cond_7
    :goto_4
    if-nez v9, :cond_8

    if-nez v12, :cond_8

    .line 169
    invoke-static {v1, v11}, Lcom/mahaan/tokensupport/AppScanner;->hasShareChatActivities(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v9

    :cond_8
    if-nez v9, :cond_a

    if-nez v12, :cond_9

    if-nez v13, :cond_a

    :catchall_0
    :cond_9
    :goto_5
    const/4 v3, 0x0

    goto/16 :goto_0

    .line 176
    :cond_a
    new-instance v3, Lcom/mahaan/tokensupport/AppScanner$Candidate;

    const/4 v12, 0x0

    invoke-direct {v3, v12}, Lcom/mahaan/tokensupport/AppScanner$Candidate;-><init>(Lcom/mahaan/tokensupport/AppScanner$1;)V

    .line 177
    iput-object v8, v3, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pi:Landroid/content/pm/PackageInfo;

    .line 178
    iput-object v10, v3, Lcom/mahaan/tokensupport/AppScanner$Candidate;->ai:Landroid/content/pm/ApplicationInfo;

    .line 179
    iput-object v11, v3, Lcom/mahaan/tokensupport/AppScanner$Candidate;->pkg:Ljava/lang/String;

    .line 180
    iput-object v15, v3, Lcom/mahaan/tokensupport/AppScanner$Candidate;->label:Ljava/lang/String;

    .line 181
    iput-boolean v9, v3, Lcom/mahaan/tokensupport/AppScanner$Candidate;->looksRelevant:Z

    if-eqz v9, :cond_b

    .line 183
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 185
    :cond_b
    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 191
    :cond_c
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->candidates:I

    .line 193
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz p1, :cond_d

    .line 195
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_6

    .line 196
    :cond_d
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e

    .line 198
    iput-boolean v9, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->usedAllFallback:Z

    .line 199
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 202
    :cond_e
    :goto_6
    iget-object v3, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    invoke-static {v1, v2, v3}, Lcom/mahaan/tokensupport/AppScanner;->scanCandidatesParallel(Ljava/util/List;Landroid/content/SharedPreferences;Ljava/util/List;)V

    .line 204
    iget-object v1, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    new-instance v3, Lcom/mahaan/tokensupport/AppScanner$1;

    invoke-direct {v3}, Lcom/mahaan/tokensupport/AppScanner$1;-><init>()V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 215
    iget-object v1, v0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/AppScanner;->saveSupportedList(Landroid/content/SharedPreferences;Ljava/util/List;)V

    return-object v0
.end method

.method private static scanSingleApk(Ljava/lang/String;)I
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 686
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 687
    :try_start_1
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 688
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v3, v0

    .line 689
    :cond_0
    :goto_0
    :try_start_2
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 690
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 691
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    .line 692
    const-string v6, "classes"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, ".dex"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 693
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-object v1, v2

    move v0, v3

    goto/16 :goto_2

    .line 694
    :cond_1
    const-string v4, "assets/Fuck_you"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "/libbadboy.so"

    .line 695
    invoke-virtual {v5, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "assets/nsmods/cfg"

    .line 696
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "/libnsmods_guard.so"

    .line 697
    invoke-virtual {v5, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    :cond_2
    const/16 v3, 0x200

    goto :goto_0

    .line 702
    :cond_3
    new-instance v1, Lcom/mahaan/tokensupport/AppScanner$4;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/AppScanner$4;-><init>()V

    invoke-static {p0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 708
    sget v1, Lcom/mahaan/tokensupport/AppScanner;->MAX_PAT_LEN:I

    const/high16 v4, 0x10000

    add-int/2addr v1, v4

    new-array v1, v1, [B

    .line 709
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move v7, v3

    move v3, v0

    move v0, v7

    :cond_4
    if-ge v3, v4, :cond_5

    :try_start_3
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 710
    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 712
    :try_start_4
    invoke-static {v5, v1, v0}, Lcom/mahaan/tokensupport/AppScanner;->scanStream(Ljava/io/InputStream;[BI)I

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    or-int/2addr v0, v6

    .line 714
    :try_start_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    and-int/lit8 v5, v0, 0x1

    if-eqz v5, :cond_4

    and-int/lit8 v5, v0, 0x20

    if-eqz v5, :cond_5

    and-int/lit16 v5, v0, 0xdc0

    if-eqz v5, :cond_4

    goto :goto_1

    :catchall_1
    move-object v1, v2

    goto :goto_2

    :catchall_2
    move-exception p0

    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 715
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 726
    :cond_5
    :goto_1
    :try_start_6
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V

    goto :goto_3

    :catchall_3
    :goto_2
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_4
    :cond_6
    :goto_3
    return v0
.end method

.method private static scanStream(Ljava/io/InputStream;[BI)I
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/high16 v2, 0x10000

    .line 750
    invoke-virtual {p0, p1, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-lez v2, :cond_7

    add-int/2addr v1, v2

    move v2, v0

    .line 752
    :goto_1
    sget-object v3, Lcom/mahaan/tokensupport/AppScanner;->PATTERNS:[[B

    array-length v4, v3

    const/4 v5, 0x1

    if-ge v2, v4, :cond_4

    const/16 v4, 0x9

    if-ne v2, v4, :cond_0

    const/16 v4, 0x400

    goto :goto_2

    :cond_0
    const/16 v4, 0xa

    if-ne v2, v4, :cond_1

    const/16 v4, 0x800

    goto :goto_2

    :cond_1
    shl-int v4, v5, v2

    :goto_2
    and-int v5, p2, v4

    if-eqz v5, :cond_2

    goto :goto_3

    .line 758
    :cond_2
    aget-object v3, v3, v2

    invoke-static {p1, v1, v3}, Lcom/mahaan/tokensupport/AppScanner;->indexOf([BI[B)Z

    move-result v3

    if-eqz v3, :cond_3

    or-int/2addr p2, v4

    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    and-int/lit8 v2, p2, 0x1

    if-eqz v2, :cond_5

    and-int/lit16 v2, p2, 0xdc6

    if-eqz v2, :cond_5

    return p2

    .line 766
    :cond_5
    sget v2, Lcom/mahaan/tokensupport/AppScanner;->MAX_PAT_LEN:I

    sub-int/2addr v2, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-lez v2, :cond_6

    sub-int/2addr v1, v2

    .line 768
    invoke-static {p1, v1, p1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_6
    move v1, v2

    goto :goto_0

    :cond_7
    return p2
.end method

.method private static versionCodeCompat(Landroid/content/pm/PackageInfo;)J
    .locals 2

    if-nez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 471
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    invoke-static {p0}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/PackageInfo;)J

    move-result-wide v0

    return-wide v0

    :cond_1
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v0, p0

    return-wide v0
.end method
