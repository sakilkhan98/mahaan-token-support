.class public final Lcom/mahaan/tokensupport/premium/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;,
        Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;,
        Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;
    }
.end annotation


# static fields
.field private static final API_URL:Ljava/lang/String; = "https://api.github.com/repos/sakilkhan98/mahaan-token-support/releases/latest"

.field private static final AUTO_CHECK_INTERVAL_MS:J = 0x1499700L

.field private static final MAIN:Landroid/os/Handler;

.field public static final OWNER:Ljava/lang/String; = "sakilkhan98"

.field public static final REPO:Ljava/lang/String; = "mahaan-token-support"

.field private static autoPromptShowing:Z

.field private static lastAutoCheckMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->MAIN:Landroid/os/Handler;

    .line 38
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->lastAutoCheckMs:J

    .line 39
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->openFollow(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .registers 1

    .line 32
    sget-object v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$300(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 32
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->safeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()Z
    .registers 1

    .line 32
    sget-boolean v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z

    return v0
.end method

.method static synthetic access$402(Z)Z
    .registers 1

    .line 32
    sput-boolean p0, Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z

    return p0
.end method

.method public static autoPrompt(Landroid/app/Activity;)V
    .registers 7

    .line 377
    if-eqz p0, :cond_31

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_31

    sget-boolean v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z

    if-eqz v0, :cond_d

    goto :goto_31

    .line 380
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 381
    sget-wide v2, Lcom/mahaan/tokensupport/premium/UpdateManager;->lastAutoCheckMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_25

    sget-wide v2, Lcom/mahaan/tokensupport/premium/UpdateManager;->lastAutoCheckMs:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0x1499700

    cmp-long v2, v2, v4

    if-gez v2, :cond_25

    .line 382
    return-void

    .line 384
    :cond_25
    sput-wide v0, Lcom/mahaan/tokensupport/premium/UpdateManager;->lastAutoCheckMs:J

    .line 385
    nop

    .line 386
    new-instance v0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/premium/UpdateManager$3;-><init>(Landroid/app/Activity;)V

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->check(Landroid/content/Context;Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;)V

    .line 425
    return-void

    .line 378
    :cond_31
    :goto_31
    return-void
.end method

.method public static check(Landroid/content/Context;Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;)V
    .registers 4

    .line 186
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 187
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->currentVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 188
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/tokensupport/premium/UpdateManager$1;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/premium/UpdateManager$1;-><init>(Ljava/lang/String;Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 252
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 253
    return-void
.end method

.method public static currentVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 1

    .line 66
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static downloadAndInstall(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;)V
    .registers 6

    .line 268
    if-eqz p0, :cond_23

    if-eqz p1, :cond_23

    iget-object v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    if-eqz v0, :cond_23

    iget-object v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_23

    .line 274
    :cond_11
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 275
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    invoke-direct {v2, v0, p1, p2, p0}, Lcom/mahaan/tokensupport/premium/UpdateManager$2;-><init>(Landroid/content/Context;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;Landroid/app/Activity;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 372
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 373
    return-void

    .line 269
    :cond_23
    :goto_23
    if-eqz p2, :cond_2b

    .line 270
    const/4 p0, 0x0

    const-string p1, "Missing update URL"

    invoke-interface {p2, p0, p1}, Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;->onDone(Ljava/io/File;Ljava/lang/String;)V

    .line 272
    :cond_2b
    return-void
.end method

.method public static isNewer(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    .line 89
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 90
    return v0

    .line 92
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 93
    if-nez p1, :cond_d

    const-string p1, "0"

    goto :goto_11

    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 94
    :goto_11
    const-string v1, "v"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "V"

    const/4 v4, 0x1

    if-nez v2, :cond_22

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 95
    :cond_22
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 97
    :cond_26
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    .line 98
    :cond_32
    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 100
    :cond_36
    const/16 v1, 0x2d

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 101
    if-lez v2, :cond_42

    .line 102
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 104
    :cond_42
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 105
    if-lez v1, :cond_4c

    .line 106
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 108
    :cond_4c
    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 110
    array-length v1, p0

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 111
    move v2, v0

    :goto_5d
    if-ge v2, v1, :cond_7e

    .line 112
    array-length v3, p0

    if-ge v2, v3, :cond_69

    aget-object v3, p0, v2

    invoke-static {v3}, Lcom/mahaan/tokensupport/premium/UpdateManager;->leadingInt(Ljava/lang/String;)I

    move-result v3

    goto :goto_6a

    :cond_69
    move v3, v0

    .line 113
    :goto_6a
    array-length v5, p1

    if-ge v2, v5, :cond_74

    aget-object v5, p1, v2

    invoke-static {v5}, Lcom/mahaan/tokensupport/premium/UpdateManager;->leadingInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_75

    :cond_74
    move v5, v0

    .line 114
    :goto_75
    if-le v3, v5, :cond_78

    .line 115
    return v4

    .line 117
    :cond_78
    if-ge v3, v5, :cond_7b

    .line 118
    return v0

    .line 111
    :cond_7b
    add-int/lit8 v2, v2, 0x1

    goto :goto_5d

    .line 121
    :cond_7e
    return v0
.end method

.method private static leadingInt(Ljava/lang/String;)I
    .registers 7

    .line 70
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 71
    return v0

    .line 73
    :cond_4
    nop

    .line 74
    nop

    .line 75
    move v1, v0

    move v2, v1

    move v3, v2

    :goto_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_25

    .line 76
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 77
    const/16 v5, 0x30

    if-lt v4, v5, :cond_25

    const/16 v5, 0x39

    if-gt v4, v5, :cond_25

    .line 78
    mul-int/lit8 v2, v2, 0xa

    add-int/lit8 v4, v4, -0x30

    add-int/2addr v2, v4

    .line 79
    add-int/lit8 v3, v3, 0x1

    .line 75
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 84
    :cond_25
    if-nez v3, :cond_28

    goto :goto_29

    :cond_28
    move v0, v2

    :goto_29
    return v0
.end method

.method private static open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 136
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 137
    const/16 v0, 0x4e20

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 138
    const/16 v0, 0x7530

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 139
    const-string v0, "User-Agent"

    const-string v1, "MahaanTokenSupport-Updater"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v0, "Accept"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    return-object p0
.end method

.method private static openFollow(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    nop

    .line 147
    const/4 v0, 0x0

    :goto_2
    const/4 v1, 0x7

    if-ge v0, v1, :cond_73

    .line 148
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 149
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    .line 150
    const/16 v3, 0x12d

    if-eq v2, v3, :cond_23

    const/16 v3, 0x12e

    if-eq v2, v3, :cond_23

    const/16 v3, 0x12f

    if-eq v2, v3, :cond_23

    const/16 v3, 0x133

    if-eq v2, v3, :cond_23

    const/16 v3, 0x134

    if-ne v2, v3, :cond_22

    goto :goto_23

    .line 163
    :cond_22
    return-object v1

    .line 151
    :cond_23
    :goto_23
    const-string v2, "Location"

    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 152
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 153
    if-eqz v2, :cond_6b

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_6b

    .line 156
    const-string v1, "/"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    .line 157
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 158
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "://"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {v1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_66

    .line 156
    :cond_65
    move-object p0, v2

    .line 160
    :goto_66
    nop

    .line 161
    nop

    .line 147
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 154
    :cond_6b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Redirect without location"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_73
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many redirects"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 171
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 173
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    .line 174
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 176
    :cond_14
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v2, "UTF-8"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_1f
    .catchall {:try_start_0 .. :try_end_1f} :catchall_25

    .line 179
    :try_start_1f
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    .line 181
    goto :goto_24

    .line 180
    :catchall_23
    move-exception p0

    .line 176
    :goto_24
    return-object v1

    .line 178
    :catchall_25
    move-exception v0

    .line 179
    :try_start_26
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_2a

    .line 181
    goto :goto_2b

    .line 180
    :catchall_2a
    move-exception p0

    .line 182
    :goto_2b
    throw v0
.end method

.method private static safeName(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->stripV(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 258
    const/4 v1, 0x0

    :goto_a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_42

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x18

    if-ge v2, v3, :cond_42

    .line 259
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 260
    const/16 v3, 0x30

    if-lt v2, v3, :cond_24

    const/16 v3, 0x39

    if-le v2, v3, :cond_3c

    :cond_24
    const/16 v3, 0x61

    if-lt v2, v3, :cond_2c

    const/16 v3, 0x7a

    if-le v2, v3, :cond_3c

    :cond_2c
    const/16 v3, 0x41

    if-lt v2, v3, :cond_34

    const/16 v3, 0x5a

    if-le v2, v3, :cond_3c

    :cond_34
    const/16 v3, 0x2e

    if-eq v2, v3, :cond_3c

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_3f

    .line 261
    :cond_3c
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 258
    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 264
    :cond_42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_4b

    const-string p0, "latest"

    goto :goto_4f

    :cond_4b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4f
    return-object p0
.end method

.method public static shortNotes(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 428
    if-nez p0, :cond_5

    .line 429
    const-string p0, ""

    return-object p0

    .line 431
    :cond_5
    const-string v0, "\r\n"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 432
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p1, :cond_2f

    .line 433
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 435
    :cond_2f
    return-object p0
.end method

.method public static startUpdate(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 7

    .line 443
    if-eqz p0, :cond_44

    if-nez p1, :cond_5

    goto :goto_44

    .line 446
    :cond_5
    if-eqz p3, :cond_11

    .line 447
    const/4 v0, 0x0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 448
    const v0, 0x3f19999a    # 0.6f

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 450
    :cond_11
    const-string v0, "update_downloading"

    if-eqz p2, :cond_2f

    .line 451
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  0%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 453
    :cond_2f
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 454
    new-instance v0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;

    invoke-direct {v0, p2, p0, p3}, Lcom/mahaan/tokensupport/premium/UpdateManager$4;-><init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V

    invoke-static {p0, p1, v0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->downloadAndInstall(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;)V

    .line 490
    return-void

    .line 444
    :cond_44
    :goto_44
    return-void
.end method

.method public static stripV(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 125
    if-nez p0, :cond_5

    .line 126
    const-string p0, ""

    return-object p0

    .line 128
    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 129
    const-string v0, "v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "V"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_1b

    .line 132
    :cond_1a
    return-object p0

    .line 130
    :cond_1b
    :goto_1b
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
