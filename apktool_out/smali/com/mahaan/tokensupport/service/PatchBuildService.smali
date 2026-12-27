.class public Lcom/mahaan/tokensupport/service/PatchBuildService;
.super Landroid/app/Service;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;
    }
.end annotation


# static fields
.field public static final ACTION_BUILD_EVENT:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

.field public static final ACTION_CANCEL_ALL:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_CANCEL_ALL"

.field public static final ACTION_ENQUEUE_BUILD:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_ENQUEUE_BUILD"

.field public static final CHANNEL_ID:Ljava/lang/String; = "patch_builds"

.field private static final EXTRA_ALIGN_SO:Ljava/lang/String; = "align_so"

.field public static final EXTRA_APP_LABEL:Ljava/lang/String; = "app_label"

.field private static final EXTRA_BATCH_IS_LAST:Ljava/lang/String; = "batch_is_last"

.field private static final EXTRA_BATCH_KEY:Ljava/lang/String; = "batch_key"

.field private static final EXTRA_CUSTOM_ICON_PATH:Ljava/lang/String; = "custom_icon_path"

.field private static final EXTRA_DELETE_CUSTOM_ICON:Ljava/lang/String; = "delete_custom_icon"

.field private static final EXTRA_DISABLE_ADS:Ljava/lang/String; = "disable_ads"

.field private static final EXTRA_DISABLE_AUDIO:Ljava/lang/String; = "disable_audio"

.field private static final EXTRA_DISABLE_FLAG_SECURE:Ljava/lang/String; = "disable_flag_secure"

.field public static final EXTRA_DURATION_MS:Ljava/lang/String; = "duration_ms"

.field public static final EXTRA_ERROR:Ljava/lang/String; = "error"

.field private static final EXTRA_ESTIMATED_HOOKS:Ljava/lang/String; = "estimated_hooks"

.field public static final EXTRA_EVENT_TYPE:Ljava/lang/String; = "event_type"

.field private static final EXTRA_EXTRA_COLLISIONS:Ljava/lang/String; = "extra_collisions"

.field private static final EXTRA_HAS_PRE_DISC:Ljava/lang/String; = "has_pre_disc"

.field public static final EXTRA_HOOKS_COUNT:Ljava/lang/String; = "hooks_count"

.field private static final EXTRA_ICON_BADGE:Ljava/lang/String; = "icon_badge"

.field private static final EXTRA_ICON_BADGE_COLOR:Ljava/lang/String; = "icon_badge_color"

.field private static final EXTRA_ICON_BADGE_SHAPE:Ljava/lang/String; = "icon_badge_shape"

.field private static final EXTRA_ICON_TINT:Ljava/lang/String; = "icon_tint"

.field private static final EXTRA_INJECT_QUERY_ALL:Ljava/lang/String; = "inject_query_all"

.field private static final EXTRA_IS_TEMP_SRC:Ljava/lang/String; = "is_temp_src"

.field public static final EXTRA_JOB_ID:Ljava/lang/String; = "job_id"

.field private static final EXTRA_JOB_SEQ:Ljava/lang/String; = "job_seq"

.field private static final EXTRA_KEEP_ABI:Ljava/lang/String; = "keep_abi"

.field public static final EXTRA_LOG_LINE:Ljava/lang/String; = "log_line"

.field private static final EXTRA_MERGE_SPLITS:Ljava/lang/String; = "merge_splits"

.field public static final EXTRA_OUT_PATH:Ljava/lang/String; = "out_path"

.field private static final EXTRA_PATCH_TOKEN:Ljava/lang/String; = "patch_token"

.field private static final EXTRA_PRE_CONTRACTS:Ljava/lang/String; = "pre_contracts"

.field private static final EXTRA_PRE_SIGNIN:Ljava/lang/String; = "pre_signin"

.field private static final EXTRA_PRE_ZBN:Ljava/lang/String; = "pre_zbn"

.field public static final EXTRA_PROGRESS:Ljava/lang/String; = "progress"

.field private static final EXTRA_REWRITE_AUTHORITIES:Ljava/lang/String; = "rewrite_authorities"

.field private static final EXTRA_SHOW_PULL_TOAST:Ljava/lang/String; = "show_pull_toast"

.field public static final EXTRA_SOURCE_PKG:Ljava/lang/String; = "source_pkg"

.field private static final EXTRA_SOURCE_VERSION_CODE:Ljava/lang/String; = "source_version_code"

.field private static final EXTRA_SPLIT_PATHS:Ljava/lang/String; = "split_paths"

.field private static final EXTRA_SPOOF_ANDROID_ID:Ljava/lang/String; = "spoof_android_id"

.field private static final EXTRA_SPOOF_INSTALLER:Ljava/lang/String; = "spoof_installer"

.field private static final EXTRA_SPOOF_SEED:Ljava/lang/String; = "spoof_seed"

.field private static final EXTRA_SPOOF_SIGNATURE:Ljava/lang/String; = "spoof_signature"

.field private static final EXTRA_SRC_PATH:Ljava/lang/String; = "src_path"

.field private static final EXTRA_STRIP_DEEP_LINKS:Ljava/lang/String; = "strip_deep_links"

.field private static final EXTRA_TARGET_CLIENT_ID:Ljava/lang/String; = "target_client_id"

.field public static final EXTRA_TARGET_PKG:Ljava/lang/String; = "target_pkg"

.field private static final EXTRA_TEMP_CLEANUP_DIR:Ljava/lang/String; = "temp_cleanup_dir"

.field private static final EXTRA_TURBO_SIGN:Ljava/lang/String; = "turbo_sign"

.field public static final EXTRA_VERIFIED:Ljava/lang/String; = "verified"

.field public static final EXTRA_VERIFY_SUMMARY:Ljava/lang/String; = "verify_summary"

.field private static final EXTRA_VERSION_CODE:Ljava/lang/String; = "version_code"

.field private static final EXTRA_VERSION_NAME:Ljava/lang/String; = "version_name"

.field private static final JOB_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final LIVE_JOB_IDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOG_HISTORY:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAX_LOG_HISTORY:I = 0x50

.field private static final NOTIF_PROGRESS_ID:I = 0x7d1

.field public static final TYPE_CANCELLED:Ljava/lang/String; = "cancelled"

.field public static final TYPE_DONE:Ljava/lang/String; = "done"

.field public static final TYPE_ERROR:Ljava/lang/String; = "error"

.field public static final TYPE_LOG:Ljava/lang/String; = "log"

.field public static final TYPE_PROGRESS:Ljava/lang/String; = "progress"

.field private static volatile cancelRequested:Z

.field private static volatile cancelUpToSeq:J

.field private static volatile lastProgress:I

.field private static volatile lastStatusText:Ljava/lang/String;


# instance fields
.field private final activeJobs:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final batchCaches:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;",
            ">;"
        }
    .end annotation
.end field

.field private volatile lastStartId:I

.field private final queue:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 112
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 113
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LOG_HISTORY:Ljava/util/List;

    .line 115
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->JOB_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    .line 116
    sput-wide v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelUpToSeq:J

    const/4 v0, 0x0

    .line 117
    sput-boolean v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelRequested:Z

    .line 118
    sput v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastProgress:I

    .line 119
    const-string v0, ""

    sput-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStatusText:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 121
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->queue:Ljava/util/concurrent/ExecutorService;

    .line 122
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->activeJobs:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 123
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->batchCaches:Ljava/util/Map;

    .line 125
    iput v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStartId:I

    return-void
.end method

.method public static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->safeStr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Z
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->isJobCancelled(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$1000(Lcom/mahaan/tokensupport/service/PatchBuildService;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStartId:I

    return p0
.end method

.method public static synthetic access$1100(Ljava/lang/String;)I
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->extractFirstInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static synthetic access$1200(Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->appendHistoryLine(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$1300(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendLog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$1402(I)I
    .locals 0

    .line 43
    sput p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastProgress:I

    return p0
.end method

.method public static synthetic access$1500(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendProgress(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic access$1600(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;IZ)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/service/PatchBuildService;->updateProgressNotification(Ljava/lang/String;IZ)V

    return-void
.end method

.method public static synthetic access$200(Lcom/mahaan/tokensupport/service/PatchBuildService;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->cleanupJobFiles(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V

    return-void
.end method

.method public static synthetic access$300(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendCancelled(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$400(Lcom/mahaan/tokensupport/service/PatchBuildService;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->executeJob(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V

    return-void
.end method

.method public static synthetic access$500()Ljava/util/Set;
    .locals 1

    .line 43
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    return-object v0
.end method

.method public static synthetic access$600(Lcom/mahaan/tokensupport/service/PatchBuildService;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->activeJobs:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method public static synthetic access$700(Lcom/mahaan/tokensupport/service/PatchBuildService;)Ljava/util/Map;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->batchCaches:Ljava/util/Map;

    return-object p0
.end method

.method public static synthetic access$802(Z)Z
    .locals 0

    .line 43
    sput-boolean p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelRequested:Z

    return p0
.end method

.method public static synthetic access$900(Lcom/mahaan/tokensupport/service/PatchBuildService;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->stopForegroundCompat()V

    return-void
.end method

.method private static appendHistoryLine(Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 160
    :cond_0
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LOG_HISTORY:Ljava/util/List;

    monitor-enter v0

    .line 161
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0x50

    if-lt v1, v2, :cond_1

    const/4 v1, 0x0

    .line 162
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 164
    :cond_1
    :goto_0
    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    sput-object p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStatusText:Ljava/lang/String;

    return-void

    .line 165
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private buildProgressNotification(Ljava/lang/String;IZ)Landroid/app/Notification;
    .locals 5

    .line 727
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 728
    const-string v1, "watch_active"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/high16 v1, 0x30000000

    .line 729
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v1, 0xa

    const/high16 v3, 0xc000000

    .line 730
    invoke-static {p0, v1, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 732
    new-instance v1, Landroid/content/Intent;

    const-class v4, Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-direct {v1, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 733
    const-string v4, "com.mahaan.tokensupport.ACTION_CANCEL_ALL"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v4, 0xb

    .line 734
    invoke-static {p0, v4, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 736
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "patch_builds"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const p0, 0x7f010017

    .line 737
    invoke-virtual {v3, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v3, "Mahaan Patch Studio"

    .line 738
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 739
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/16 p1, 0x64

    .line 740
    invoke-virtual {p0, p1, p2, p3}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 741
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 742
    invoke-virtual {p0, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p1, Landroid/app/Notification$Action$Builder;

    const/4 p2, 0x0

    const-string p3, "Cancel Queue"

    invoke-direct {p1, p2, p3, v1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 744
    invoke-virtual {p1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    .line 743
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 745
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 746
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private static buildVerifySummary(Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;J)Ljava/lang/String;
    .locals 3

    .line 637
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigVerified:Z

    if-eqz v0, :cond_1

    .line 638
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV2:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV3:Z

    if-eqz v0, :cond_0

    const-string v0, "Signed v2+v3"

    goto :goto_0

    :cond_0
    const-string v0, "Signed OK"

    goto :goto_0

    .line 639
    :cond_1
    const-string v0, "Sig warning"

    .line 640
    :goto_0
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->manifestValid:Z

    if-eqz v1, :cond_2

    const-string v1, "Manifest OK"

    goto :goto_1

    :cond_2
    const-string v1, "Manifest warning"

    .line 641
    :goto_1
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->hasHookDex:Z

    if-eqz p0, :cond_3

    const-string p0, "Hook OK"

    goto :goto_2

    :cond_3
    const-string p0, "No hook"

    .line 642
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static cancelAll(Landroid/content/Context;)V
    .locals 2

    .line 146
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->JOB_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    sput-wide v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelUpToSeq:J

    const/4 v0, 0x1

    .line 147
    sput-boolean v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelRequested:Z

    if-eqz p0, :cond_0

    .line 149
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 150
    const-string v1, "com.mahaan.tokensupport.ACTION_CANCEL_ALL"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 152
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private cleanupJobFiles(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 609
    :cond_0
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->isTempSrc:Z

    if-eqz v0, :cond_1

    iget-object v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 610
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 611
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 613
    :cond_1
    iget-object v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->tempCleanupDir:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 614
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->tempCleanupDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->deleteDirRecursive(Ljava/io/File;)V

    .line 616
    :cond_2
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->deleteCustomIconAfter:Z

    if-eqz v0, :cond_3

    iget-object v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 617
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 618
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 620
    :cond_3
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchIsLast:Z

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    .line 621
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->batchCaches:Ljava/util/Map;

    iget-object p1, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_0
    return-void
.end method

.method private static deleteDirRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 626
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 627
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 628
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 630
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/mahaan/tokensupport/service/PatchBuildService;->deleteDirRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 633
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method public static enqueueBuild(Landroid/content/Context;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Ljava/lang/String;
    .locals 2

    .line 339
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->JOB_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    .line 340
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 341
    sput-boolean v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelRequested:Z

    .line 342
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->resetHistoryForFreshRun()V

    .line 344
    :cond_0
    iget-object v1, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 345
    invoke-virtual {p1, p0}, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->toIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 348
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 356
    iget-object p0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    return-object p0

    :catch_0
    move-exception p0

    .line 353
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    iget-object p1, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 354
    throw p0
.end method

.method private ensureChannel()V
    .locals 4

    .line 698
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 700
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "APK Patch & Clone Builds"

    const/4 v2, 0x2

    const-string v3, "patch_builds"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 702
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private executeJob(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    .line 438
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 439
    new-instance v6, Ljava/io/File;

    iget-object v0, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    invoke-direct {v6, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 440
    new-instance v9, Ljava/io/File;

    iget-object v0, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->outPath:Ljava/lang/String;

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 441
    iget-object v0, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move-object v0, v2

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 443
    :goto_0
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_1

    .line 444
    iget-object v0, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Source APK missing: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendError(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 447
    :cond_1
    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 448
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    .line 449
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 452
    :cond_2
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 453
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    :goto_1
    move-object v5, v4

    goto :goto_2

    :cond_3
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 454
    :cond_4
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    goto :goto_1

    .line 456
    :goto_2
    new-instance v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;

    invoke-direct {v10}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;-><init>()V

    .line 457
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    move-object v4, v2

    goto :goto_3

    :cond_5
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    :goto_3
    iput-object v4, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newPackageName:Ljava/lang/String;

    .line 458
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    move-object v4, v2

    goto :goto_4

    :cond_6
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    :goto_4
    iput-object v4, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newAppName:Ljava/lang/String;

    .line 459
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v4, v2

    goto :goto_5

    :cond_7
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionName:Ljava/lang/String;

    :goto_5
    iput-object v4, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newVersionName:Ljava/lang/String;

    .line 460
    iget v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionCode:I

    if-lez v4, :cond_8

    .line 461
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newVersionCode:Ljava/lang/Integer;

    .line 463
    :cond_8
    iget-boolean v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->injectQueryAll:Z

    iput-boolean v4, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->injectQueryAll:Z

    .line 464
    iget-boolean v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->alignSoStored:Z

    iput-boolean v4, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    .line 465
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_6

    :cond_9
    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    :goto_6
    iput-object v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepOnlyAbi:Ljava/lang/String;

    .line 466
    const-string v4, "arm64-v8a"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepArm64Only:Z

    .line 467
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->mergeSplitsToUniversal:Z

    iput-boolean v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->mergeSplitsToUniversalApk:Z

    .line 468
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->stripDeepLinks:Z

    iput-boolean v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->stripDeepLinks:Z

    .line 469
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->rewriteOwnedAuthorities:Z

    iput-boolean v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->rewriteOwnedAuthorities:Z

    .line 470
    iget-object v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->extraCollisionPrefixes:Ljava/util/Set;

    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->extraCollisionPrefixes:Ljava/util/ArrayList;

    invoke-interface {v2, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 471
    iget v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconTintColor:I

    iput v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconTintColor:I

    .line 472
    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeText:Ljava/lang/String;

    iput-object v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeText:Ljava/lang/String;

    .line 473
    iget v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeColor:I

    iput v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeColor:I

    .line 474
    iget v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeShape:I

    iput v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeShape:I

    .line 475
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->turboSignV2Only:Z

    iput-boolean v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->turboSignV2Only:Z

    .line 476
    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 477
    iget-object v2, v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->batchCaches:Ljava/util/Map;

    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    if-nez v2, :cond_a

    .line 479
    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    invoke-direct {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;-><init>()V

    .line 480
    iget-object v4, v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->batchCaches:Ljava/util/Map;

    iget-object v11, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    invoke-interface {v4, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 482
    :cond_a
    iput-object v2, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    :cond_b
    if-eqz v0, :cond_c

    .line 485
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_c

    .line 487
    :try_start_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->readBytes(Ljava/io/File;)[B

    move-result-object v0

    iput-object v0, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->customIconPng:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 492
    :catchall_0
    :cond_c
    iget-object v0, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->patchToken:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    .line 493
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->showPullToast:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->showPullToast:Z

    .line 494
    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetClientId:Ljava/lang/String;

    iput-object v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->targetClientId:Ljava/lang/String;

    .line 495
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofAndroidId:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    .line 496
    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSeed:Ljava/lang/String;

    iput-object v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSeed:Ljava/lang/String;

    .line 497
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAudioFocus:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    .line 498
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableFlagSecure:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    .line 499
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAds:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    .line 500
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofInstaller:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    .line 501
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSignature:Z

    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    .line 502
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->hasPreDiscoveredAuth:Z

    if-eqz v2, :cond_d

    const/4 v2, 0x1

    .line 503
    iput-boolean v2, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->skipDiscoveryScan:Z

    .line 504
    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredZbn:Ljava/util/ArrayList;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 505
    iget-object v0, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredSignIn:Ljava/util/ArrayList;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 506
    iget-object v0, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredContracts:Ljava/util/ArrayList;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_d
    const/16 v0, -0xa

    .line 509
    filled-new-array {v0}, [I

    move-result-object v4

    const/4 v11, 0x0

    .line 510
    filled-new-array {v11}, [I

    move-result-object v2

    .line 512
    new-instance v0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/service/PatchBuildService$2;-><init>(Lcom/mahaan/tokensupport/service/PatchBuildService;[ILcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;[ILjava/lang/String;)V

    move-object v12, v6

    move-object v6, v0

    move-object v0, v2

    move-object v2, v12

    move-object v12, v3

    move-object v13, v5

    .line 541
    :try_start_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 542
    iget-object v1, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->splitPaths:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v11

    :cond_e
    :goto_7
    if-ge v5, v4, :cond_f

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v5, v5, 0x1

    check-cast v14, Ljava/lang/String;

    if-eqz v14, :cond_e

    .line 543
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_e

    .line 544
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 545
    invoke-virtual {v15}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object/from16 v1, p0

    goto/16 :goto_b

    :catch_0
    move-object/from16 v1, p0

    move-object v4, v9

    goto/16 :goto_d

    :cond_f
    move-object/from16 v1, p0

    move-object v4, v9

    move-object v5, v10

    .line 548
    :try_start_2
    invoke-static/range {v1 .. v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuildBundle(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    .line 549
    iget-object v2, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    const-string v3, "Running APK X-Ray signature & manifest verifier..."

    invoke-direct {v1, v2, v3}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    invoke-static {v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->verifyBuiltApk(Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    move-result-object v2

    .line 551
    invoke-static {v1, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->trimOldOutputs(Landroid/content/Context;Ljava/io/File;)V

    .line 553
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v7

    .line 554
    aget v0, v0, v11

    if-lez v0, :cond_10

    goto :goto_8

    :cond_10
    iget v0, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->estimatedHooks:I

    .line 556
    :goto_8
    new-instance v3, Lcom/mahaan/tokensupport/data/BuildRecord;

    invoke-direct {v3}, Lcom/mahaan/tokensupport/data/BuildRecord;-><init>()V

    .line 557
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    .line 558
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->filePath:Ljava/lang/String;

    .line 559
    iget-object v7, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    iput-object v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    .line 560
    iget-object v7, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->packageName:Ljava/lang/String;

    if-eqz v7, :cond_11

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_11

    .line 561
    iget-object v7, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->packageName:Ljava/lang/String;

    goto :goto_9

    :catchall_2
    move-exception v0

    goto/16 :goto_b

    .line 562
    :cond_11
    iget-object v7, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_12

    iget-object v7, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    goto :goto_9

    :cond_12
    iget-object v7, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    :goto_9
    iput-object v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    .line 563
    iput-object v13, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    .line 564
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    iput-wide v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->sizeBytes:J

    .line 565
    iput v0, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    .line 566
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->isOk()Z

    move-result v7

    iput-boolean v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    .line 567
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iput-wide v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->createdMs:J

    .line 568
    iget-wide v7, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourceVersionCode:J

    iput-wide v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->sourceVersionCode:J

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-gtz v7, :cond_13

    .line 570
    iget-object v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    invoke-direct {v1, v7}, Lcom/mahaan/tokensupport/service/PatchBuildService;->resolveInstalledVersionCode(Ljava/lang/String;)J

    move-result-wide v7

    iput-wide v7, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->sourceVersionCode:J

    .line 572
    :cond_13
    invoke-static {v1, v3}, Lcom/mahaan/tokensupport/TokenVault;->recordBuild(Landroid/content/Context;Lcom/mahaan/tokensupport/data/BuildRecord;)V

    .line 574
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-static {v2, v7, v8}, Lcom/mahaan/tokensupport/service/PatchBuildService;->buildVerifySummary(Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;J)Ljava/lang/String;

    move-result-object v7

    .line 575
    iget-object v8, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Verified: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " in "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v10, 0x3e8

    div-long v10, v5, v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, "s"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v8, v9}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendLog(Ljava/lang/String;Ljava/lang/String;)V

    .line 577
    new-instance v8, Landroid/content/Intent;

    const-string v9, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-direct {v8, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 578
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 579
    const-string v9, "job_id"

    iget-object v10, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 580
    const-string v9, "event_type"

    const-string v10, "done"

    invoke-virtual {v8, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 581
    const-string v9, "out_path"

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 582
    const-string v9, "target_pkg"

    iget-object v10, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 583
    const-string v9, "source_pkg"

    iget-object v3, v3, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    invoke-virtual {v8, v9, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 584
    const-string v3, "app_label"

    invoke-virtual {v8, v3, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 585
    const-string v3, "verified"

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->isOk()Z

    move-result v9

    invoke-virtual {v8, v3, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 586
    const-string v3, "verify_summary"

    invoke-virtual {v8, v3, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 587
    const-string v3, "hooks_count"

    invoke-virtual {v8, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 588
    const-string v0, "duration_ms"

    invoke-virtual {v8, v0, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 589
    invoke-virtual {v1, v8}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 591
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->isOk()Z

    move-result v0

    invoke-direct {v1, v13, v4, v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->postFinishedNotification(Ljava/lang/String;Ljava/io/File;Z)V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 603
    :goto_a
    invoke-direct/range {p0 .. p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->cleanupJobFiles(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V

    goto :goto_e

    .line 598
    :goto_b
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_14

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :catchall_3
    move-exception v0

    goto :goto_f

    :cond_14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 599
    :goto_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ERROR: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->appendHistoryLine(Ljava/lang/String;)V

    .line 600
    iget-object v2, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendError(Ljava/lang/String;Ljava/lang/String;)V

    .line 601
    invoke-direct {v1, v13, v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->postFailedNotification(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a

    .line 593
    :catch_1
    :goto_d
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 594
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 596
    :cond_15
    iget-object v0, v12, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-direct {v1, v0, v13}, Lcom/mahaan/tokensupport/service/PatchBuildService;->sendCancelled(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_a

    :goto_e
    return-void

    .line 603
    :goto_f
    invoke-direct/range {p0 .. p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->cleanupJobFiles(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V

    .line 604
    throw v0
.end method

.method private static extractFirstInt(Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 648
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 649
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_0

    const/16 v4, 0x39

    if-gt v3, v4, :cond_0

    mul-int/lit8 v1, v1, 0xa

    add-int/lit8 v3, v3, -0x30

    add-int/2addr v3, v1

    const/4 v1, 0x1

    move v2, v1

    move v1, v3

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return v1
.end method

.method public static getLastProgress()I
    .locals 1

    .line 138
    sget v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastProgress:I

    return v0
.end method

.method public static getLastStatusText()Ljava/lang/String;
    .locals 1

    .line 142
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStatusText:Ljava/lang/String;

    return-object v0
.end method

.method public static getLiveJobIdsSnapshot()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 128
    new-instance v0, Ljava/util/LinkedHashSet;

    sget-object v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static getLogHistorySnapshot()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 132
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LOG_HISTORY:Ljava/util/List;

    monitor-enter v0

    .line 133
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 134
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static isJobCancelled(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Z
    .locals 4

    .line 360
    iget-wide v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_1

    sget-wide v2, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelUpToSeq:J

    cmp-long p0, v0, v2

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    sget-boolean p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelRequested:Z

    return p0
.end method

.method private postFailedNotification(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 784
    const-string v0, "Build failed: "

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    if-nez v1, :cond_0

    goto :goto_0

    .line 786
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x7fff

    and-long/2addr v2, v4

    long-to-int v2, v2

    add-int/lit16 v2, v2, 0xfa0

    .line 787
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "patch_builds"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const p0, 0x7f010017

    .line 788
    invoke-virtual {v3, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 789
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 790
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 791
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 792
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 793
    invoke-virtual {v1, v2, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private postFinishedNotification(Ljava/lang/String;Ljava/io/File;Z)V
    .locals 6

    .line 761
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 763
    :cond_0
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 764
    const-string v2, "out_file_wait"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 765
    const-string v2, "display_title"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x14000000

    .line 766
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 767
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x7fff

    and-long/2addr v2, v4

    long-to-int v2, v2

    add-int/lit16 v2, v2, 0xbb8

    const/high16 v3, 0xc000000

    .line 768
    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 770
    new-instance v3, Landroid/app/Notification$Builder;

    const-string v4, "patch_builds"

    invoke-direct {v3, p0, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const p0, 0x7f010017

    .line 771
    invoke-virtual {v3, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p3, :cond_1

    .line 772
    const-string p3, "Ready to install: "

    goto :goto_0

    :cond_1
    const-string p3, "Built with warnings: "

    :goto_0
    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 773
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " ("

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide p2

    invoke-static {p2, p3}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") \u2014 tap to install"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 774
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 775
    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 776
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 777
    invoke-virtual {v0, v2, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method

.method private static readBytes(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 799
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 800
    :try_start_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x2000

    .line 801
    :try_start_1
    new-array v1, v1, [B

    .line 803
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-ltz v2, :cond_0

    const/4 v3, 0x0

    .line 804
    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    .line 806
    :cond_0
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 807
    :try_start_2
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_1
    move-exception p0

    goto :goto_3

    .line 799
    :goto_1
    :try_start_3
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :goto_3
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method

.method private static resetHistoryForFreshRun()V
    .locals 2

    .line 170
    sget-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->LOG_HISTORY:Ljava/util/List;

    monitor-enter v0

    .line 171
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 172
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 173
    sput v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastProgress:I

    .line 174
    const-string v0, "Preparing APK build..."

    sput-object v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStatusText:Ljava/lang/String;

    return-void

    :catchall_0
    move-exception v1

    .line 172
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private resolveInstalledVersionCode(Ljava/lang/String;)J
    .locals 1

    if-eqz p1, :cond_3

    .line 812
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 814
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 816
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p1, v0, :cond_2

    invoke-static {p0}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/PackageInfo;)J

    move-result-wide p0

    return-wide p0

    :cond_2
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long p0, p0

    return-wide p0

    :catchall_0
    :cond_3
    :goto_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method private static safeStr(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    .line 823
    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private sendCancelled(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 688
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cancelled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    move-object v1, p2

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->appendHistoryLine(Ljava/lang/String;)V

    .line 689
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 690
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 691
    const-string v1, "job_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 692
    const-string p1, "event_type"

    const-string v1, "cancelled"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez p2, :cond_1

    .line 693
    const-string p2, ""

    :cond_1
    const-string p1, "app_label"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 694
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private sendError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 679
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 680
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 681
    const-string v1, "job_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 682
    const-string p1, "event_type"

    const-string v1, "error"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez p2, :cond_0

    .line 683
    const-string p2, "Build failed"

    :cond_0
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 684
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private sendLog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 661
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 662
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 663
    const-string v1, "job_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 664
    const-string p1, "event_type"

    const-string v1, "log"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 665
    const-string p1, "log_line"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 666
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private sendProgress(Ljava/lang/String;I)V
    .locals 2

    .line 670
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 671
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 672
    const-string v1, "job_id"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 673
    const-string p1, "event_type"

    const-string v1, "progress"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 674
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 675
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private startForegroundCompat(Landroid/app/Notification;)V
    .locals 2

    .line 707
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 708
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m(Lcom/mahaan/tokensupport/service/PatchBuildService;Landroid/app/Notification;)V

    return-void

    :cond_0
    const/16 v0, 0x7d1

    .line 710
    invoke-virtual {p0, v0, p1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private stopForegroundCompat()V
    .locals 1

    const/4 v0, 0x1

    .line 718
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private updateProgressNotification(Ljava/lang/String;IZ)V
    .locals 1

    .line 751
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    .line 753
    invoke-direct {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/service/PatchBuildService;->buildProgressNotification(Ljava/lang/String;IZ)Landroid/app/Notification;

    move-result-object p0

    const/16 p1, 0x7d1

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDestroy()V
    .locals 1

    .line 428
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->queue:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 429
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    .line 365
    iput p3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStartId:I

    const/4 p2, 0x2

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 366
    const-string v1, "com.mahaan.tokensupport.ACTION_CANCEL_ALL"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 367
    sget-object p1, Lcom/mahaan/tokensupport/service/PatchBuildService;->JOB_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    sput-wide v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelUpToSeq:J

    .line 368
    sput-boolean v0, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelRequested:Z

    .line 369
    const-string p1, "Cancelling builds..."

    sput-object p1, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastStatusText:Ljava/lang/String;

    .line 370
    const-string p1, "Cancelling build queue..."

    sget v1, Lcom/mahaan/tokensupport/service/PatchBuildService;->lastProgress:I

    invoke-direct {p0, p1, v1, v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->updateProgressNotification(Ljava/lang/String;IZ)V

    .line 371
    iget-object p1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->activeJobs:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    if-gtz p1, :cond_0

    .line 372
    sget-object p1, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 373
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->stopForegroundCompat()V

    .line 374
    invoke-virtual {p0, p3}, Landroid/app/Service;->stopSelf(I)V

    :cond_0
    return p2

    .line 380
    :cond_1
    :try_start_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->ensureChannel()V

    .line 381
    const-string v1, "Preparing APK build..."

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->buildProgressNotification(Ljava/lang/String;IZ)Landroid/app/Notification;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->startForegroundCompat(Landroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    if-eqz p1, :cond_3

    .line 385
    const-string v0, "com.mahaan.tokensupport.ACTION_ENQUEUE_BUILD"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 386
    invoke-static {p1}, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->fromIntent(Landroid/content/Intent;)Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    move-result-object p1

    .line 387
    iget-wide v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-gtz p3, :cond_2

    .line 388
    sget-object p3, Lcom/mahaan/tokensupport/service/PatchBuildService;->JOB_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    .line 390
    :cond_2
    sget-object p3, Lcom/mahaan/tokensupport/service/PatchBuildService;->LIVE_JOB_IDS:Ljava/util/Set;

    iget-object v0, p1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-interface {p3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 391
    iget-object p3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->activeJobs:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 392
    iget-object p3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->queue:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;

    invoke-direct {v0, p0, p1}, Lcom/mahaan/tokensupport/service/PatchBuildService$1;-><init>(Lcom/mahaan/tokensupport/service/PatchBuildService;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 413
    :cond_3
    iget-object p1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService;->activeJobs:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    if-gtz p1, :cond_4

    .line 414
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->stopForegroundCompat()V

    .line 415
    invoke-virtual {p0, p3}, Landroid/app/Service;->stopSelf(I)V

    :cond_4
    :goto_0
    return p2
.end method

.method public onTimeout(II)V
    .locals 0

    .line 422
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->stopForegroundCompat()V

    .line 423
    invoke-virtual {p0, p1}, Landroid/app/Service;->stopSelf(I)V

    return-void
.end method
