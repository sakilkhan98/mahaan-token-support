.class public final Lcom/mahaan/tokensupport/service/PackageInstallHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;,
        Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;,
        Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;
    }
.end annotation


# static fields
.field public static final ACTION_INSTALL_EVENT:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

.field public static final EXTRA_CONFIRM_INTENT:Ljava/lang/String; = "install_confirm_intent"

.field public static final EXTRA_FILE_PATH:Ljava/lang/String; = "install_file_path"

.field private static final EXTRA_INTERNAL_PATH:Ljava/lang/String; = "internal_path"

.field private static final EXTRA_INTERNAL_PKG:Ljava/lang/String; = "internal_pkg"

.field public static final EXTRA_IS_CONFLICT:Ljava/lang/String; = "install_is_conflict"

.field public static final EXTRA_MESSAGE:Ljava/lang/String; = "install_msg"

.field public static final EXTRA_PACKAGE:Ljava/lang/String; = "install_pkg"

.field public static final EXTRA_SESSION_ID:Ljava/lang/String; = "install_session_id"

.field public static final EXTRA_STATUS:Ljava/lang/String; = "install_status"

.field private static final INSTALL_POOL:Ljava/util/concurrent/ExecutorService;

.field private static final LAUNCHED_CONFIRMS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN_UI:Landroid/os/Handler;

.field private static final PENDING_CONFIRMS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private static final SESSIONS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;",
            ">;"
        }
    .end annotation
.end field

.field public static final STATUS_PROGRESS:I = -0x63

.field private static foregroundActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile foregroundResumed:Z

.field private static volatile lastInstallMs:J

.field private static volatile lastInstallPath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 63
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->INSTALL_POOL:Ljava/util/concurrent/ExecutorService;

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->MAIN_UI:Landroid/os/Handler;

    .line 65
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->SESSIONS:Ljava/util/Map;

    .line 66
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->PENDING_CONFIRMS:Ljava/util/Map;

    .line 67
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->LAUNCHED_CONFIRMS:Ljava/util/Set;

    const/4 v0, 0x0

    .line 70
    sput-boolean v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundResumed:Z

    .line 71
    const-string v0, ""

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->lastInstallPath:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 72
    sput-wide v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->lastInstallMs:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000()Landroid/app/Activity;
    .locals 1

    .line 47
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->getResumedActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic access$100()Ljava/util/Set;
    .locals 1

    .line 47
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->LAUNCHED_CONFIRMS:Ljava/util/Set;

    return-object v0
.end method

.method public static synthetic access$200(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 0

    .line 47
    invoke-static/range {p0 .. p6}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->broadcastEvent(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static synthetic access$300(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->runInstallSession(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$400()Ljava/util/Map;
    .locals 1

    .line 47
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->SESSIONS:Ljava/util/Map;

    return-object v0
.end method

.method public static synthetic access$500()Ljava/util/Map;
    .locals 1

    .line 47
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->PENDING_CONFIRMS:Ljava/util/Map;

    return-object v0
.end method

.method public static synthetic access$600(Landroid/app/Activity;Landroid/content/Context;ILandroid/content/Intent;)V
    .locals 0

    .line 47
    invoke-static {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->launchConfirmIntentOnce(Landroid/app/Activity;Landroid/content/Context;ILandroid/content/Intent;)V

    return-void
.end method

.method public static synthetic access$700()Landroid/os/Handler;
    .locals 1

    .line 47
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->MAIN_UI:Landroid/os/Handler;

    return-object v0
.end method

.method private static broadcastEvent(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 2

    .line 587
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 588
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 589
    const-string v1, "install_status"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 590
    const-string p1, ""

    if-nez p2, :cond_0

    move-object p2, p1

    :cond_0
    const-string v1, "install_pkg"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez p3, :cond_1

    move-object p3, p1

    .line 591
    :cond_1
    const-string p2, "install_file_path"

    invoke-virtual {v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez p4, :cond_2

    move-object p4, p1

    .line 592
    :cond_2
    const-string p1, "install_msg"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 593
    const-string p1, "install_session_id"

    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 594
    const-string p1, "install_is_conflict"

    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 595
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private static copyStream(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8000

    .line 352
    new-array v0, v0, [B

    .line 354
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ltz v1, :cond_0

    const/4 v2, 0x0

    .line 355
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static extractBaseApkToTemp(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;
    .locals 7

    const/4 v0, 0x0

    .line 502
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 503
    :try_start_1
    const-string p1, "base.apk"

    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 504
    const-string v2, ".apk"

    if-nez p1, :cond_1

    .line 505
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    .line 506
    :cond_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 507
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 508
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_0

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v5, :cond_0

    move-object p1, v4

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_1
    :goto_0
    if-nez p1, :cond_2

    .line 521
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    return-object v0

    .line 515
    :cond_2
    :try_start_4
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ".install_probe_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 516
    invoke-virtual {v1, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 517
    :try_start_5
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 518
    :try_start_6
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->copyStream(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 519
    :try_start_7
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-eqz p0, :cond_3

    :try_start_8
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 521
    :cond_3
    :try_start_9
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    return-object v3

    :catchall_1
    move-exception p1

    goto :goto_2

    :catchall_2
    move-exception v2

    .line 516
    :try_start_a
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    :try_start_b
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    :goto_2
    if-eqz p0, :cond_4

    :try_start_c
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p0

    :try_start_d
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw p1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 502
    :goto_4
    :try_start_e
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p1

    :try_start_f
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    :catchall_6
    return-object v0
.end method

.method public static fallbackViewApk(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 555
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 556
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "content://com.mahaan.tokensupport.fileprovider/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 557
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 558
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x10000001

    .line 559
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 561
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 563
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "No package installer found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;
    .locals 18

    move-object/from16 v0, p0

    .line 379
    const-string v1, " ("

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    move-object/from16 v16, v2

    goto/16 :goto_13

    .line 382
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 384
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 385
    const-string v5, ".apks"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v5, :cond_3

    :try_start_1
    const-string v5, ".zip"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, ".xapk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    move-object/from16 v4, p1

    move-object v5, v2

    goto :goto_1

    :catchall_0
    move-object v5, v2

    move-object/from16 v16, v5

    goto/16 :goto_12

    .line 386
    :cond_3
    :goto_0
    :try_start_2
    invoke-static/range {p0 .. p1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->extractBaseApkToTemp(Landroid/content/Context;Ljava/io/File;)Ljava/io/File;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v5, v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    move-object/from16 v4, p1

    .line 390
    :goto_1
    :try_start_3
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v6

    const/16 v7, 0x1008

    if-eqz v6, :cond_5

    .line 391
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v7}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    goto :goto_2

    :catchall_1
    move-object/from16 v16, v2

    goto/16 :goto_12

    :cond_5
    move-object v4, v2

    :goto_2
    if-eqz v4, :cond_6

    .line 393
    iget-object v6, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    .line 394
    iget-object v6, v4, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    goto :goto_3

    :cond_6
    if-eqz p2, :cond_7

    .line 395
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_7
    const-string v6, ""

    .line 396
    :goto_3
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v8, :cond_8

    if-eqz v5, :cond_0

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 484
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    return-object v2

    :cond_8
    const/4 v8, 0x0

    .line 399
    :try_start_4
    invoke-virtual {v3, v6, v8}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v9

    if-eqz v9, :cond_10

    .line 401
    iget-object v10, v9, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v10, :cond_9

    invoke-virtual {v10, v3}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    goto :goto_4

    :cond_9
    move-object v10, v2

    :goto_4
    if-eqz v10, :cond_a

    .line 402
    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_5

    :cond_a
    move-object v10, v6

    .line 403
    :goto_5
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    const/4 v11, 0x1

    if-nez v0, :cond_c

    .line 404
    new-instance v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ") is already installed with a different signing key."

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v6, v10, v9, v11}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v5, :cond_b

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 484
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_b
    return-object v0

    :cond_c
    if-eqz v4, :cond_10

    .line 410
    :try_start_5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1c

    if-lt v0, v12, :cond_d

    invoke-static {v9}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/PackageInfo;)J

    move-result-wide v13

    goto :goto_6

    :cond_d
    iget v9, v9, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v13, v9

    :goto_6
    if-lt v0, v12, :cond_e

    .line 411
    invoke-static {v4}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/PackageInfo;)J

    move-result-wide v15

    move-wide v8, v15

    goto :goto_7

    :cond_e
    iget v0, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    int-to-long v8, v0

    :goto_7
    cmp-long v0, v13, v8

    if-lez v0, :cond_10

    const-wide/16 v15, 0x0

    cmp-long v0, v8, v15

    if-lez v0, :cond_10

    .line 413
    new-instance v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v15, ") has newer versionCode "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, " vs build "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "."

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v6, v10, v8, v11}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v5, :cond_f

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 484
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_f
    return-object v0

    :catch_0
    :cond_10
    if-eqz v4, :cond_11

    .line 423
    :try_start_6
    iget-object v0, v4, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    if-nez v0, :cond_12

    iget-object v0, v4, Landroid/content/pm/PackageInfo;->permissions:[Landroid/content/pm/PermissionInfo;

    if-eqz v0, :cond_11

    goto :goto_8

    :cond_11
    move-object/from16 v16, v2

    goto/16 :goto_10

    .line 424
    :cond_12
    :goto_8
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 425
    iget-object v8, v4, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    const-string v9, ";"

    if-eqz v8, :cond_15

    .line 426
    :try_start_7
    array-length v10, v8

    const/4 v11, 0x0

    :goto_9
    if-ge v11, v10, :cond_15

    aget-object v12, v8, v11

    if-eqz v12, :cond_14

    .line 427
    iget-object v12, v12, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    if-eqz v12, :cond_14

    .line 428
    invoke-virtual {v12, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    const/4 v14, 0x0

    :goto_a
    if-ge v14, v13, :cond_14

    aget-object v15, v12, v14

    .line 429
    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    .line 430
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_13

    invoke-interface {v0, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_13
    add-int/lit8 v14, v14, 0x1

    goto :goto_a

    :cond_14
    add-int/lit8 v11, v11, 0x1

    goto :goto_9

    .line 435
    :cond_15
    new-instance v8, Ljava/util/LinkedHashSet;

    invoke-direct {v8}, Ljava/util/LinkedHashSet;-><init>()V

    .line 436
    iget-object v4, v4, Landroid/content/pm/PackageInfo;->permissions:[Landroid/content/pm/PermissionInfo;

    if-eqz v4, :cond_17

    .line 437
    array-length v10, v4

    const/4 v11, 0x0

    :goto_b
    if-ge v11, v10, :cond_17

    aget-object v12, v4, v11

    if-eqz v12, :cond_16

    .line 438
    iget-object v13, v12, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    if-eqz v13, :cond_16

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_16

    .line 439
    iget-object v12, v12, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-interface {v8, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_16
    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    .line 443
    :cond_17
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_18

    invoke-interface {v8}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_11

    .line 444
    :cond_18
    invoke-virtual {v3, v7}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_11

    .line 446
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_19
    :goto_c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/PackageInfo;

    if-eqz v7, :cond_19

    .line 447
    iget-object v10, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v10, :cond_19

    invoke-virtual {v10, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1a

    goto :goto_c

    .line 448
    :cond_1a
    iget-object v10, v7, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    const-string v11, ")."

    const-string v12, "\' conflicts with installed "

    if-eqz v10, :cond_1f

    .line 449
    :try_start_8
    array-length v13, v10

    const/4 v14, 0x0

    :goto_d
    if-ge v14, v13, :cond_1f

    aget-object v15, v10, v14

    if-eqz v15, :cond_1d

    .line 450
    iget-object v15, v15, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    if-eqz v15, :cond_1d

    .line 451
    invoke-virtual {v15, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v15
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    move-object/from16 v16, v2

    :try_start_9
    array-length v2, v15

    move-object/from16 p0, v4

    const/4 v4, 0x0

    :goto_e
    if-ge v4, v2, :cond_1e

    aget-object v17, v15, v4

    move/from16 p2, v2

    .line 452
    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 453
    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_1c

    .line 454
    invoke-static {v3, v7}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->resolveLabel(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v0

    .line 455
    new-instance v3, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iget-object v4, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Provider authority \'"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v3, v4, v0, v1, v2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    if-eqz v5, :cond_1b

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 484
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_1b
    return-object v3

    :cond_1c
    add-int/lit8 v4, v4, 0x1

    move/from16 v2, p2

    goto :goto_e

    :cond_1d
    move-object/from16 v16, v2

    move-object/from16 p0, v4

    :cond_1e
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v4, p0

    move-object/from16 v2, v16

    goto :goto_d

    :cond_1f
    move-object/from16 v16, v2

    move-object/from16 p0, v4

    .line 465
    :try_start_a
    iget-object v2, v7, Landroid/content/pm/PackageInfo;->permissions:[Landroid/content/pm/PermissionInfo;

    if-eqz v2, :cond_22

    .line 466
    array-length v4, v2

    const/4 v10, 0x0

    :goto_f
    if-ge v10, v4, :cond_22

    aget-object v13, v2, v10

    if-eqz v13, :cond_21

    .line 467
    iget-object v14, v13, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    if-eqz v14, :cond_21

    invoke-interface {v8, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_21

    .line 468
    invoke-static {v3, v7}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->resolveLabel(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Ljava/lang/String;

    move-result-object v0

    .line 469
    new-instance v2, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iget-object v3, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Permission \'"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v13, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v7, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v13, 0x0

    invoke-direct {v2, v3, v0, v1, v13}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    if-eqz v5, :cond_20

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 484
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_20
    return-object v2

    :cond_21
    const/4 v13, 0x0

    add-int/lit8 v10, v10, 0x1

    goto :goto_f

    :cond_22
    const/4 v13, 0x0

    move-object/from16 v4, p0

    move-object/from16 v2, v16

    goto/16 :goto_c

    :goto_10
    if-eqz v5, :cond_23

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 484
    :goto_11
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    goto :goto_13

    :catchall_2
    move-object/from16 v16, v2

    move-object/from16 v5, v16

    :catchall_3
    :goto_12
    if-eqz v5, :cond_23

    .line 483
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_11

    :cond_23
    :goto_13
    return-object v16
.end method

.method private static getResumedActivity()Landroid/app/Activity;
    .locals 3

    .line 114
    sget-boolean v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundResumed:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 115
    :cond_0
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundActivityRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 116
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_3

    .line 117
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    return-object v0

    :cond_3
    :goto_1
    return-object v1
.end method

.method public static hasInstallPermission(Landroid/content/Context;)Z
    .locals 0

    .line 175
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x1

    return p0
.end method

.method public static installApkOrBundle(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
    .locals 9

    .line 203
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 p0, 0x0

    if-eqz p1, :cond_3

    .line 204
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->hasInstallPermission(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 210
    const-string p1, "Allow \'Install unknown apps\' first, then tap Install again."

    invoke-static {v0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 211
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 212
    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->openInstallPermissionSettings(Landroid/content/Context;)V

    return p0

    .line 216
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    .line 217
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 218
    sget-object v1, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->lastInstallPath:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    sget-wide v5, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->lastInstallMs:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x5dc

    cmp-long v1, v5, v7

    if-gez v1, :cond_2

    return v2

    .line 221
    :cond_2
    sput-object p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->lastInstallPath:Ljava/lang/String;

    .line 222
    sput-wide v3, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->lastInstallMs:J

    .line 224
    sget-object p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->INSTALL_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;

    invoke-direct {v1, v0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {p0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return v2

    :cond_3
    :goto_0
    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v1, 0x1

    .line 205
    const-string v3, ""

    const-string v4, "APK file missing on disk."

    move-object v2, p2

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->broadcastEvent(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    return p0
.end method

.method private static launchConfirmIntentOnce(Landroid/app/Activity;Landroid/content/Context;ILandroid/content/Intent;)V
    .locals 2

    if-eqz p3, :cond_1

    .line 136
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->LAUNCHED_CONFIRMS:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 137
    :cond_0
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->MAIN_UI:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;

    invoke-direct {v1, p0, p3, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;-><init>(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 107
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundActivityRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    .line 108
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 109
    sput-boolean p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundResumed:Z

    return-void
.end method

.method public static onActivityResumed(Landroid/app/Activity;)V
    .locals 4

    if-nez p0, :cond_0

    goto :goto_1

    .line 92
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundActivityRef:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x1

    .line 93
    sput-boolean v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->foregroundResumed:Z

    .line 94
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->PENDING_CONFIRMS:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :cond_1
    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_1

    .line 97
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->tryLaunchPendingConfirm(Landroid/app/Activity;I)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public static openInstallPermissionSettings(Landroid/content/Context;)V
    .locals 3

    .line 185
    new-instance v0, Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    .line 187
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 189
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 191
    :catchall_0
    const-string v0, "Enable \'Install unknown apps\' in Settings."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static registerInternalReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .locals 2

    .line 572
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    const/4 v0, 0x4

    .line 573
    invoke-virtual {p0, p1, p2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    return-void

    .line 575
    :cond_0
    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public static requestUninstall(Landroid/app/Activity;ILjava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p2, :cond_1

    .line 545
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 546
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "package:"

    invoke-virtual {v1, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string v1, "android.intent.action.DELETE"

    invoke-direct {v0, v1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 547
    const-string p2, "android.intent.extra.RETURN_RESULT"

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 548
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private static resolveLabel(Landroid/content/pm/PackageManager;Landroid/content/pm/PackageInfo;)Ljava/lang/String;
    .locals 1

    .line 492
    :try_start_0
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_0

    .line 493
    invoke-virtual {v0, p0}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 494
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 498
    :catchall_0
    :cond_0
    iget-object p0, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public static resolvePackageName(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p2, :cond_0

    .line 528
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 529
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 532
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 533
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    return-object p0

    .line 538
    :catchall_0
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static runInstallSession(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 10

    .line 234
    const-string v0, "Staging "

    .line 236
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->resolvePackageName(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 p2, 0x0

    const/4 v1, -0x1

    .line 238
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v2

    .line 239
    new-instance v4, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    if-eqz v3, :cond_0

    .line 241
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 242
    invoke-virtual {v4, v3}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    move v6, v1

    goto/16 :goto_4

    .line 244
    :cond_0
    :goto_0
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1f

    if-lt v8, v9, :cond_1

    .line 245
    invoke-static {v4}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$0;->m(Landroid/content/pm/PackageInstaller$SessionParams;)V

    :cond_1
    const/16 v5, 0x22

    if-lt v8, v5, :cond_2

    .line 248
    invoke-static {v4}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$4;->m(Landroid/content/pm/PackageInstaller$SessionParams;)V

    .line 251
    :cond_2
    invoke-virtual {v2, v4}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    :try_start_1
    sget-object v1, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->SESSIONS:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v3, v7}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    invoke-virtual {v2, v6}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object p2

    .line 255
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 256
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "..."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v7, 0x0

    const/16 v2, -0x63

    move-object v1, p0

    .line 255
    :try_start_2
    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->broadcastEvent(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 258
    :try_start_3
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 259
    const-string v1, ".apks"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, ".zip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, ".xapk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    .line 262
    :cond_3
    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->writeSingleApk(Landroid/content/pm/PackageInstaller$Session;Ljava/io/File;)V

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_4

    .line 260
    :cond_4
    :goto_1
    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->writeSplitBundle(Landroid/content/pm/PackageInstaller$Session;Ljava/io/File;)V

    .line 265
    :goto_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 266
    const-string v1, "internal_pkg"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 267
    const-string v1, "internal_path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-lt v8, v9, :cond_5

    const/high16 v1, 0xa000000

    goto :goto_3

    :cond_5
    const/high16 v1, 0x8000000

    .line 272
    :goto_3
    invoke-static {p0, v6, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 273
    invoke-virtual {v0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    .line 274
    invoke-virtual {p2}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    :catchall_2
    move-exception v0

    move-object p0, v1

    :goto_4
    if-eqz p2, :cond_6

    .line 279
    :try_start_4
    invoke-virtual {p2}, Landroid/content/pm/PackageInstaller$Session;->abandon()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 283
    :catchall_3
    :try_start_5
    invoke-virtual {p2}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    :cond_6
    if-ltz v6, :cond_7

    .line 288
    sget-object p2, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->SESSIONS:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    :cond_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_8

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_5

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    .line 291
    :goto_5
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const-string p1, "Install error: "

    .line 0
    invoke-static {p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v2, 0x1

    move-object v1, p0

    .line 291
    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->broadcastEvent(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    return-void
.end method

.method private static sanitizeSplitName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x2f

    .line 342
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 343
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 344
    :cond_0
    const-string v0, "[^A-Za-z0-9._-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 345
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v2, ".apk"

    if-nez v0, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 346
    :cond_1
    const-string p0, "split_"

    .line 0
    invoke-static {p0, p1, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 348
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tryLaunchPendingConfirm(Landroid/app/Activity;I)V
    .locals 2

    if-gez p1, :cond_0

    goto :goto_0

    .line 126
    :cond_0
    sget-object v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->PENDING_CONFIRMS:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v1, 0x0

    .line 128
    invoke-static {p0, v1, p1, v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->launchConfirmIntentOnce(Landroid/app/Activity;Landroid/content/Context;ILandroid/content/Intent;)V

    return-void
.end method

.method private static writeSingleApk(Landroid/content/pm/PackageInstaller$Session;Ljava/io/File;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 298
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 299
    :try_start_0
    const-string v4, "base.apk"

    const-wide/16 v5, 0x0

    cmp-long p1, v0, v5

    if-lez p1, :cond_0

    :goto_0
    move-wide v7, v0

    goto :goto_1

    :cond_0
    const-wide/16 v0, -0x1

    goto :goto_0

    :goto_1
    const-wide/16 v5, 0x0

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    :try_start_1
    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->copyStream(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 301
    invoke-virtual {v3, p0}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_1

    .line 302
    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_4

    :cond_1
    :goto_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_2

    .line 298
    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object p0, v0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_3
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_4
    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
.end method

.method private static writeSplitBundle(Landroid/content/pm/PackageInstaller$Session;Ljava/io/File;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 307
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 308
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 309
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 310
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 311
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 312
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_8

    .line 315
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 318
    new-instance p1, Lcom/mahaan/tokensupport/service/PackageInstallHelper$3;

    invoke-direct {p1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$3;-><init>()V

    invoke-static {v0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 329
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-ge v3, p1, :cond_7

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 330
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, v2, 0x1

    invoke-static {v5, v2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->sanitizeSplitName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 331
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v2, v9, v11

    if-lez v2, :cond_2

    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v9

    :goto_2
    move-wide v11, v9

    goto :goto_3

    :cond_2
    const-wide/16 v9, -0x1

    goto :goto_2

    .line 332
    :goto_3
    invoke-virtual {v1, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v9, 0x0

    move-object v7, p0

    .line 333
    :try_start_1
    invoke-virtual/range {v7 .. v12}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 334
    :try_start_2
    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->copyStream(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 335
    invoke-virtual {v7, p0}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_3

    .line 336
    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto :goto_6

    :cond_3
    :goto_4
    if-eqz v2, :cond_4

    :try_start_4
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_4
    move v2, v6

    move-object p0, v7

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_5

    .line 332
    :try_start_5
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object p0, v0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_5
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :goto_6
    if-eqz v2, :cond_6

    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v0

    move-object p1, v0

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_7
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 338
    :cond_7
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return-void

    .line 316
    :cond_8
    :try_start_9
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No .apk splits found inside "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 306
    :goto_8
    :try_start_a
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw p0
.end method
