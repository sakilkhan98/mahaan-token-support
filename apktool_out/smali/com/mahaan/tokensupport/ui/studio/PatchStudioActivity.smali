.class public Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;
    }
.end annotation


# static fields
.field private static final BADGE_SWATCHES:[I

.field public static final EXTRA_DISPLAY_TITLE:Ljava/lang/String; = "display_title"

.field public static final EXTRA_IS_SPLIT:Ljava/lang/String; = "is_split"

.field public static final EXTRA_OUT_FILE_WAIT:Ljava/lang/String; = "out_file_wait"

.field public static final EXTRA_PRESET_APP_LABEL:Ljava/lang/String; = "preset_app_label"

.field public static final EXTRA_PRESET_TARGET_PKG:Ljava/lang/String; = "preset_target_pkg"

.field public static final EXTRA_QUICK_CLONE:Ljava/lang/String; = "quick_clone"

.field public static final EXTRA_SPLIT_PATHS:Ljava/lang/String; = "split_paths"

.field public static final EXTRA_SRC_PATH:Ljava/lang/String; = "src_path"

.field public static final EXTRA_SRC_URI:Ljava/lang/String; = "src_uri"

.field public static final EXTRA_WATCH_ACTIVE:Ljava/lang/String; = "watch_active"

.field private static final PREF_ALIGN_SO:Ljava/lang/String; = "patch_pref_align_so"

.field private static final PREF_ANDROID_ID:Ljava/lang/String; = "patch_pref_android_id"

.field private static final PREF_AUDIO:Ljava/lang/String; = "patch_pref_audio"

.field private static final PREF_FIX_COLLISIONS:Ljava/lang/String; = "studio_fix_collisions"

.field private static final PREF_FLAG_SECURE:Ljava/lang/String; = "patch_pref_flag_secure"

.field private static final PREF_MERGE_SPLITS:Ljava/lang/String; = "patch_pref_merge_splits"

.field private static final PREF_NO_ADS:Ljava/lang/String; = "patch_pref_no_ads"

.field private static final PREF_PATCH_TOKEN:Ljava/lang/String; = "studio_patch_token"

.field private static final PREF_PULL_TOAST:Ljava/lang/String; = "studio_pull_toast"

.field private static final PREF_QUERY_ALL:Ljava/lang/String; = "patch_pref_query_all"

.field private static final PREF_SHRINK_ABI:Ljava/lang/String; = "patch_pref_arm64"

.field private static final PREF_SPOOF_INSTALLER:Ljava/lang/String; = "patch_pref_spoof_installer"

.field private static final PREF_SPOOF_SIGNATURE:Ljava/lang/String; = "patch_pref_spoof_sig"

.field private static final PREF_STRIP_DEEPLINKS:Ljava/lang/String; = "studio_strip_deeplinks"

.field private static final PREF_TURBO_SIGN:Ljava/lang/String; = "studio_turbo_sign_v2"

.field private static final REQ_NOTIF_PERM:I = 0x1008

.field private static final REQ_PICK_ICON:I = 0x1005

.field private static final REQ_SAVE_BUILT:I = 0x1006

.field private static final REQ_UNINSTALL_THEN_INSTALL:I = 0x1007

.field private static final TINT_SWATCHES:[I


# instance fields
.field private final activeJobIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private badgeInput:Landroid/widget/EditText;

.field private badgeShapeRow:Landroid/widget/LinearLayout;

.field private badgeSwatchRow:Landroid/widget/LinearLayout;

.field private baseDrawable:Landroid/graphics/drawable/Drawable;

.field private batchCount:I

.field private batchEstTv:Landroid/widget/TextView;

.field private batchRow:Landroid/widget/LinearLayout;

.field private bodyColumn:Landroid/widget/LinearLayout;

.field private buildBtn:Landroid/widget/TextView;

.field private final builtCardsByPkg:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;",
            ">;"
        }
    .end annotation
.end field

.field private bumpFreeIdChip:Landroid/widget/TextView;

.field private canMergeSplits:Z

.field private clientIdInput:Landroid/widget/EditText;

.field private cloneNowBtn:Landroid/widget/TextView;

.field private cloneTab:Landroid/widget/TextView;

.field private completedListBox:Landroid/widget/LinearLayout;

.field private conflictTv:Landroid/widget/TextView;

.field private currentOrigPkg:Ljava/lang/String;

.field private currentSpoofSeed:Ljava/lang/String;

.field private customIconBmp:Landroid/graphics/Bitmap;

.field private displayTitle:Ljava/lang/String;

.field private expressBtn:Landroid/widget/TextView;

.field private headerBar:Landroid/widget/LinearLayout;

.field private headerSubTv:Landroid/widget/TextView;

.field private headerTitleTv:Landroid/widget/TextView;

.field private inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

.field private isCloneMode:Z

.field private isSplitApk:Z

.field private latestOutFile:Ljava/io/File;

.field private latestOutPkg:Ljava/lang/String;

.field private liveBanner:Landroid/widget/LinearLayout;

.field private liveBannerBar:Landroid/widget/ProgressBar;

.field private liveBannerSub:Landroid/widget/TextView;

.field private liveBannerTitle:Landroid/widget/TextView;

.field private liveCancelBtn:Landroid/widget/TextView;

.field private liveInstallBtn:Landroid/widget/TextView;

.field private liveNotifBtn:Landroid/widget/TextView;

.field private final logBuffer:Ljava/lang/StringBuilder;

.field private logScroll:Landroid/widget/ScrollView;

.field private logTv:Landroid/widget/TextView;

.field private mainScroll:Landroid/widget/ScrollView;

.field private nameInput:Landroid/widget/EditText;

.field private outputCard:Landroid/widget/LinearLayout;

.field private pendingSaveFile:Ljava/io/File;

.field private pendingUninstallFile:Ljava/io/File;

.field private pendingUninstallPkg:Ljava/lang/String;

.field private pkgInput:Landroid/widget/EditText;

.field private presetAppLabel:Ljava/lang/String;

.field private presetTargetPkg:Ljava/lang/String;

.field private previewIconIv:Landroid/widget/ImageView;

.field private previewMetaTv:Landroid/widget/TextView;

.field private previewNameTv:Landroid/widget/TextView;

.field private previewPkgTv:Landroid/widget/TextView;

.field private profileBadgeTv:Landroid/widget/TextView;

.field private progressBar:Landroid/widget/ProgressBar;

.field private quickCloneStart:Z

.field private receiversRegistered:Z

.field private recipeRow:Landroid/widget/LinearLayout;

.field private replaceTab:Landroid/widget/TextView;

.field private rootLayout:Landroid/widget/LinearLayout;

.field private selectedBadgeColor:I

.field private selectedBadgeShape:I

.field private selectedTint:I

.field private final splitApkPaths:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private srcApkFile:Ljava/io/File;

.field private srcIsTempFile:Z

.field private statusTv:Landroid/widget/TextView;

.field private final studioReceiver:Landroid/content/BroadcastReceiver;

.field private summaryDiffTv:Landroid/widget/TextView;

.field private swAlignSo:Landroid/widget/Switch;

.field private swAndroidId:Landroid/widget/Switch;

.field private swAudio:Landroid/widget/Switch;

.field private swDeepLinks:Landroid/widget/Switch;

.field private swFixCollisions:Landroid/widget/Switch;

.field private swFlagSecure:Landroid/widget/Switch;

.field private swMergeSplits:Landroid/widget/Switch;

.field private swNoAds:Landroid/widget/Switch;

.field private swPatchToken:Landroid/widget/Switch;

.field private swPullToast:Landroid/widget/Switch;

.field private swQueryAll:Landroid/widget/Switch;

.field private swShrinkAbi:Landroid/widget/Switch;

.field private swSpoofInstaller:Landroid/widget/Switch;

.field private swSpoofSignature:Landroid/widget/Switch;

.field private swTurboSign:Landroid/widget/Switch;

.field private swatchRow:Landroid/widget/LinearLayout;

.field private tempBundleCleanupDir:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private verCodeInput:Landroid/widget/EditText;

.field private verNameInput:Landroid/widget/EditText;

.field private xrayAuthStackTv:Landroid/widget/TextView;

.field private xrayDetailBox:Landroid/widget/LinearLayout;

.field private xrayToggleTv:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    .line 114
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->TINT_SWATCHES:[I

    const/4 v0, 0x6

    .line 117
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->BADGE_SWATCHES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        -0x83b201
        -0xe95cb6
        -0xfd7b39
        -0x2688fa
        -0x23d9da
        -0x24d889
    .end array-data

    :array_1
    .array-data 4
        -0x83b201
        -0xe95cb6
        -0xfd7b39
        -0x2688fa
        -0x23d9da
        -0xeee7d9
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    .line 80
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 121
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->ui:Landroid/os/Handler;

    .line 122
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    .line 127
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    const/4 v1, 0x0

    .line 128
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcIsTempFile:Z

    .line 129
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    .line 130
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->quickCloneStart:Z

    .line 131
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    .line 132
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetAppLabel:Ljava/lang/String;

    .line 133
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    .line 138
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    .line 139
    iput v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    const v2, -0x83b201

    .line 140
    iput v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    .line 141
    iput v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    const/4 v2, 0x1

    .line 142
    iput v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    .line 143
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    .line 144
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentOrigPkg:Ljava/lang/String;

    .line 147
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    .line 150
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 210
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->canMergeSplits:Z

    .line 220
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->builtCardsByPkg:Ljava/util/Map;

    .line 231
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->receiversRegistered:Z

    .line 233
    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->studioReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static synthetic access$000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/content/Intent;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->handleBuildEvent(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/content/Intent;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->handleInstallEvent(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic access$1002(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$1100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static synthetic access$1202(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    return p1
.end method

.method public static synthetic access$1302(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcIsTempFile:Z

    return p1
.end method

.method public static synthetic access$1400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->beginInspectSource()V

    return-void
.end method

.method public static synthetic access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method public static synthetic access$1600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    return-object p0
.end method

.method public static synthetic access$1602(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    return-object p1
.end method

.method public static synthetic access$1702(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->baseDrawable:Landroid/graphics/drawable/Drawable;

    return-object p1
.end method

.method public static synthetic access$1800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->renderFullStudio()V

    return-void
.end method

.method public static synthetic access$1900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->startBackgroundDeepXray(Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    return-void
.end method

.method public static synthetic access$200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZI)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->checkPendingUninstallRetry(ZI)V

    return-void
.end method

.method public static synthetic access$2000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewMetaTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$2100(Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Z)Ljava/lang/String;
    .locals 0

    .line 80
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->formatPreviewMeta(Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$2200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayAuthStackTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$2300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$2400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildOutputCardOnly()V

    return-void
.end method

.method public static synthetic access$2500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$2600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct/range {p0 .. p5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendCompletedOutputCard(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic access$2700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$2800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayToggleTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$2900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/Set;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/io/File;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    return-object p0
.end method

.method public static synthetic access$3000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->setModeUi(ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$3100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;I)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->enqueueCurrentBuild(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic access$3200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->promptSaveRecipe()V

    return-void
.end method

.method public static synthetic access$3300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->applyRecipe(Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    return-void
.end method

.method public static synthetic access$3400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Lcom/mahaan/tokensupport/data/CloneRecipe;
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->captureRecipeFromUi(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/CloneRecipe;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$3500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshRecipesBar()V

    return-void
.end method

.method public static synthetic access$3600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method public static synthetic access$3800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->profileBadgeTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$3900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    return p0
.end method

.method public static synthetic access$3902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    return p1
.end method

.method public static synthetic access$400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$4000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/Set;
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->collectBuiltApkPkgs()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$402(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$4100(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;
    .locals 0

    .line 80
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpNextFreePkg(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$4200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    return-object p0
.end method

.method public static synthetic access$4300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    return-object p0
.end method

.method public static synthetic access$4400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateModeButtons()V

    return-void
.end method

.method public static synthetic access$4500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildDiffSummary()V

    return-void
.end method

.method public static synthetic access$4600(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpTitleLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$4700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewPkgTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$4800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewNameTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$4900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateConflictLabel(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->triggerInstallForOutput(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$5000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshPreviewIcon()V

    return-void
.end method

.method public static synthetic access$5102(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I
    .locals 0

    .line 80
    iput p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    return p1
.end method

.method public static synthetic access$5202(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I
    .locals 0

    .line 80
    iput p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    return p1
.end method

.method public static synthetic access$5302(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I
    .locals 0

    .line 80
    iput p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    return p1
.end method

.method public static synthetic access$5402(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    return-object p1
.end method

.method public static synthetic access$5500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    return-object p0
.end method

.method public static synthetic access$5600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildSwatchRow()V

    return-void
.end method

.method public static synthetic access$5700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeSwatchRow()V

    return-void
.end method

.method public static synthetic access$5800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeShapeRow()V

    return-void
.end method

.method public static synthetic access$5900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$5902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->openAppNotificationSettings()V

    return-void
.end method

.method public static synthetic access$6000()Ljava/lang/String;
    .locals 1

    .line 80
    invoke-static {}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->newSeed()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic access$6100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dispatchQueuedJobs(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic access$6200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$6300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->outputCard:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$6400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->mainScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method public static synthetic access$6502(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingSaveFile:Ljava/io/File;

    return-object p1
.end method

.method public static synthetic access$6600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->shareBuiltApk(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic access$6702(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$6802(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    return-object p1
.end method

.method public static synthetic access$6900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->assignGmailAndOpen(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$7102(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I
    .locals 0

    .line 80
    iput p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    return p1
.end method

.method public static synthetic access$7200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->renderBatchChips(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public static synthetic access$7300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$7400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchEstTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$7500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/ScrollView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method public static synthetic access$7600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    return-object p1
.end method

.method private appendCompletedOutputCard(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 15

    move-object/from16 v6, p1

    .line 2051
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->outputCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_f

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->completedListBox:Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    goto/16 :goto_a

    :cond_0
    const/4 v7, 0x0

    .line 2052
    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 2054
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 2055
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2056
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xc

    .line 2057
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v8, v2, v4, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 2058
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v13, 0x4

    .line 2060
    invoke-direct {p0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-virtual {v10, v7, v1, v7, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2062
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2063
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2064
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2065
    invoke-virtual {v8, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_1

    .line 2067
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    move-object/from16 v2, p3

    goto :goto_0

    :cond_1
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 2068
    :goto_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/high16 v3, 0x41580000    # 13.5f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    move-object v14, v2

    .line 2069
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v7, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_2

    .line 2072
    const-string v2, "Verified \u2713"

    goto :goto_1

    :cond_2
    const-string v2, "Warning"

    :goto_1
    if-eqz p4, :cond_3

    .line 2073
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    goto :goto_2

    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v3

    :goto_2
    if-eqz p4, :cond_4

    .line 2074
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    goto :goto_3

    :cond_4
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    .line 2070
    :goto_3
    invoke-static {p0, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2076
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 2077
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    move-object/from16 v2, p2

    move-object v1, v8

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-object v8, v2

    goto :goto_4

    :cond_5
    move-object v1, v8

    move-object/from16 v8, p2

    .line 2079
    :goto_4
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    move-object/from16 v2, p5

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2081
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 2082
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {v2, v8}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 2083
    invoke-static {p0, v8}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    move v2, v9

    goto :goto_5

    :cond_6
    move v2, v7

    .line 2085
    :goto_5
    invoke-static/range {p0 .. p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 2086
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 2087
    iget-object v4, v3, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    move-object v12, v4

    goto :goto_6

    :cond_7
    move-object v12, v8

    :goto_6
    if-nez v2, :cond_9

    if-eqz v3, :cond_8

    goto :goto_7

    :cond_8
    move v9, v7

    :cond_9
    :goto_7
    if-eqz v3, :cond_a

    .line 2089
    iget-boolean v2, v3, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->samePackage:Z

    if-nez v2, :cond_a

    .line 2090
    iget-object v2, v3, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->reason:Ljava/lang/String;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    :cond_a
    if-eqz v9, :cond_b

    .line 2094
    const-string v2, "Uninstall & Install"

    goto :goto_8

    :cond_b
    const-string v2, "Install Build"

    :goto_8
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v3

    .line 2093
    invoke-static {p0, v1, v2, v3, v11}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 2095
    const-string v3, "Uninstall Existing & Install"

    .line 2096
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    .line 2095
    invoke-static {p0, v1, v3, v4, v11}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x8

    if-eqz v9, :cond_c

    move v5, v7

    goto :goto_9

    :cond_c
    move v5, v4

    .line 2097
    :goto_9
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2099
    const-string v5, "\u2713 Installed \u00b7 Assign Gmail & Open \u2192"

    .line 2100
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v9

    .line 2099
    invoke-static {p0, v1, v5, v9, v11}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 2101
    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 2103
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2104
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2105
    invoke-direct {p0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v9

    invoke-virtual {v4, v7, v9, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 2106
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2108
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v9

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v11

    const-string v13, "Save As"

    invoke-static {p0, v4, v13, v9, v11}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    new-instance v11, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;

    invoke-direct {v11, p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V

    .line 2109
    invoke-virtual {v9, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2125
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v9

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v11

    const-string v13, "Share"

    invoke-static {p0, v4, v13, v9, v11}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v9

    new-instance v11, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$38;

    invoke-direct {v11, p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$38;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V

    .line 2126
    invoke-virtual {v9, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2132
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v11, ".apks"

    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_d

    .line 2133
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v9

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v11

    const-string v13, "Sys Install"

    invoke-static {p0, v4, v13, v9, v11}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    new-instance v9, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;

    invoke-direct {v9, p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V

    .line 2134
    invoke-virtual {v4, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2142
    :cond_d
    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$40;

    invoke-direct {v4, p0, v6, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$40;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2148
    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;

    invoke-direct {v4, p0, v12, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2156
    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;

    invoke-direct {v4, p0, v8, v14}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2163
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_e

    .line 2164
    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;

    const/4 v9, 0x0

    invoke-direct {v4, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;)V

    .line 2165
    iput-object v6, v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->file:Ljava/io/File;

    .line 2166
    iput-object v8, v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->pkg:Ljava/lang/String;

    .line 2167
    iput-object v14, v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->label:Ljava/lang/String;

    .line 2168
    iput-object v2, v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->primaryBtn:Landroid/widget/TextView;

    .line 2169
    iput-object v3, v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->secondaryForceBtn:Landroid/widget/TextView;

    .line 2170
    iput-object v5, v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->assignOpenBtn:Landroid/widget/TextView;

    .line 2171
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->builtCardsByPkg:Ljava/util/Map;

    invoke-interface {v2, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2173
    :cond_e
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->completedListBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, v7, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_f
    :goto_a
    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 2714
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2715
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x1f40

    if-le v0, v1, :cond_1

    .line 2716
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    add-int/lit16 v1, v1, -0xfa0

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 2718
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    const-string v1, "\u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 2719
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2720
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_2

    .line 2721
    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$51;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$51;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private applyBarStyle()V
    .locals 2

    .line 2785
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2786
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2788
    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/WindowInsetsController;)V

    .line 2789
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x10

    .line 2790
    :goto_0
    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/WindowInsetsController;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method private applyRecipe(Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    .locals 2

    .line 2584
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPatchToken:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2585
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPullToast:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2586
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swQueryAll:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2587
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swShrinkAbi:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2588
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAndroidId:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2589
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAudio:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2590
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFlagSecure:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2591
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swNoAds:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2592
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAlignSo:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2593
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofInstaller:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2594
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofSignature:Landroid/widget/Switch;

    if-eqz v0, :cond_0

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2595
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swTurboSign:Landroid/widget/Switch;

    if-eqz v0, :cond_1

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2596
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swDeepLinks:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2597
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setChecked(Z)V

    .line 2598
    iget v0, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    iput v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    .line 2599
    iget v0, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const v0, -0x83b201

    .line 2600
    :goto_0
    iput v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    .line 2601
    iget v0, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    iput v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    .line 2602
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    iget-object p1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2603
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildSwatchRow()V

    .line 2604
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeSwatchRow()V

    .line 2605
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeShapeRow()V

    .line 2606
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshPreviewIcon()V

    .line 2607
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildDiffSummary()V

    return-void
.end method

.method private applyWindowInsets()V
    .locals 2

    .line 2799
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    return-void
.end method

.method private areNotificationsBlocked()Z
    .locals 2

    const/4 v0, 0x0

    .line 608
    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 609
    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    :cond_0
    return v0
.end method

.method private assignGmailAndOpen(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    if-eqz p1, :cond_8

    .line 2269
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 2270
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    .line 2271
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2272
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/AppScanner;->resolveLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 2273
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 2277
    :cond_1
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v2, 0x0

    .line 2278
    invoke-virtual {v1, v2, v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    .line 2279
    :cond_3
    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    .line 2280
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackagesBoundToAccount(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    .line 2286
    :goto_1
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_5

    .line 2288
    const-string v2, "Suggested unbound Gmail: "

    const-string v3, " (or pick manually below)"

    .line 0
    invoke-static {v2, v1, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2
    move-object v3, v2

    goto :goto_3

    .line 2289
    :cond_5
    const-string v2, "Bind a Gmail account and open "

    const-string v3, " right away"

    .line 0
    invoke-static {v2, p2, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    .line 2290
    :goto_3
    const-string v2, "Assign Gmail for "

    .line 0
    invoke-static {v2, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_6

    .line 2295
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_6

    move-object v5, v0

    goto :goto_5

    :cond_6
    if-eqz v1, :cond_7

    :goto_4
    move-object v5, v1

    goto :goto_5

    :cond_7
    const-string v1, ""

    goto :goto_4

    :goto_5
    new-instance v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;

    invoke-direct {v7, p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V

    const/4 v4, 0x1

    move-object v1, p0

    .line 2290
    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    :cond_8
    :goto_6
    return-void
.end method

.method private beginInspectSource()V
    .locals 3

    .line 688
    const-string v0, "Inspecting APK manifest, certificates & icons..."

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLoadingState(Ljava/lang/String;)V

    .line 689
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    .line 690
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V

    const-string p0, "mahaan-studio-inspect"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 732
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private buildExpressBarCard(Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    .line 1078
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1079
    const-string v1, "1-TAP EXPRESS ACTIONS"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1080
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1081
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1082
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1084
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v0

    const-string v3, "1-Tap Fix App"

    const/4 v4, -0x1

    invoke-static {p0, v1, v3, v0, v4}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->expressBtn:Landroid/widget/TextView;

    .line 1085
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1086
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->expressBtn:Landroid/widget/TextView;

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xb

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v11

    invoke-virtual {v0, v7, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1087
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->expressBtn:Landroid/widget/TextView;

    new-instance v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$12;

    invoke-direct {v7, p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$12;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1100
    const-string v0, "+1 Clone Now"

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v7

    invoke-static {p0, v1, v0, v7, v4}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneNowBtn:Landroid/widget/TextView;

    .line 1101
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0x8

    .line 1102
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1103
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneNowBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1104
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneNowBtn:Landroid/widget/TextView;

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1105
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneNowBtn:Landroid/widget/TextView;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private buildLiveBanner()V
    .locals 13

    .line 543
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 544
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 545
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 546
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 547
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 549
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    const/4 v8, 0x2

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v5, v7, v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 550
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 551
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 553
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 554
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 555
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 556
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 558
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 560
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v11

    const/4 v12, 0x1

    const-string v9, "Patching APK..."

    const/high16 v10, 0x41500000    # 13.0f

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    .line 562
    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v11

    const/4 v12, 0x0

    const-string v9, "Running in background..."

    const/high16 v10, 0x41300000    # 11.0f

    invoke-static/range {v7 .. v12}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    .line 563
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 564
    invoke-virtual {v0, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 566
    const-string p0, "Install Now"

    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v1

    invoke-static {v7, v0, p0, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    .line 567
    invoke-virtual {p0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 568
    iget-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;

    invoke-direct {v1, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 577
    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result p0

    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v1

    const-string v5, "Allow Notifs"

    invoke-static {v7, v0, v5, p0, v1}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveNotifBtn:Landroid/widget/TextView;

    .line 578
    invoke-virtual {p0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 579
    iget-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveNotifBtn:Landroid/widget/TextView;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$5;

    invoke-direct {v1, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$5;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 586
    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result p0

    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v1

    const-string v5, "Cancel"

    invoke-static {v7, v0, v5, p0, v1}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    .line 587
    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$6;

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$6;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 597
    new-instance p0, Landroid/widget/ProgressBar;

    const/4 v0, 0x0

    const v1, 0x1010078

    invoke-direct {p0, v7, v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    const/16 v0, 0x64

    .line 598
    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 599
    iget-object p0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 600
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x6

    .line 602
    invoke-direct {v7, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v0

    invoke-virtual {p0, v2, v0, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 603
    iget-object v0, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    iget-object v1, v7, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildModeAndStylerCard(Ljava/lang/String;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    .line 1221
    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1222
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 1223
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 1224
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1225
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1226
    const-string v3, "CLONE IDENTITY & ICON STYLER"

    invoke-static {v0, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1227
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1229
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    .line 1228
    const-string v5, "Saved Profile \u2713 (Reset)"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->profileBadgeTv:Landroid/widget/TextView;

    const/16 v12, 0x8

    .line 1230
    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 1231
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->profileBadgeTv:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;

    invoke-direct {v3, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1241
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1242
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1243
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v8, v8, v8, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1244
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1246
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    .line 1247
    const-string v4, "Fix Same App"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1248
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1249
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    const/16 v13, 0xa

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v5, v14, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1250
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    const/4 v5, 0x2

    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1251
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1252
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v15, 0x5

    .line 1253
    invoke-direct {v0, v15}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v10

    invoke-virtual {v3, v8, v8, v10, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1254
    iget-object v10, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    invoke-virtual {v2, v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1256
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    .line 1257
    const-string v10, "Make +1 Clone"

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1258
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1259
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v13

    invoke-virtual {v3, v4, v10, v15, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1260
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    invoke-virtual {v3, v5, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1261
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1262
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v8, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v4, 0x5

    .line 1263
    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v5, v8, v8, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1264
    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1266
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$18;

    invoke-direct {v3, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$18;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1272
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;

    invoke-direct {v3, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1279
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const-string v2, "Package Name"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1280
    const-string v2, "in.mohalla.sharechat2"

    invoke-direct {v0, v2, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    .line 1281
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1283
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1284
    invoke-virtual {v2, v8}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 1285
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1286
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v9, 0x6

    .line 1287
    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v8, v8, v8, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1288
    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1289
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1291
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Same Pkg"

    invoke-static {v0, v3, v5, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$20;

    invoke-direct {v4, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$20;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1292
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1298
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "+1 Clone"

    invoke-static {v0, v3, v5, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$21;

    invoke-direct {v4, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$21;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1299
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1305
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Sticker"

    invoke-static {v0, v3, v5, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 1306
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1317
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Random"

    invoke-static {v0, v3, v5, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;

    invoke-direct {v3, v0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V

    .line 1318
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1331
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const-string v2, "App Name (optional)"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1332
    const-string v2, "Leave empty to keep original"

    const-string v10, ""

    invoke-direct {v0, v2, v10}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    .line 1333
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1335
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, ""

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    .line 1337
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v3

    .line 1336
    const-string v4, "Use Free Clone ID (+1)"

    invoke-static {v0, v1, v4, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpFreeIdChip:Landroid/widget/TextView;

    .line 1338
    invoke-virtual {v2, v12}, Landroid/view/View;->setVisibility(I)V

    .line 1339
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpFreeIdChip:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$24;

    invoke-direct {v3, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$24;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1346
    new-instance v13, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$25;

    invoke-direct {v13, v0, v6, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$25;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 1360
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1361
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1363
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->divider(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/view/View;

    .line 1364
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const-string v2, "Icon Tint & Badge Stamp"

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1366
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swatchRow:Landroid/widget/LinearLayout;

    .line 1367
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1368
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swatchRow:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1369
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swatchRow:Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v8, v4, v8, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 1370
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swatchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1371
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildSwatchRow()V

    .line 1373
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1374
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1375
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1376
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1378
    const-string v3, "Badge (e.g. +1, VIP)"

    invoke-direct {v0, v3, v10}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v3

    iput-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    .line 1379
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v8, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1380
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1381
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1383
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Photo"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$26;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$26;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 1384
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1397
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Reset"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$27;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$27;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 1398
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1414
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "Badge Pill Color & Shape"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1415
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeSwatchRow:Landroid/widget/LinearLayout;

    .line 1416
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1417
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeSwatchRow:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1418
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeSwatchRow:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v8, v4, v8, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 1419
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeSwatchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1420
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeSwatchRow()V

    .line 1422
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeShapeRow:Landroid/widget/LinearLayout;

    .line 1423
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1424
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeShapeRow:Landroid/widget/LinearLayout;

    const/16 v4, 0x10

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1425
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeShapeRow:Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v8, v8, v8, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1426
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeShapeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1427
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeShapeRow()V

    .line 1429
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1430
    invoke-virtual {v2, v8}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 1431
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1432
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1433
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v4, v8, v3, v8, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 1434
    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1435
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1436
    const-string v1, "TEST"

    const-string v2, "MAIN"

    const-string v3, "2"

    const-string v5, "3"

    const-string v6, "VIP"

    filled-new-array {v3, v5, v6, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    :goto_0
    if-ge v8, v2, :cond_0

    aget-object v3, v1, v8

    .line 1437
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    invoke-static {v0, v4, v3, v5, v6}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$28;

    invoke-direct {v6, v0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$28;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V

    .line 1438
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private buildOptionsCard(Landroid/content/SharedPreferences;)V
    .locals 14

    .line 1448
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1449
    const-string v2, "PATCH & ISOLATION OPTIONS"

    invoke-static {p0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1451
    sget-object v2, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v7, 0x0

    if-eqz v2, :cond_0

    array-length v3, v2

    if-lez v3, :cond_0

    .line 1452
    aget-object v2, v2, v7

    :goto_0
    move-object v8, v2

    goto :goto_1

    :cond_0
    const-string v2, "arm64-v8a"

    goto :goto_0

    .line 1453
    :goto_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v3, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    .line 1454
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    invoke-interface {v2, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const-wide/16 v9, 0x0

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    goto :goto_2

    :cond_1
    move-wide v11, v9

    .line 1455
    :goto_2
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const-string v5, "Keep "

    const-string v13, ")"

    if-nez v2, :cond_2

    .line 1456
    const-string v2, " split only (skip x86/armv7 splits)"

    .line 0
    invoke-static {v5, v8, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_3
    move-object v9, v2

    goto :goto_4

    :cond_2
    cmp-long v2, v3, v11

    if-lez v2, :cond_3

    cmp-long v2, v11, v9

    if-lez v2, :cond_3

    .line 1458
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " only \u2014 saves ~"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr v3, v11

    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 1459
    :cond_3
    const-string v2, "Strip unused ABIs (keep "

    .line 0
    invoke-static {v2, v8, v13}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 1464
    :goto_4
    const-string v2, "studio_patch_token"

    const/4 v10, 0x1

    invoke-static {p1, v2, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1465
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1461
    const-string v2, "Inject Gmail Token Fix (No-Shizuku)"

    const-string v3, "Auto-login via MahaanHook v12 (GMS + OneTap + CredMgr)"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPatchToken:Landroid/widget/Switch;

    .line 1470
    const-string v2, "studio_fix_collisions"

    invoke-static {p1, v2, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1471
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1467
    const-string v2, "Auto-Fix Provider & Perm Collisions"

    const-string v3, "Namespace internal providers/permissions when cloning"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    .line 1476
    const-string v2, "studio_pull_toast"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1477
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1473
    const-string v2, "Show Login Toast Inside Clone"

    const-string v3, "Display brief email & audience verification banner on login"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPullToast:Landroid/widget/Switch;

    .line 1479
    const-string v2, "Smaller APK ("

    const-string v3, " only)"

    .line 0
    invoke-static {v2, v8, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1482
    const-string v3, "patch_pref_arm64"

    invoke-static {p1, v3, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1483
    invoke-direct {p0, p1, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    move-object v3, v9

    .line 1479
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swShrinkAbi:Landroid/widget/Switch;

    .line 1488
    const-string v2, "patch_pref_query_all"

    invoke-static {p1, v2, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1489
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1485
    const-string v2, "Android 11-16 App Visibility"

    const-string v3, "Inject QUERY_ALL_PACKAGES so token bridge never hides"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swQueryAll:Landroid/widget/Switch;

    .line 1491
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1492
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    move v5, v7

    :cond_4
    :goto_5
    if-ge v5, v4, :cond_5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v5, v5, 0x1

    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_4

    .line 1493
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_4

    new-instance v11, Ljava/io/File;

    invoke-direct {v11, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 1495
    :cond_5
    invoke-static {v2, v8}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->canMergeSplitBundleToSingleApk(Ljava/util/List;Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->canMergeSplits:Z

    if-eqz v2, :cond_6

    .line 1500
    const-string v2, "patch_pref_merge_splits"

    invoke-static {p1, v2, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1501
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1497
    const-string v2, "Merge Splits \u2192 Single Universal .APK"

    const-string v3, "Combines native libs into one .apk for Sys Install & easy sharing"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swMergeSplits:Landroid/widget/Switch;

    goto :goto_6

    :cond_6
    const/4 v2, 0x0

    .line 1503
    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swMergeSplits:Landroid/widget/Switch;

    .line 1506
    :goto_6
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1507
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x8

    .line 1508
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1510
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    .line 1509
    const-string v5, "Advanced Tweaks, Seed & Batch \u25be"

    invoke-static {p0, v1, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v8

    .line 1511
    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x4

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1512
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1514
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Deterministic per-clone ID seeded with ["

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1517
    const-string v1, "patch_pref_android_id"

    invoke-static {p1, v1, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1518
    invoke-direct {p0, p1, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    move-object v1, v2

    .line 1514
    const-string v2, "Unique Android ID per Clone"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAndroidId:Landroid/widget/Switch;

    .line 1520
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Rotate Device Seed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1521
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    .line 1520
    invoke-static {p0, v1, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1522
    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1535
    const-string v2, "studio_strip_deeplinks"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1536
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1532
    const-string v2, "Deep-Link Isolation (Clones)"

    const-string v3, "Strip web autoVerify links so clones never hijack ShareChat URLs"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swDeepLinks:Landroid/widget/Switch;

    .line 1541
    const-string v2, "patch_pref_audio"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1542
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1538
    const-string v2, "Keep Music Playing"

    const-string v3, "Prevent app from pausing Spotify / YouTube Music"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAudio:Landroid/widget/Switch;

    .line 1547
    const-string v2, "patch_pref_flag_secure"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1548
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1544
    const-string v2, "Allow Screenshots"

    const-string v3, "Bypass FLAG_SECURE black screen protection"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFlagSecure:Landroid/widget/Switch;

    .line 1553
    const-string v2, "patch_pref_no_ads"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1554
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1550
    const-string v2, "Disable Ads SDK"

    const-string v3, "Skip MobileAds initialization inside clone"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swNoAds:Landroid/widget/Switch;

    .line 1559
    const-string v2, "patch_pref_align_so"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1560
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1556
    const-string v2, "16KB Page Safe (.so Uncompressed)"

    const-string v3, "Keep native libs stored & page-aligned for Android 15-16"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAlignSo:Landroid/widget/Switch;

    .line 1565
    const-string v2, "patch_pref_spoof_installer"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1566
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1562
    const-string v2, "Spoof Play Store Installer"

    const-string v3, "Report com.android.vending to package-installer checks"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofInstaller:Landroid/widget/Switch;

    .line 1571
    const-string v2, "patch_pref_spoof_sig"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1572
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1568
    const-string v2, "Spoof App Signature (Java Checks)"

    const-string v3, "Return original certificate on Java PackageInfo / Firebase checks"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofSignature:Landroid/widget/Switch;

    .line 1577
    const-string v2, "studio_turbo_sign_v2"

    invoke-static {p1, v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1578
    invoke-direct {p0, p1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1574
    const-string v2, "Turbo Sign (v2 + v3 when minSdk 24+)"

    const-string v3, "Skips v1 JAR hashing on Android 7+ (auto-keeps v1 when minSdk < 24)"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swTurboSign:Landroid/widget/Switch;

    .line 1580
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "Target OAuth Client ID (optional override)"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1581
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v6, ""

    if-nez v2, :cond_7

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object v2, v6

    .line 1582
    :goto_7
    const-string v3, "Auto-detected Client ID"

    invoke-direct {p0, v3, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->clientIdInput:Landroid/widget/EditText;

    .line 1583
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1585
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "Custom Version Name / Code (optional)"

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-object v11, v1

    .line 1586
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1587
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1588
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "vName ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verNameInput:Landroid/widget/EditText;

    .line 1589
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1590
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "vCode ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionCode:I

    .line 0
    invoke-static {v2, v3, v13}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1590
    invoke-direct {p0, v2, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verCodeInput:Landroid/widget/EditText;

    const/4 v3, 0x2

    .line 1591
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setInputType(I)V

    .line 1592
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verCodeInput:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1593
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verNameInput:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1594
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verCodeInput:Landroid/widget/EditText;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1595
    invoke-virtual {v11, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1597
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    .line 1598
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1599
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const-string v2, "Batch Clone Queue:"

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1600
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1601
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1602
    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-virtual {v6, v7, v1, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 1603
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1604
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, ""

    const/high16 v3, 0x41280000    # 10.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchEstTv:Landroid/widget/TextView;

    .line 1605
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1606
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->renderBatchChips(Landroid/widget/LinearLayout;)V

    .line 1608
    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;

    invoke-direct {v1, p0, v11, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v8, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private buildOutputCardOnly()V
    .locals 2

    .line 1665
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->outputCard:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    .line 1666
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1667
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->outputCard:Landroid/widget/LinearLayout;

    const-string v1, "COMPLETED BUILDS & CLONES"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1668
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->completedListBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 1669
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1670
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->outputCard:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->completedListBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildPreviewAndXrayCard(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 933
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 934
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 935
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 936
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 937
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 939
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewIconIv:Landroid/widget/ImageView;

    const/16 v3, 0x3a

    .line 940
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    .line 941
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xc

    .line 942
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v4, v6, v6, v3, v6}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 943
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewIconIv:Landroid/widget/ImageView;

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 944
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewIconIv:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 945
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewIconIv:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 947
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 948
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 949
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 951
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewNameTv:Landroid/widget/TextView;

    .line 952
    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 953
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewNameTv:Landroid/widget/TextView;

    const/high16 v7, 0x41780000    # 15.5f

    const/4 v8, 0x2

    invoke-virtual {v5, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 954
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewNameTv:Landroid/widget/TextView;

    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 955
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewNameTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 956
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewNameTv:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 958
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewPkgTv:Landroid/widget/TextView;

    .line 959
    invoke-virtual {v5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 960
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewPkgTv:Landroid/widget/TextView;

    const/high16 v7, 0x41380000    # 11.5f

    invoke-virtual {v5, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 961
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewPkgTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 962
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewPkgTv:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 964
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewMetaTv:Landroid/widget/TextView;

    .line 965
    iget-object v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-static {v7, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->formatPreviewMeta(Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 966
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewMetaTv:Landroid/widget/TextView;

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v5, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 967
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewMetaTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 968
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewMetaTv:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 970
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 972
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 973
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x8

    .line 974
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v6, v5, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 975
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 977
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    const-string v7, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-interface {v5, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 978
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v7

    const-string v8, "ShareChat OAuth OK"

    invoke-static {p0, v8, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 979
    :cond_0
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 980
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v7

    const-string v8, "Custom Client ID"

    invoke-static {p0, v8, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 982
    :cond_1
    :goto_0
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-boolean v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    if-eqz v5, :cond_2

    .line 983
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v7

    const-string v8, "Shielded"

    invoke-static {p0, v8, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 985
    :cond_2
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 986
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Split Bundle ("

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    .line 987
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/2addr v7, v4

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " APKs)"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 988
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v7

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v8

    .line 986
    invoke-static {p0, v5, v7, v8}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 989
    :cond_3
    iget-boolean v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    if-eqz v5, :cond_4

    .line 990
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v7

    const-string v8, "Split APK"

    invoke-static {p0, v8, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 992
    :cond_4
    :goto_1
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    .line 993
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v7, v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    .line 994
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " Authority Conflict"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 995
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v7

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v8

    .line 993
    invoke-static {p0, v5, v7, v8}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 999
    :cond_5
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    .line 998
    const-string v7, "APK X-Ray & Breakdown \u25be"

    invoke-static {p0, v1, v7, v2, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayToggleTv:Landroid/widget/TextView;

    .line 1000
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1002
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    .line 1003
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1004
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1005
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v6, v3, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 1006
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1008
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const-string v3, " \u00b7 Res "

    const-string v4, "   |   DEX "

    const-string v5, " / target "

    const-string v7, "SDK: min "

    if-lez v2, :cond_6

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1009
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v7, v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->minSdkVersion:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->targetSdkVersion:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexBytes:J

    .line 1011
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 Libs "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    .line 1012
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->resBytes:J

    .line 1013
    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1014
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    .line 1009
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    goto :goto_2

    .line 1016
    :cond_6
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v7, v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->minSdkVersion:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->targetSdkVersion:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexBytes:J

    .line 1018
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->resBytes:J

    .line 1019
    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1020
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    .line 1016
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1023
    :goto_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    .line 1024
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ABIs: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1025
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1026
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 1028
    :cond_7
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1030
    :cond_8
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    .line 1031
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "OAuth Client ID: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    .line 1032
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1033
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41280000    # 10.5f

    move-object v0, p0

    .line 1031
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1035
    :cond_9
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 1036
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Auth Stack: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_4
    move-object v2, v1

    goto :goto_5

    .line 1037
    :cond_a
    const-string v1, "Auth Stack: Scanning DEX hooks in background..."

    goto :goto_4

    .line 1038
    :goto_5
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    .line 1039
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    .line 1038
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayAuthStackTv:Landroid/widget/TextView;

    .line 1040
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 1041
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Source Signer SHA-256: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1043
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41280000    # 10.5f

    move-object v0, p0

    .line 1041
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1045
    :cond_b
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    .line 1046
    :cond_c
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Manifest Isolation: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    .line 1047
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " providers \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    .line 1048
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " custom perms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1049
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41280000    # 10.5f

    move-object v0, p0

    .line 1046
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1051
    :cond_d
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v6, ", "

    if-nez v1, :cond_e

    .line 1052
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Conflicts already installed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    .line 1053
    invoke-static {v6, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1054
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    .line 1052
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1056
    :cond_e
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->deepLinkHosts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f

    .line 1057
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Deep-link hosts: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->deepLinkHosts:Ljava/util/List;

    .line 1058
    invoke-static {v6, v3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1059
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41280000    # 10.5f

    move-object v0, p0

    .line 1057
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1061
    :cond_f
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    if-eqz v1, :cond_10

    .line 1062
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayDetailBox:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Notice: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 re-signing protected binaries may not run unless unshielded."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1064
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    .line 1062
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1067
    :cond_10
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->xrayToggleTv:Landroid/widget/TextView;

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private buildQueueAndOutputCards(Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 11

    .line 1619
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1620
    const-string p2, "PATCH SUMMARY & BUILD QUEUE"

    invoke-static {p0, v1, p2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1622
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, ""

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->summaryDiffTv:Landroid/widget/TextView;

    .line 1623
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result p2

    const/16 v6, 0xa

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    const/4 v7, 0x1

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v4

    invoke-static {p2, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1624
    iget-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->summaryDiffTv:Landroid/widget/TextView;

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p2

    const/16 v8, 0x8

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-virtual {p0, p2, v2, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1625
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/4 v9, -0x1

    invoke-direct {p0, v9, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1627
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p2

    const/4 v10, 0x0

    invoke-virtual {p0, v10, v10, v10, p2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1628
    iget-object p2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->summaryDiffTv:Landroid/widget/TextView;

    invoke-virtual {p2, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1630
    new-instance p0, Landroid/widget/ProgressBar;

    const/4 p2, 0x0

    const v2, 0x1010078

    invoke-direct {p0, v0, p2, v2}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    const/16 p2, 0x64

    .line 1631
    invoke-virtual {p0, p2}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1632
    iget-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v10}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1633
    iget-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1636
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    .line 1635
    const-string v2, "Ready \u2014 runs in foreground service even if you switch apps."

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    .line 1638
    const-string p0, "Build Patched APK"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result p2

    invoke-static {v0, v1, p0, p2, v9}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildBtn:Landroid/widget/TextView;

    .line 1639
    new-instance p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;

    invoke-direct {p2, v0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1646
    new-instance p0, Landroid/widget/ScrollView;

    invoke-direct {p0, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    .line 1647
    invoke-virtual {p0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 1648
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p1, 0x78

    .line 1649
    invoke-direct {v0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v9, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1650
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p1

    invoke-virtual {p0, v10, p1, v10, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1651
    iget-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result p2

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v4

    invoke-static {p2, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1652
    iget-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p2

    const/4 v2, 0x6

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, p2, v3, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 1654
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    .line 1655
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1656
    iget-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    const/4 p2, 0x2

    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {p1, p2, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1657
    iget-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->logText(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1658
    iget-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    iget-object p2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1659
    iget-object p1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1661
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildOutputCardOnly()V

    return-void
.end method

.method private buildRecipesCard()V
    .locals 8

    .line 1120
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1121
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1122
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1123
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1124
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1126
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1127
    const-string v4, "CLONE RECIPES"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v5, 0x2

    .line 1128
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1129
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v4, 0x3d75c28f    # 0.06f

    .line 1130
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1131
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1132
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1133
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1136
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    .line 1135
    const-string v6, "+ Save Current"

    invoke-static {p0, v1, v6, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 1137
    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$14;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$14;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1144
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1145
    invoke-virtual {v1, v2}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 1146
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->recipeRow:Landroid/widget/LinearLayout;

    .line 1147
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1148
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->recipeRow:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v2, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 1149
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->recipeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1150
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1152
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshRecipesBar()V

    return-void
.end method

.method private buildSkeletonUi()V
    .locals 14

    .line 482
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 483
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 484
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 486
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    .line 487
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 488
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 489
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 491
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerStart(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerEnd(Landroid/content/Context;)I

    move-result v5

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 492
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 493
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xe

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v4, v6, v7, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 495
    iget-object v9, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    const v12, 0x22ffffff

    const/4 v13, -0x1

    const v10, 0x7f010003

    const/16 v11, 0x24

    move-object v8, p0

    invoke-static/range {v8 .. v13}, Lcom/mahaan/tokensupport/UiKit;->iconSquareButton(Landroid/content/Context;Landroid/widget/LinearLayout;IIII)Landroid/widget/ImageView;

    move-result-object p0

    .line 496
    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$3;

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$3;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 503
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 504
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 505
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 506
    invoke-direct {v8, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3, v2, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 507
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerTitleTv:Landroid/widget/TextView;

    .line 510
    const-string v3, "Patch & Clone Studio"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 511
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerTitleTv:Landroid/widget/TextView;

    const/high16 v3, 0x41880000    # 17.0f

    const/4 v5, 0x2

    invoke-virtual {v0, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 512
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerTitleTv:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 513
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerTitleTv:Landroid/widget/TextView;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 514
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerTitleTv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 516
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerSubTv:Landroid/widget/TextView;

    .line 517
    iget-object v6, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerSubTv:Landroid/widget/TextView;

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {v0, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 519
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerSubTv:Landroid/widget/TextView;

    invoke-static {v8}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerSub(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 520
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerSubTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 521
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerSubTv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 523
    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 524
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 526
    invoke-direct {v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildLiveBanner()V

    .line 527
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 529
    new-instance p0, Landroid/widget/ScrollView;

    invoke-direct {p0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->mainScroll:Landroid/widget/ScrollView;

    .line 530
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->mainScroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 532
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    .line 533
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 534
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    const/4 v0, 0x6

    invoke-direct {v8, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v0

    const/16 v1, 0x18

    invoke-direct {v8, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-virtual {p0, v2, v0, v2, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 535
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->mainScroll:Landroid/widget/ScrollView;

    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 536
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    iget-object v0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->mainScroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 538
    iget-object p0, v8, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rootLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, p0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 539
    invoke-direct {v8}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->applyWindowInsets()V

    invoke-static {v8, p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->install(Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method

.method private static bumpNextFreePkg(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/pm/PackageManager;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2825
    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpOnce(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 2827
    :goto_0
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz p2, :cond_1

    .line 2828
    invoke-interface {p2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x28

    if-ge v0, v1, :cond_1

    .line 2829
    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpOnce(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p1
.end method

.method private static bumpOnce(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    .line 2836
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2837
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "com.mahaan.sharechat2"

    return-object p0

    .line 2838
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_2

    .line 2839
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 2840
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_3

    .line 2842
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 2846
    :catch_0
    :cond_3
    const-string v0, "2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static bumpTitleLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    .line 2850
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2851
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "ShareChat 2"

    return-object p0

    .line 2852
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_1
    if-ltz v0, :cond_2

    .line 2853
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 2854
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_3

    .line 2856
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 2860
    :catch_0
    :cond_3
    const-string v0, " 2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private captureRecipeFromUi(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/CloneRecipe;
    .locals 3

    .line 2559
    new-instance v0, Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/CloneRecipe;-><init>()V

    .line 2560
    iput-object p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    .line 2561
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPatchToken:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    .line 2562
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPullToast:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    .line 2563
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swQueryAll:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    .line 2564
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swShrinkAbi:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 2565
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAndroidId:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 2566
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAudio:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    .line 2567
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFlagSecure:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    .line 2568
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swNoAds:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    .line 2569
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAlignSo:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    .line 2570
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofInstaller:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    .line 2571
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofSignature:Landroid/widget/Switch;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, v2

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    .line 2572
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swTurboSign:Landroid/widget/Switch;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    .line 2573
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swDeepLinks:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    .line 2574
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    .line 2575
    iget p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    iput p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    .line 2576
    iget p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    iput p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    .line 2577
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    .line 2578
    iget p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    iput p0, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    .line 2579
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    iput-wide p0, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    return-object v0
.end method

.method private checkPendingUninstallRetry(ZI)V
    .locals 3

    .line 406
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 409
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 410
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    .line 411
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 p1, 0x0

    .line 412
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    .line 413
    const-string p1, ""

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 414
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 415
    const-string p2, "Previous app removed \u2014 launching installer..."

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    :cond_1
    invoke-static {p0, v1, v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->installApkOrBundle(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    return-void

    :cond_2
    if-lez p2, :cond_3

    .line 419
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZI)V

    const-wide/16 p0, 0x12c

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 428
    const-string p1, "Previous app still installed. Uninstall first to replace."

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 429
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_4
    :goto_0
    return-void
.end method

.method private collectBuiltApkPkgs()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2466
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 2467
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 2468
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/BuiltApksDialog;->inferPackageFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 2469
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private configureSystemBars()V
    .locals 4

    .line 2765
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2767
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v1

    .line 2768
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x23

    if-lt v2, v3, :cond_1

    .line 2769
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->applyBarStyle()V

    return-void

    :cond_1
    const/16 v3, 0x1e

    if-lt v2, v3, :cond_2

    .line 2771
    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$0;->m$1(Landroid/view/Window;)V

    const/4 v2, 0x0

    .line 2772
    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2773
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 2774
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->applyBarStyle()V

    return-void

    .line 2776
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerStart(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2777
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private copyPickedUriThenInspect(Landroid/net/Uri;)V
    .locals 2

    .line 636
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/net/Uri;)V

    const-string p0, "mahaan-studio-copy"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 684
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static deleteDirRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 459
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 460
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 461
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 462
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->deleteDirRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 464
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private dispatchQueuedJobs(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1711
    const-string v2, "support"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1712
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x21

    const/4 v6, 0x1

    if-lt v4, v5, :cond_0

    .line 1713
    const-string v4, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {v0, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_0

    .line 1714
    const-string v5, "asked_notif_perm"

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    if-nez v7, :cond_0

    .line 1715
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1717
    :try_start_0
    new-array v2, v6, [Ljava/lang/String;

    aput-object v4, v2, v3

    const/16 v4, 0x1008

    invoke-virtual {v0, v2, v4}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1721
    :catchall_0
    :cond_0
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->writeTempCustomIconIfSet()Ljava/lang/String;

    move-result-object v2

    .line 1722
    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1723
    iget-object v5, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verNameInput:Landroid/widget/EditText;

    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/4 v7, -0x1

    .line 1726
    :try_start_1
    iget-object v8, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->verCodeInput:Landroid/widget/EditText;

    invoke-virtual {v8}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 1727
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 1731
    :catch_0
    :cond_1
    sget-object v8, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    if-eqz v8, :cond_2

    array-length v9, v8

    if-lez v9, :cond_2

    .line 1732
    aget-object v8, v8, v3

    goto :goto_0

    :cond_2
    const-string v8, "arm64-v8a"

    .line 1733
    :goto_0
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->clientIdInput:Landroid/widget/EditText;

    invoke-virtual {v9}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    if-lez p3, :cond_3

    move/from16 v10, p3

    goto :goto_1

    .line 1735
    :cond_3
    iget-boolean v10, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v10, :cond_4

    iget v10, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    invoke-static {v6, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_1

    :cond_4
    move v10, v6

    .line 1736
    :goto_1
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->collectBuiltApkPkgs()Ljava/util/Set;

    move-result-object v11

    .line 1737
    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getOutputDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v12

    .line 1739
    iget-object v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1740
    iget-object v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v13, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1741
    iget-object v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v14, 0x2

    invoke-virtual {v13, v14}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1742
    iget-object v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1743
    iget-object v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "Queuing "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " build job(s) in background service..."

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1745
    iget-boolean v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->canMergeSplits:Z

    if-eqz v13, :cond_5

    iget-object v13, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swMergeSplits:Landroid/widget/Switch;

    if-eqz v13, :cond_5

    invoke-virtual {v13}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v13

    if-eqz v13, :cond_5

    move v13, v6

    goto :goto_2

    :cond_5
    move v13, v3

    .line 1746
    :goto_2
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofSignature:Landroid/widget/Switch;

    if-eqz v14, :cond_6

    invoke-virtual {v14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v14

    if-eqz v14, :cond_6

    move v14, v6

    goto :goto_3

    :cond_6
    move v14, v3

    .line 1747
    :goto_3
    iget-object v15, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swTurboSign:Landroid/widget/Switch;

    if-eqz v15, :cond_7

    invoke-virtual {v15}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v15

    if-eqz v15, :cond_7

    move v15, v6

    goto :goto_4

    :cond_7
    move v15, v3

    .line 1748
    :goto_4
    const-string v16, ""

    if-le v10, v6, :cond_8

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v17

    move-object/from16 v3, v17

    goto :goto_5

    :cond_8
    move-object/from16 v3, v16

    .line 1750
    :goto_5
    new-instance v6, Lcom/mahaan/tokensupport/data/PatchProfile;

    invoke-direct {v6}, Lcom/mahaan/tokensupport/data/PatchProfile;-><init>()V

    .line 1751
    iput-object v1, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    move-object/from16 v18, v8

    .line 1752
    iget-boolean v8, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    iput-boolean v8, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->cloneMode:Z

    move-object/from16 v8, p2

    .line 1753
    iput-object v8, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    .line 1754
    iput-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->appLabel:Ljava/lang/String;

    .line 1755
    iput-object v9, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    move-object/from16 v19, v4

    .line 1756
    iget v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    iput v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->iconTintColor:I

    .line 1757
    iget v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    iput v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeColor:I

    .line 1758
    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeText:Ljava/lang/String;

    .line 1759
    iget v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    iput v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeShape:I

    .line 1760
    iput-boolean v13, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->mergeSplitsToUniversal:Z

    move-object/from16 p3, v3

    .line 1761
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->updatedMs:J

    .line 1762
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPatchToken:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    .line 1763
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPullToast:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    .line 1764
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swQueryAll:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    .line 1765
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swShrinkAbi:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 1766
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAndroidId:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 1767
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAudio:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    .line 1768
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFlagSecure:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    .line 1769
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swNoAds:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    .line 1770
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAlignSo:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    .line 1771
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofInstaller:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    .line 1772
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iput-boolean v14, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    .line 1773
    iput-boolean v15, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    .line 1774
    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swDeepLinks:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    .line 1775
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    invoke-virtual {v4}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v4

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    .line 1776
    iget-object v3, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    iput v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    .line 1777
    iget v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    iput v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    .line 1778
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeText:Ljava/lang/String;

    iput-object v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    .line 1779
    iget v4, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    iput v4, v3, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    .line 1780
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/TokenVault;->savePatchProfile(Landroid/content/Context;Lcom/mahaan/tokensupport/data/PatchProfile;)V

    move-object/from16 v4, v19

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v10, :cond_1a

    if-lez v3, :cond_a

    .line 1786
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-static {v6, v8, v11}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpNextFreePkg(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v6

    .line 1787
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9

    move-object/from16 v4, v16

    goto :goto_7

    :cond_9
    invoke-static {v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpTitleLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_7
    move-object v8, v6

    .line 1789
    :cond_a
    invoke-interface {v11, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1791
    new-instance v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-direct {v6}, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;-><init>()V

    move-object/from16 v19, v11

    .line 1792
    iget-object v11, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    .line 1793
    iget-object v11, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->splitPaths:Ljava/util/ArrayList;

    move/from16 v20, v15

    iget-object v15, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v11, v10, -0x1

    if-ne v3, v11, :cond_b

    .line 1794
    iget-object v15, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    goto :goto_8

    :cond_b
    move-object/from16 v15, v16

    :goto_8
    iput-object v15, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->tempCleanupDir:Ljava/lang/String;

    .line 1795
    iget-boolean v15, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcIsTempFile:Z

    if-eqz v15, :cond_c

    if-ne v3, v11, :cond_c

    const/4 v15, 0x1

    goto :goto_9

    :cond_c
    const/4 v15, 0x0

    :goto_9
    iput-boolean v15, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->isTempSrc:Z

    .line 1796
    iget-object v15, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v15}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_e

    if-eqz v13, :cond_d

    goto :goto_b

    :cond_d
    const-string v15, "_mahaan_patched.apks"

    :goto_a
    move/from16 v21, v14

    goto :goto_c

    :cond_e
    :goto_b
    const-string v15, "_mahaan_patched.apk"

    goto :goto_a

    .line 1797
    :goto_c
    new-instance v14, Ljava/io/File;

    move-object/from16 v22, v9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v14, v12, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->outPath:Ljava/lang/String;

    .line 1798
    iput-object v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    .line 1799
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_f

    move-object/from16 v9, v16

    goto :goto_d

    :cond_f
    move-object v9, v8

    :goto_d
    iput-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    .line 1800
    iput-object v4, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    .line 1801
    iput-object v5, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionName:Ljava/lang/String;

    .line 1802
    iput v7, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionCode:I

    .line 1803
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swQueryAll:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->injectQueryAll:Z

    .line 1804
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAlignSo:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->alignSoStored:Z

    .line 1805
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swShrinkAbi:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    if-eqz v9, :cond_10

    move-object/from16 v9, v18

    goto :goto_e

    :cond_10
    move-object/from16 v9, v16

    :goto_e
    iput-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    .line 1806
    iput-boolean v13, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->mergeSplitsToUniversal:Z

    .line 1807
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swDeepLinks:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    if-eqz v9, :cond_11

    iget-boolean v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v9, :cond_11

    const/4 v9, 0x1

    goto :goto_f

    :cond_11
    const/4 v9, 0x0

    :goto_f
    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->stripDeepLinks:Z

    .line 1808
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    if-eqz v9, :cond_12

    iget-boolean v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v9, :cond_12

    const/4 v9, 0x1

    goto :goto_10

    :cond_12
    const/4 v9, 0x0

    :goto_10
    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->rewriteOwnedAuthorities:Z

    .line 1809
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    if-eqz v9, :cond_13

    iget-boolean v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v9, :cond_13

    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v9, v9, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->collisionPrefixes:Ljava/util/Set;

    invoke-interface {v9}, Ljava/util/Set;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_13

    .line 1810
    iget-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->extraCollisionPrefixes:Ljava/util/ArrayList;

    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v14, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->collisionPrefixes:Ljava/util/Set;

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1812
    :cond_13
    iget v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    iput v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconTintColor:I

    .line 1813
    iget v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    iput v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeColor:I

    .line 1814
    iget v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    iput v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeShape:I

    .line 1815
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    if-eqz v9, :cond_14

    iget v9, v9, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionCode:I

    int-to-long v14, v9

    goto :goto_11

    :cond_14
    const-wide/16 v14, 0x0

    :goto_11
    iput-wide v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourceVersionCode:J

    .line 1816
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    invoke-virtual {v9}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    const/4 v14, 0x1

    if-le v10, v14, :cond_15

    .line 1817
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_15

    add-int/lit8 v9, v3, 0x2

    .line 1818
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeText:Ljava/lang/String;

    goto :goto_12

    .line 1820
    :cond_15
    iput-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeText:Ljava/lang/String;

    .line 1822
    :goto_12
    iput-object v2, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    if-ne v3, v11, :cond_16

    const/4 v9, 0x1

    goto :goto_13

    :cond_16
    const/4 v9, 0x0

    .line 1823
    :goto_13
    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->deleteCustomIconAfter:Z

    .line 1824
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPatchToken:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->patchToken:Z

    .line 1825
    iget-object v9, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPullToast:Landroid/widget/Switch;

    invoke-virtual {v9}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v9

    iput-boolean v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->showPullToast:Z

    move-object/from16 v9, v22

    .line 1826
    iput-object v9, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetClientId:Ljava/lang/String;

    .line 1827
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAndroidId:Landroid/widget/Switch;

    invoke-virtual {v14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v14

    iput-boolean v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofAndroidId:Z

    const/4 v14, 0x1

    if-le v10, v14, :cond_17

    .line 1828
    invoke-static {}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->newSeed()Ljava/lang/String;

    move-result-object v14

    goto :goto_14

    :cond_17
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    :goto_14
    iput-object v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSeed:Ljava/lang/String;

    .line 1829
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAudio:Landroid/widget/Switch;

    invoke-virtual {v14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v14

    iput-boolean v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAudioFocus:Z

    .line 1830
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFlagSecure:Landroid/widget/Switch;

    invoke-virtual {v14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v14

    iput-boolean v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableFlagSecure:Z

    .line 1831
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swNoAds:Landroid/widget/Switch;

    invoke-virtual {v14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v14

    iput-boolean v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAds:Z

    .line 1832
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofInstaller:Landroid/widget/Switch;

    invoke-virtual {v14}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v14

    iput-boolean v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofInstaller:Z

    move/from16 v14, v21

    .line 1833
    iput-boolean v14, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSignature:Z

    move/from16 v15, v20

    .line 1834
    iput-boolean v15, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->turboSignV2Only:Z

    move-object/from16 v1, p3

    .line 1835
    iput-object v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    if-ne v3, v11, :cond_18

    const/4 v11, 0x1

    goto :goto_15

    :cond_18
    const/4 v11, 0x0

    .line 1836
    :goto_15
    iput-boolean v11, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchIsLast:Z

    .line 1837
    iget-object v11, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-object/from16 p3, v1

    iget v1, v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    iput v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->estimatedHooks:I

    .line 1838
    iget-boolean v1, v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasPreDiscoveredAuth:Z

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    .line 1839
    iput-boolean v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->hasPreDiscoveredAuth:Z

    .line 1840
    iget-object v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredZbn:Ljava/util/ArrayList;

    iget-object v11, v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredZbnClasses:Ljava/util/Set;

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1841
    iget-object v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredSignIn:Ljava/util/ArrayList;

    iget-object v11, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v11, v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInClasses:Ljava/util/Set;

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1842
    iget-object v1, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredContracts:Ljava/util/ArrayList;

    iget-object v11, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v11, v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1845
    :cond_19
    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    iget-object v11, v6, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-interface {v1, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1846
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/service/PatchBuildService;->enqueueBuild(Landroid/content/Context;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v1, p1

    move-object/from16 v11, v19

    goto/16 :goto_6

    .line 1848
    :cond_1a
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->syncLiveBannerFromService()V

    .line 1849
    invoke-direct {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    .line 1850
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Build started ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " job) \u2014 watch progress at top"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1851
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private dp(F)I
    .locals 0

    .line 2868
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private dp(I)I
    .locals 0

    .line 2864
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method private enqueueCurrentBuild(Ljava/lang/String;I)V
    .locals 4

    .line 1674
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1675
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Build already in progress ("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " left)."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1676
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1679
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1683
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1684
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v0, p1

    .line 1685
    :cond_2
    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1686
    const-string p1, "Enter a valid package ID (e.g. in.mohalla.sharechat2)"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1687
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1691
    :cond_3
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    if-eqz v1, :cond_4

    .line 1693
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "App Has Protection Shield"

    .line 1694
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Detected: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\nRe-signing may trigger tamper guard unless it is already unshielded. Continue anyway?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1695
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;

    invoke-direct {v2, p0, p1, v0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1697
    const-string p0, "Build Anyway"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1703
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1704
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 1707
    :cond_4
    invoke-direct {p0, p1, v0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dispatchQueuedJobs(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 1680
    :cond_5
    :goto_0
    const-string p1, "Source APK missing."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static formatPreviewMeta(Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Z)Ljava/lang/String;
    .locals 3

    .line 775
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV12:Z

    if-eqz v0, :cond_0

    .line 776
    const-string v0, "MahaanHook v12 \u2713"

    goto :goto_0

    .line 777
    :cond_0
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV11:Z

    if-eqz v0, :cond_1

    const-string v0, "MahaanHook v11 (v12 update)"

    goto :goto_0

    .line 778
    :cond_1
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV10:Z

    if-eqz v0, :cond_2

    const-string v0, "MahaanHook v10 (v12 update)"

    goto :goto_0

    .line 779
    :cond_2
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV9:Z

    if-eqz v0, :cond_3

    const-string v0, "MahaanHook v9 (v12 update)"

    goto :goto_0

    .line 780
    :cond_3
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV8:Z

    if-eqz v0, :cond_4

    const-string v0, "MahaanHook v8 (v12 update)"

    goto :goto_0

    .line 781
    :cond_4
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHook:Z

    if-eqz v0, :cond_5

    const-string v0, "Older hook \u2014 update"

    goto :goto_0

    :cond_5
    const-string v0, "Needs Gmail Fix"

    .line 782
    :goto_0
    iget v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    if-lez v1, :cond_6

    .line 783
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 ~"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    const-string v2, " hooks"

    .line 0
    invoke-static {p1, v1, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_6
    if-eqz p1, :cond_7

    .line 784
    const-string p1, " \u00b7 scanning hooks..."

    goto :goto_1

    :cond_7
    const-string p1, ""

    .line 785
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexCount:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " DEX \u00b7 "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private handleBuildEvent(Landroid/content/Intent;)V
    .locals 12

    .line 1913
    const-string v2, "job_id"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1914
    const-string v3, "event_type"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1915
    const-string v4, "done"

    if-eqz v2, :cond_0

    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v5, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1916
    :cond_0
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_8

    .line 1918
    :cond_1
    const-string v5, "log"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1919
    const-string v2, "log_line"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1920
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendLog(Ljava/lang/String;)V

    .line 1921
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    if-eqz v0, :cond_22

    if-eqz v1, :cond_22

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1922
    :cond_2
    const-string v5, "progress"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "Building ("

    const/4 v8, 0x0

    if-eqz v6, :cond_5

    .line 1923
    invoke-virtual {p1, v5, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 1924
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v2, :cond_3

    .line 1925
    invoke-virtual {v2, v8}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1926
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1928
    :cond_3
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    if-eqz v2, :cond_4

    .line 1929
    invoke-virtual {v2, v8}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1930
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1932
    :cond_4
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    if-eqz v2, :cond_22

    .line 1933
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "% \u00b7 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " left)..."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1935
    :cond_5
    const-string v5, "cancelled"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/16 v6, 0x8

    if-eqz v5, :cond_9

    .line 1936
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1937
    const-string v1, "Cancelled."

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendLog(Ljava/lang/String;)V

    .line 1938
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 1939
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1940
    :cond_6
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_7

    .line 1941
    invoke-virtual {v1, v8}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1942
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v8}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1944
    :cond_7
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz v1, :cond_8

    .line 1945
    const-string v2, "Build cancelled."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1946
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1948
    :cond_8
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    return-void

    .line 1950
    :cond_9
    const-string v5, "error"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "Dismiss"

    const/4 v11, 0x1

    if-eqz v9, :cond_f

    .line 1951
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1952
    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1953
    const-string v2, "ERROR: "

    .line 0
    invoke-static {v2, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1953
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendLog(Ljava/lang/String;)V

    .line 1954
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz v2, :cond_a

    .line 1955
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Build failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1956
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1958
    :cond_a
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_22

    .line 1959
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    if-eqz v2, :cond_b

    const-string v3, "Build failed"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1960
    :cond_b
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    if-eqz v2, :cond_c

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1961
    :cond_c
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_d

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1962
    :cond_d
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_e

    .line 1963
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 1964
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1965
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1966
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$34;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$34;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1973
    :cond_e
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    return-void

    .line 1975
    :cond_f
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 1976
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1977
    const-string v2, "out_path"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1978
    const-string v3, "target_pkg"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1979
    const-string v4, "app_label"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1980
    const-string v5, "verified"

    invoke-virtual {p1, v5, v8}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    .line 1981
    const-string v9, "verify_summary"

    invoke-virtual {p1, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v2, :cond_10

    .line 1982
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_10
    const/4 v9, 0x0

    :goto_0
    if-eqz v9, :cond_12

    .line 1983
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_12

    .line 1984
    iput-object v9, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    if-eqz v3, :cond_11

    :goto_1
    move-object v2, v3

    goto :goto_2

    .line 1985
    :cond_11
    const-string v3, ""

    goto :goto_1

    :goto_2
    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    move-object v0, p0

    move-object v3, v4

    move v4, v5

    move-object v5, v1

    move-object v1, v9

    .line 1986
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendCompletedOutputCard(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    goto :goto_3

    :cond_12
    move-object v5, v1

    .line 1988
    :goto_3
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 1989
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    const/16 v2, 0x64

    if-eqz v1, :cond_13

    .line 1990
    invoke-virtual {v1, v8}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1991
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1993
    :cond_13
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz v1, :cond_14

    .line 1994
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1995
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    const-string v3, "All queued builds complete \u2014 tap Install below or at top!"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1997
    :cond_14
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 1998
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v11}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v7

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v9

    invoke-static {v3, v4, v7, v9}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1999
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 2000
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    if-eqz v1, :cond_15

    const-string v3, "Build Ready \u2713"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2001
    :cond_15
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    if-eqz v1, :cond_16

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  \u00b7  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2002
    :cond_16
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_17

    .line 2003
    invoke-virtual {v1, v8}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2004
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2006
    :cond_17
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveNotifBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_18

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 2007
    :cond_18
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_1c

    .line 2008
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->hasSignatureConflict(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    .line 2009
    invoke-static {p0, v1, v2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    move-result-object v1

    if-eqz v1, :cond_19

    goto :goto_4

    :cond_19
    move v1, v8

    goto :goto_5

    :cond_1a
    :goto_4
    move v1, v11

    .line 2011
    :goto_5
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_1b

    const-string v1, "Uninstall & Install"

    goto :goto_6

    :cond_1b
    const-string v1, "Install Now"

    :goto_6
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2012
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 2014
    :cond_1c
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_1e

    .line 2015
    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    .line 2016
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2017
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    const/high16 v4, 0x22000000

    invoke-static {v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2018
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2019
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2020
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$35;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$35;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_7

    .line 2027
    :cond_1d
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1e

    .line 2028
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 2030
    :cond_1e
    :goto_7
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    .line 2031
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->mainScroll:Landroid/widget/ScrollView;

    if-eqz v1, :cond_22

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->outputCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_22

    .line 2032
    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    const-wide/16 v3, 0x78

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 2042
    :cond_1f
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz v1, :cond_20

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " clone(s) remaining in queue..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2043
    :cond_20
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    if-eqz v1, :cond_21

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " remaining)..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2044
    :cond_21
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    :cond_22
    :goto_8
    return-void
.end method

.method private handleInstallEvent(Landroid/content/Intent;)V
    .locals 5

    .line 2223
    const-string v0, "install_status"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 2224
    const-string v2, "install_session_id"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-ne v0, v1, :cond_0

    .line 2226
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->tryLaunchPendingConfirm(Landroid/app/Activity;I)V

    .line 2228
    :cond_0
    const-string v1, "install_msg"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2229
    const-string v2, "install_pkg"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2230
    const-string v3, "install_is_conflict"

    const/4 v4, 0x0

    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz v1, :cond_3

    .line 2231
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 2232
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 2233
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    .line 2235
    invoke-static {p0, v1, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V

    .line 2237
    :cond_2
    :goto_0
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_3

    .line 2238
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz v2, :cond_4

    .line 2241
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutPkg:Ljava/lang/String;

    .line 2242
    :goto_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->builtCardsByPkg:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;

    if-nez v0, :cond_8

    .line 2245
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2246
    :cond_5
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    const/16 v0, 0x8

    if-eqz p1, :cond_6

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2247
    :cond_6
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_7

    .line 2248
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    const-string p1, "Installed \u2713"

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    if-eqz v1, :cond_b

    .line 2251
    iget-object p0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->secondaryForceBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2252
    iget-object p0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->primaryBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2253
    iget-object p0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->assignOpenBtn:Landroid/widget/TextView;

    invoke-virtual {p0, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_8
    if-eqz p1, :cond_b

    .line 2256
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz p1, :cond_9

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2257
    :cond_9
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_a

    .line 2258
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    const-string v0, "Uninstall & Install"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a
    if-eqz v1, :cond_b

    .line 2261
    iget-object p1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->secondaryForceBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 2262
    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 2263
    iget-object p1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$BuiltItemViews;->file:Ljava/io/File;

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    :cond_b
    return-void
.end method

.method private handleStudioLaunchIntent(Landroid/content/Intent;Z)V
    .locals 6

    .line 298
    const-string v0, "out_file_wait"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 299
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 300
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 301
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 302
    iput-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    .line 303
    const-string p1, "Inspecting built APK..."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLoadingState(Ljava/lang/String;)V

    .line 304
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspectReadyOutputAndShow(Ljava/io/File;)V

    return-void

    .line 309
    :cond_0
    const-string v0, "watch_active"

    const/4 v1, 0x0

    if-nez p2, :cond_1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 310
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 311
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 312
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLiveBuildWatchUi()V

    return-void

    .line 317
    :cond_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz p2, :cond_2

    .line 319
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->beginInspectSource()V

    return-void

    .line 321
    :cond_2
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->syncLiveBannerFromService()V

    .line 322
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    return-void

    .line 327
    :cond_3
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    const-string v3, "Inspecting latest built APK..."

    if-eqz v2, :cond_5

    .line 328
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 329
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 330
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLiveBuildWatchUi()V

    return-void

    .line 333
    :cond_4
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 334
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 335
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    .line 336
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLoadingState(Ljava/lang/String;)V

    .line 337
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspectReadyOutputAndShow(Ljava/io/File;)V

    return-void

    .line 342
    :cond_5
    const-string v2, "src_path"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 343
    const-string v4, "split_paths"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 345
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 346
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 347
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    iput-boolean v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    .line 349
    :cond_6
    const-string v4, "src_uri"

    invoke-static {p1, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->legacyUriExtra(Landroid/content/Intent;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    if-eqz v2, :cond_7

    .line 350
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    .line 351
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 352
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 353
    iput-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    .line 354
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->beginInspectSource()V

    return-void

    :cond_7
    if-eqz v4, :cond_8

    .line 359
    const-string p1, "Copying selected APK into workspace..."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLoadingState(Ljava/lang/String;)V

    .line 360
    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->copyPickedUriThenInspect(Landroid/net/Uri;)V

    return-void

    .line 364
    :cond_8
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 365
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 366
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLiveBuildWatchUi()V

    return-void

    .line 369
    :cond_9
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 370
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 371
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->latestOutFile:Ljava/io/File;

    .line 372
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->showLoadingState(Ljava/lang/String;)V

    .line 373
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspectReadyOutputAndShow(Ljava/io/File;)V

    return-void

    :cond_a
    if-eqz p2, :cond_b

    .line 378
    const-string p1, "No APK source selected."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 379
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_b
    return-void
.end method

.method private hasSignatureConflict(Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 2177
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2178
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2179
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private inspectReadyOutputAndShow(Ljava/io/File;)V
    .locals 2

    .line 789
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V

    const-string p0, "mahaan-wait-inspect"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 809
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static legacyUriExtra(Landroid/content/Intent;Ljava/lang/String;)Landroid/net/Uri;
    .locals 0

    if-eqz p0, :cond_0

    .line 2759
    invoke-virtual {p0, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/net/Uri;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private loadCustomIconFromUri(Landroid/net/Uri;)V
    .locals 8

    const/4 v0, 0x0

    .line 2612
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 2613
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 2614
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    .line 2616
    :try_start_1
    const-string p1, "Could not open image."

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v3, :cond_0

    .line 2620
    :try_start_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :cond_0
    return-void

    :catchall_1
    move-exception p1

    goto :goto_3

    :cond_1
    const/4 v4, 0x0

    .line 2619
    :try_start_3
    invoke-static {v3, v4, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 2620
    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 2622
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v3, v2

    :goto_0
    mul-int/lit8 v5, v3, 0x2

    .line 2623
    div-int v6, v1, v5

    const/16 v7, 0x100

    if-lt v6, v7, :cond_2

    move v3, v5

    goto :goto_0

    .line 2626
    :cond_2
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 2627
    iput v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 2629
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz p1, :cond_3

    .line 2630
    :try_start_5
    invoke-static {p1, v4, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    .line 2629
    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    :try_start_7
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1

    :cond_3
    :goto_2
    if-eqz p1, :cond_4

    .line 2631
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_4
    if-nez v4, :cond_5

    .line 2633
    const-string p1, "Could not decode image."

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2636
    :cond_5
    invoke-static {v4, v7, v7, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eq p1, v4, :cond_6

    .line 2638
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    .line 2640
    :cond_6
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    .line 2641
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshPreviewIcon()V

    .line 2642
    const-string p1, "Custom launcher image applied!"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    return-void

    :goto_3
    if-eqz v3, :cond_7

    .line 2614
    :try_start_8
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception v1

    :try_start_9
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 2644
    :goto_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Icon error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static newSeed()Ljava/lang/String;
    .locals 3

    .line 2821
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private openAppNotificationSettings()V
    .locals 3

    .line 616
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 617
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 619
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 621
    :catchall_0
    const-string v0, "Open Android Settings -> Apps -> Mahaan -> Notifications"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private promptSaveRecipe()V
    .locals 5

    .line 2538
    const-string v0, "Preset name (e.g. Fast 64-Bit Clone)"

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v0

    const/16 v1, 0xc

    .line 2539
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 2540
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Save Clone Recipe"

    .line 2541
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2542
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/widget/EditText;)V

    .line 2543
    const-string p0, "Save"

    invoke-virtual {v1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Cancel"

    const/4 v1, 0x0

    .line 2554
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 2555
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private rebuildBadgeShapeRow()V
    .locals 7

    .line 2444
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeShapeRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_4

    .line 2445
    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2446
    const-string v0, "Circle"

    const-string v1, "Ribbon"

    const-string v2, "Pill"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_4

    .line 2449
    iget v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    if-ne v3, v2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    move v3, v1

    .line 2450
    :goto_1
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeShapeRow:Landroid/widget/LinearLayout;

    aget-object v5, v0, v2

    if-eqz v3, :cond_2

    .line 2451
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v6

    goto :goto_2

    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v6

    :goto_2
    if-eqz v3, :cond_3

    const/4 v3, -0x1

    goto :goto_3

    .line 2452
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v3

    .line 2450
    :goto_3
    invoke-static {p0, v4, v5, v6, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$48;

    invoke-direct {v4, p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$48;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)V

    .line 2453
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method private rebuildBadgeSwatchRow()V
    .locals 10

    .line 2374
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeSwatchRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 2375
    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2376
    sget-object v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->BADGE_SWATCHES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget v4, v0, v3

    .line 2377
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2378
    iget v6, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    const/4 v7, 0x1

    if-ne v6, v4, :cond_1

    move v6, v7

    goto :goto_1

    :cond_1
    move v6, v2

    :goto_1
    if-eqz v6, :cond_2

    .line 2379
    const-string v8, "\u2713"

    goto :goto_2

    :cond_2
    const-string v8, ""

    :goto_2
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x2

    const/high16 v9, 0x41280000    # 10.5f

    .line 2380
    invoke-virtual {v5, v8, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2381
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v8, 0x11

    .line 2382
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v8, -0x1

    .line 2383
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2385
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2386
    invoke-virtual {v8, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2387
    invoke-virtual {v8, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v6, :cond_3

    const/high16 v6, 0x40200000    # 2.5f

    .line 2388
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(F)I

    move-result v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v8, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_3

    .line 2389
    :cond_3
    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v8, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2390
    :goto_3
    invoke-virtual {v5, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v6, 0x1a

    .line 2392
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    .line 2393
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    .line 2394
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-virtual {v7, v2, v2, v6, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2395
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2396
    new-instance v6, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;

    invoke-direct {v6, p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2405
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeSwatchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method

.method private rebuildSwatchRow()V
    .locals 10

    .line 2339
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swatchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2340
    sget-object v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->TINT_SWATCHES:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_6

    aget v4, v0, v3

    .line 2341
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2342
    iget v6, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    const/4 v7, 0x1

    if-ne v6, v4, :cond_0

    move v6, v7

    goto :goto_1

    :cond_0
    move v6, v2

    :goto_1
    if-nez v4, :cond_1

    .line 2343
    const-string v8, "Orig"

    goto :goto_2

    :cond_1
    if-eqz v6, :cond_2

    const-string v8, "\u2713"

    goto :goto_2

    :cond_2
    const-string v8, ""

    :goto_2
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v8, 0x2

    const/high16 v9, 0x41280000    # 10.5f

    .line 2344
    invoke-virtual {v5, v8, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2345
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v8, 0x11

    .line 2346
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setGravity(I)V

    if-nez v4, :cond_3

    .line 2347
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v8

    goto :goto_3

    :cond_3
    const/4 v8, -0x1

    :goto_3
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2349
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2350
    invoke-virtual {v8, v7}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-nez v4, :cond_4

    .line 2351
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v9

    goto :goto_4

    :cond_4
    move v9, v4

    :goto_4
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz v6, :cond_5

    const/high16 v6, 0x40200000    # 2.5f

    .line 2352
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(F)I

    move-result v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v8, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_5

    .line 2353
    :cond_5
    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v8, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2354
    :goto_5
    invoke-virtual {v5, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v6, 0x20

    .line 2356
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    .line 2357
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    .line 2358
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-virtual {v7, v2, v2, v6, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2359
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2360
    new-instance v6, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$45;

    invoke-direct {v6, p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$45;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2369
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swatchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private refreshPreviewIcon()V
    .locals 8

    .line 2436
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewIconIv:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    .line 2437
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v4, v0

    goto :goto_1

    :cond_1
    const-string v0, ""

    goto :goto_0

    .line 2438
    :goto_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->baseDrawable:Landroid/graphics/drawable/Drawable;

    iget v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    iget v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    iget v6, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    iget-object v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->createLivePreview(Landroid/content/Context;Landroid/graphics/drawable/Drawable;ILjava/lang/String;IILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 2440
    iget-object v0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->previewIconIv:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private refreshRecipesBar()V
    .locals 6

    .line 1156
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->recipeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1157
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getCloneRecipes(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 1158
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/data/CloneRecipe;

    .line 1159
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->recipeRow:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    .line 1160
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v5

    .line 1159
    invoke-static {p0, v2, v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 1161
    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;

    invoke-direct {v3, p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1168
    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    invoke-direct {v3, p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private registerStudioReceivers()V
    .locals 2

    .line 2705
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->receiversRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 2706
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 2707
    const-string v1, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2708
    const-string v1, "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 2709
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->studioReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {p0, v1, v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->registerInternalReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    const/4 v0, 0x1

    .line 2710
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->receiversRegistered:Z

    return-void
.end method

.method private renderBatchChips(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 2410
    invoke-virtual {p1}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v0, 0x3

    const/4 v1, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x2

    .line 2411
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_4

    aget v4, v0, v3

    .line 2412
    iget v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    if-ne v5, v4, :cond_0

    move v5, v2

    goto :goto_1

    :cond_0
    move v5, v1

    :goto_1
    if-ne v4, v2, :cond_1

    .line 2414
    const-string v6, "1 (Single)"

    goto :goto_2

    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " Clones"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_2
    if-eqz v5, :cond_2

    .line 2415
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v7

    goto :goto_3

    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v7

    :goto_3
    if-eqz v5, :cond_3

    const/4 v5, -0x1

    goto :goto_4

    .line 2416
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    .line 2413
    :goto_4
    invoke-static {p0, p1, v6, v7, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;

    invoke-direct {v6, p0, v4, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ILandroid/widget/LinearLayout;)V

    .line 2417
    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private renderFullStudio()V
    .locals 8

    .line 848
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 849
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 850
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "in.mohalla.sharechat"

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    .line 851
    :goto_0
    iput-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentOrigPkg:Ljava/lang/String;

    .line 852
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "Patch & Clone Studio"

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    .line 853
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 854
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v3, v2

    .line 855
    :goto_1
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->headerSubTv:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 v"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v6, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-wide v6, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->fileSizeBytes:J

    invoke-static {v6, v7}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 857
    invoke-direct {p0, v3, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildPreviewAndXrayCard(Ljava/lang/String;Ljava/lang/String;)V

    .line 858
    invoke-direct {p0, v2, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildExpressBarCard(Ljava/lang/String;Ljava/lang/String;)V

    .line 859
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildRecipesCard()V

    .line 860
    invoke-direct {p0, v2, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildModeAndStylerCard(Ljava/lang/String;Ljava/lang/String;)V

    .line 861
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildOptionsCard(Landroid/content/SharedPreferences;)V

    .line 862
    invoke-direct {p0, v2, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildQueueAndOutputCards(Ljava/lang/String;Landroid/content/SharedPreferences;)V

    .line 864
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/TokenVault;->getPatchProfile(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/data/PatchProfile;

    move-result-object v0

    .line 865
    const-string v4, ""

    if-eqz v0, :cond_6

    .line 866
    iget-object v5, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->applyRecipe(Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    .line 867
    iget v5, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconTintColor:I

    iput v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    .line 868
    iget v5, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeColor:I

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    const v5, -0x83b201

    .line 869
    :goto_2
    iput v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeColor:I

    .line 870
    iget v5, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeShape:I

    iput v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    .line 871
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    iget-object v6, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeText:Ljava/lang/String;

    if-eqz v6, :cond_3

    goto :goto_3

    :cond_3
    move-object v6, v4

    :goto_3
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 872
    iget-object v5, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 873
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->clientIdInput:Landroid/widget/EditText;

    iget-object v6, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 875
    :cond_4
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swMergeSplits:Landroid/widget/Switch;

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-nez v5, :cond_5

    .line 876
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swMergeSplits:Landroid/widget/Switch;

    iget-boolean v6, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->mergeSplitsToUniversal:Z

    invoke-virtual {v5, v6}, Landroid/widget/Switch;->setChecked(Z)V

    .line 878
    :cond_5
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildSwatchRow()V

    .line 879
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeSwatchRow()V

    .line 880
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeShapeRow()V

    .line 881
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->profileBadgeTv:Landroid/widget/TextView;

    if-eqz v5, :cond_6

    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 884
    :cond_6
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v6, 0x8

    const/4 v7, 0x1

    if-nez v5, :cond_9

    .line 885
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v7

    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    .line 886
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateModeButtons()V

    .line 887
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    iget-boolean v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v3, :cond_7

    move v6, v1

    :cond_7
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 888
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 889
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetAppLabel:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_8

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetAppLabel:Ljava/lang/String;

    :cond_8
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 890
    :cond_9
    iget-boolean v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->quickCloneStart:Z

    if-eqz v4, :cond_a

    .line 891
    iput-boolean v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    .line 892
    invoke-direct {p0, v7, v2, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->setModeUi(ZLjava/lang/String;Ljava/lang/String;)V

    .line 893
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    :cond_a
    if-eqz v0, :cond_d

    .line 894
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->cloneMode:Z

    if-eqz v4, :cond_d

    .line 895
    iput-boolean v7, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    .line 896
    invoke-direct {p0, v7, v2, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->setModeUi(ZLjava/lang/String;Ljava/lang/String;)V

    .line 897
    iget-object v3, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b

    iget-object v3, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    .line 898
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 899
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    iget-object v4, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 901
    :cond_b
    iget-object v3, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->appLabel:Ljava/lang/String;

    if-eqz v3, :cond_c

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    .line 902
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    iget-object v0, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->appLabel:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 904
    :cond_c
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 906
    :cond_d
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    .line 907
    invoke-direct {p0, v1, v2, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->setModeUi(ZLjava/lang/String;Ljava/lang/String;)V

    .line 908
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    .line 910
    :goto_4
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshPreviewIcon()V

    .line 911
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateConflictLabel(Ljava/lang/String;)V

    .line 912
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildDiffSummary()V

    .line 913
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 914
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 915
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 916
    :cond_e
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLogHistorySnapshot()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 917
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_5

    .line 919
    :cond_f
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_10

    .line 920
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 921
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastProgress()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 923
    :cond_10
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    if-eqz v0, :cond_11

    .line 924
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 925
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastStatusText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 928
    :cond_11
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->syncLiveBannerFromService()V

    .line 929
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildControlsEnabled()V

    return-void
.end method

.method private saveBuiltFileToUri(Ljava/io/File;Landroid/net/Uri;)V
    .locals 2

    .line 2660
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;

    invoke-direct {v1, p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Landroid/net/Uri;)V

    const-string p0, "mahaan-studio-save"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2686
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private savePref(Landroid/content/SharedPreferences;Ljava/lang/String;)Landroid/widget/CompoundButton$OnCheckedChangeListener;
    .locals 1

    .line 2748
    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$52;

    invoke-direct {v0, p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$52;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-object v0
.end method

.method private setModeUi(ZLjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 2313
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    .line 2314
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateModeButtons()V

    .line 2315
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchRow:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 2317
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->collectBuiltApkPkgs()Ljava/util/Set;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpNextFreePkg(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    .line 2318
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2319
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2320
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    invoke-static {p3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpTitleLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 2323
    :cond_1
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2324
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2326
    :cond_2
    :goto_1
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->updateBuildDiffSummary()V

    return-void
.end method

.method private shareBuiltApk(Ljava/io/File;)V
    .locals 5

    .line 2690
    const-string v0, "Share "

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "content://com.mahaan.tokensupport.fileprovider/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 2691
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2692
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".apks"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2693
    const-string v3, "application/zip"

    goto :goto_0

    :cond_0
    const-string v3, "application/vnd.android.package-archive"

    .line 2692
    :goto_0
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2694
    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2695
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v1, 0x1

    .line 2696
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2698
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 2700
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Share failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showLiveBuildWatchUi()V
    .locals 9

    .line 813
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 814
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 815
    const-string v0, "ACTIVE BUILD QUEUE"

    invoke-static {p0, v2, v0}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 816
    new-instance v0, Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    const v3, 0x1010078

    invoke-direct {v0, p0, v1, v3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    .line 817
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 818
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastProgress()I

    move-result v0

    .line 819
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-gtz v0, :cond_0

    move v3, v7

    goto :goto_0

    :cond_0
    move v3, v8

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 820
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 821
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 822
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastStatusText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 824
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    :goto_1
    move-object v3, v0

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Building "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " job(s) in background service..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 825
    :goto_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    const/4 v6, 0x1

    const/high16 v4, 0x41400000    # 12.0f

    move-object v1, p0

    .line 823
    invoke-static/range {v1 .. v6}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    .line 826
    new-instance p0, Landroid/widget/ScrollView;

    invoke-direct {p0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    .line 827
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0xbe

    .line 828
    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v0

    const/4 v3, -0x1

    invoke-direct {p0, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v0, 0x8

    .line 829
    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-virtual {p0, v8, v3, v8, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 830
    iget-object v3, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v7}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v7

    invoke-static {v4, v5, v6, v7}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 831
    iget-object v3, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v0

    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v4, v6, v0, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 832
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    .line 833
    sget-object v3, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 834
    iget-object v0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    const/4 v3, 0x2

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v0, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 835
    iget-object v0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->logText(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 836
    iget-object v0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    iget-object v3, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logTv:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 837
    iget-object v0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 838
    invoke-direct {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildOutputCardOnly()V

    .line 840
    iget-object p0, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 841
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLogHistorySnapshot()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 842
    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_3

    .line 844
    :cond_2
    invoke-direct {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->syncLiveBannerFromService()V

    return-void
.end method

.method private showLoadingState(Ljava/lang/String;)V
    .locals 7

    .line 626
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 627
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bodyColumn:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 628
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/16 v1, 0xc

    .line 629
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v1

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v4, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 630
    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 631
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v5

    const/4 v6, 0x1

    const/high16 v4, 0x41500000    # 13.0f

    move-object v1, p0

    move-object v3, p1

    invoke-static/range {v1 .. v6}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    const/4 p1, 0x1

    .line 632
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-void
.end method

.method private startBackgroundDeepXray(Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 736
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 737
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    invoke-direct {v1, p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    const-string p0, "mahaan-studio-xray"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 771
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private styledInput(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 5

    .line 2731
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2732
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 2733
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setHintTextColor(I)V

    .line 2734
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 2735
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 p2, 0x41500000    # 13.0f

    const/4 v1, 0x2

    .line 2736
    invoke-virtual {v0, v1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2737
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2738
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result p2

    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v4

    invoke-static {p2, v3, p1, v4}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2739
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p1

    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p2

    invoke-virtual {v0, p1, v3, v2, p2}, Landroid/view/View;->setPadding(IIII)V

    .line 2740
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2742
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p2

    const/4 v1, 0x6

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, p2, v1, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2743
    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private syncLiveBannerFromService()V
    .locals 7

    .line 1855
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1856
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 1859
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    const/4 v3, 0x1

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v4

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    invoke-static {v1, v2, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1860
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBanner:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1861
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveInstallBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1862
    :cond_2
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1863
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1864
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v5

    const v6, 0x22ef4444

    invoke-static {v4, v5, v6}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1865
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1866
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    const-string v4, "Cancel"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1867
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveCancelBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;

    invoke-direct {v4, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1876
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveNotifBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->areNotificationsBlocked()Z

    move-result v4

    if-eqz v4, :cond_3

    move v2, v1

    :cond_3
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1877
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerTitle:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Building in background ("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " left)..."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1878
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastStatusText()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1879
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 1880
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1882
    :cond_4
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastProgress()I

    move-result v0

    .line 1883
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    if-gtz v0, :cond_5

    goto :goto_1

    :cond_5
    move v3, v1

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1884
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerBar:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method private triggerInstallForOutput(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_6

    .line 2183
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 2187
    :cond_0
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    move-result-object v0

    const/16 v1, 0x1007

    if-eqz v0, :cond_2

    .line 2188
    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 2189
    iget-boolean p2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->samePackage:Z

    if-eqz p2, :cond_1

    .line 2190
    iget-object p2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 2191
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    .line 2192
    invoke-static {p0, v1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->requestUninstall(Landroid/app/Activity;ILjava/lang/String;)V

    return-void

    .line 2195
    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "Package Conflict Detected"

    .line 2196
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->reason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\nUninstall "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictLabel:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " and install this build?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2197
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;

    invoke-direct {v1, p0, v0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;Ljava/io/File;)V

    .line 2198
    const-string p0, "Uninstall & Install"

    invoke-virtual {p2, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 2207
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 2208
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 2211
    :cond_2
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->hasSignatureConflict(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2212
    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 2213
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingUninstallFile:Ljava/io/File;

    .line 2214
    invoke-static {p0, v1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->requestUninstall(Landroid/app/Activity;ILjava/lang/String;)V

    return-void

    .line 2216
    :cond_3
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->statusTv:Landroid/widget/TextView;

    const-string v1, "..."

    if-eqz v0, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Installing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2217
    :cond_4
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->liveBannerSub:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Launching installer for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2218
    :cond_5
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->installApkOrBundle(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    return-void

    .line 2184
    :cond_6
    :goto_0
    const-string p1, "Built APK file missing."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private updateBuildControlsEnabled()V
    .locals 3

    .line 1888
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const v1, 0x3f0ccccd    # 0.55f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    .line 1890
    :goto_0
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->expressBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    .line 1891
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1892
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->expressBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1894
    :cond_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneNowBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_2

    .line 1895
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1896
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneNowBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    .line 1898
    :cond_2
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_6

    .line 1899
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1900
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/view/View;->setAlpha(F)V

    if-nez v0, :cond_3

    .line 1902
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildBtn:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Building ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ") \u2014 Watch Progress Above"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1903
    :cond_3
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->builtCardsByPkg:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    .line 1906
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildBtn:Landroid/widget/TextView;

    if-nez v0, :cond_4

    .line 1904
    const-string p0, "Build Another"

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1906
    :cond_4
    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    const/4 v2, 0x1

    if-le v0, v2, :cond_5

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v0, :cond_5

    .line 1907
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Queue "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    const-string v2, " Clones"

    .line 0
    invoke-static {v0, p0, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 1907
    :cond_5
    const-string p0, "Build Patched APK"

    .line 1906
    :goto_1
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    return-void
.end method

.method private updateBuildDiffSummary()V
    .locals 6

    .line 2475
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->summaryDiffTv:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 2476
    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2477
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentOrigPkg:Ljava/lang/String;

    .line 2478
    :cond_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->nameInput:Landroid/widget/EditText;

    const-string v2, ""

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    .line 2479
    :goto_0
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->badgeInput:Landroid/widget/EditText;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2481
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 2482
    iget-boolean v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v4, :cond_4

    const-string v4, "\u2022 Mode: +1 Clone \u2192 "

    goto :goto_1

    :cond_4
    const-string v4, "\u2022 Mode: Re-Patch \u2192 "

    :goto_1
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2483
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    const/4 v4, 0x1

    if-eqz v0, :cond_5

    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    if-le v0, v4, :cond_5

    const-string v0, " (\u00d7"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->batchCount:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2484
    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "\n\u2022 Label: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2485
    :cond_6
    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    if-nez v0, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_d

    .line 2486
    :cond_7
    const-string v0, "\n\u2022 Icon: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2487
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2488
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_8

    const-string v1, "Custom Photo"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2489
    :cond_8
    iget v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedTint:I

    if-eqz v1, :cond_9

    const-string v1, "Tinted"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2490
    :cond_9
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c

    .line 2491
    iget v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->selectedBadgeShape:I

    if-ne v1, v4, :cond_a

    const-string v1, "Circle"

    goto :goto_2

    :cond_a
    const/4 v4, 0x2

    if-ne v1, v4, :cond_b

    .line 2492
    const-string v1, "Ribbon"

    goto :goto_2

    :cond_b
    const-string v1, "Pill"

    .line 2493
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Badge ["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "] "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2495
    :cond_c
    const-string v1, " \u00b7 "

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2497
    :cond_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2498
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swPatchToken:Landroid/widget/Switch;

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_e

    const-string v1, "MahaanHook v12"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2499
    :cond_e
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swQueryAll:Landroid/widget/Switch;

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "QUERY_ALL"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2500
    :cond_f
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v1, :cond_10

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFixCollisions:Landroid/widget/Switch;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "Fix Collisions"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2501
    :cond_10
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swDeepLinks:Landroid/widget/Switch;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "No DeepLinks"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2502
    :cond_11
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swShrinkAbi:Landroid/widget/Switch;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, "Single ABI Shrink"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2503
    :cond_12
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAndroidId:Landroid/widget/Switch;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "Unique ID"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2504
    :cond_13
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofInstaller:Landroid/widget/Switch;

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "Play Installer"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2505
    :cond_14
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swSpoofSignature:Landroid/widget/Switch;

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v1, "Sig Spoof"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2506
    :cond_15
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAudio:Landroid/widget/Switch;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "Keep Music"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2507
    :cond_16
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swFlagSecure:Landroid/widget/Switch;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "Allow Shots"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2508
    :cond_17
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swNoAds:Landroid/widget/Switch;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v1, "No Ads"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2509
    :cond_18
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->swAlignSo:Landroid/widget/Switch;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v1, "16KB .so"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2510
    :cond_19
    const-string v1, "\n\u2022 Patches: "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v0, "Manifest Only"

    goto :goto_3

    :cond_1a
    const-string v1, ", "

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2511
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->summaryDiffTv:Landroid/widget/TextView;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1b
    :goto_4
    return-void
.end method

.method private updateConflictLabel(Ljava/lang/String;)V
    .locals 3

    .line 2515
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pkgInput:Landroid/widget/EditText;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 2516
    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2517
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, v0

    .line 2518
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 2519
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    move p1, v1

    :goto_1
    const/16 v2, 0x8

    if-nez v0, :cond_4

    .line 2521
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    .line 2522
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v0, :cond_3

    .line 2523
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " (auto-fixing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspected:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " provider conflicts)."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    const-string v0, "."

    :goto_2
    const-string v1, "Available \u2014 installs cleanly"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2521
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2524
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2525
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpFreeIdChip:Landroid/widget/TextView;

    if-eqz p0, :cond_6

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 2531
    :cond_4
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    .line 2527
    const-string p1, "Updates existing Mahaan-signed app in place (keeps data)."

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2528
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2529
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpFreeIdChip:Landroid/widget/TextView;

    if-eqz p0, :cond_6

    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 2531
    :cond_5
    const-string p1, "Different key installed on device \u2014 use \'Uninstall & Install\' or auto-bump to a new clone ID."

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2532
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->conflictTv:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2533
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->bumpFreeIdChip:Landroid/widget/TextView;

    if-eqz p0, :cond_6

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    :goto_3
    return-void
.end method

.method private updateModeButtons()V
    .locals 6

    .line 2330
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    .line 2331
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v1, :cond_0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    :goto_0
    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x22

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v5

    .line 2330
    invoke-static {v1, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2332
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->replaceTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    const/4 v3, -0x1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2333
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    .line 2334
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    goto :goto_2

    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    :goto_2
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->dp(I)I

    move-result v2

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v4

    .line 2333
    invoke-static {v1, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2335
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->cloneTab:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isCloneMode:Z

    if-eqz v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    :goto_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private writeTempCustomIconIfSet()Ljava/lang/String;
    .locals 6

    .line 2649
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 2650
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "studio_icon_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ".png"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2651
    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 2652
    :try_start_1
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->customIconBmp:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v4, 0x5f

    invoke-virtual {p0, v3, v4, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 2653
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2654
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    .line 2651
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-object v1
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 469
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1005

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 470
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 471
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->loadCustomIconFromUri(Landroid/net/Uri;)V

    return-void

    :cond_0
    const/16 v0, 0x1006

    if-ne p1, v0, :cond_1

    if-ne p2, v1, :cond_1

    if-eqz p3, :cond_1

    .line 472
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 473
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingSaveFile:Ljava/io/File;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 474
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->pendingSaveFile:Ljava/io/File;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->saveBuiltFileToUri(Ljava/io/File;Landroid/net/Uri;)V

    return-void

    :cond_1
    const/16 p2, 0x1007

    if-ne p1, p2, :cond_2

    const/4 p1, 0x1

    const/4 p2, 0x3

    .line 477
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->checkPendingUninstallRetry(ZI)V

    :cond_2
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 11

    .line 249
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->applyActivityTheme(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 252
    :catchall_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 254
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 255
    const-string v1, "Patch & Clone Studio"

    const-string v2, "display_title"

    const-string v3, "preset_app_label"

    const-string v4, "preset_target_pkg"

    const-string v5, "quick_clone"

    const-string v6, "is_split"

    const/4 v7, 0x0

    const-string v8, ""

    if-eqz p1, :cond_3

    .line 256
    const-string v9, "active_jobs"

    invoke-virtual {p1, v9}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    if-eqz v9, :cond_0

    .line 257
    iget-object v10, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-interface {v10, v9}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 258
    :cond_0
    const-string v9, "src_path"

    invoke-virtual {p1, v9, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 259
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iput-object v10, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    .line 260
    :cond_1
    const-string v9, "split_paths"

    invoke-virtual {p1, v9}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 261
    iget-object v10, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 262
    :cond_2
    const-string v9, "temp_bundle_dir"

    invoke-virtual {p1, v9, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    .line 263
    const-string v9, "src_is_temp"

    invoke-virtual {p1, v9, v7}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcIsTempFile:Z

    .line 264
    invoke-virtual {p1, v6, v7}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    .line 265
    invoke-virtual {p1, v5, v7}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iput-boolean v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->quickCloneStart:Z

    .line 266
    invoke-virtual {p1, v4, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    .line 267
    invoke-virtual {p1, v3, v8}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetAppLabel:Ljava/lang/String;

    .line 268
    invoke-virtual {p1, v2, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    goto :goto_1

    .line 270
    :cond_3
    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    if-nez p1, :cond_4

    .line 271
    iput-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    .line 272
    :cond_4
    invoke-virtual {v0, v6, v7}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    .line 273
    invoke-virtual {v0, v5, v7}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->quickCloneStart:Z

    .line 274
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 275
    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_5

    .line 276
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_5
    move-object p1, v8

    :goto_0
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 277
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    :cond_6
    iput-object v8, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetAppLabel:Ljava/lang/String;

    .line 279
    :goto_1
    invoke-static {}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->newSeed()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->currentSpoofSeed:Ljava/lang/String;

    .line 281
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildSkeletonUi()V

    .line 282
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->configureSystemBars()V

    .line 283
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->registerStudioReceivers()V

    const/4 p1, 0x1

    .line 285
    invoke-direct {p0, v0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->handleStudioLaunchIntent(Landroid/content/Intent;Z)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 441
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->receiversRegistered:Z

    if-eqz v0, :cond_0

    .line 443
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->studioReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 446
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->receiversRegistered:Z

    .line 448
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcIsTempFile:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    .line 450
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 451
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 452
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 453
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->deleteDirRecursive(Ljava/io/File;)V

    .line 455
    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .line 290
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_0

    .line 292
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    const/4 v0, 0x0

    .line 293
    invoke-direct {p0, p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->handleStudioLaunchIntent(Landroid/content/Intent;Z)V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 0

    .line 435
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityPaused(Landroid/app/Activity;)V

    .line 436
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 400
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->onResume(Landroid/app/Activity;)V

    .line 401
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityResumed(Landroid/app/Activity;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    .line 402
    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->checkPendingUninstallRetry(ZI)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 385
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 386
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->activeJobIds:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v1, "active_jobs"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 387
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcApkFile:Ljava/io/File;

    if-eqz v0, :cond_0

    const-string v1, "src_path"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->splitApkPaths:Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string v1, "split_paths"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 389
    const-string v0, "temp_bundle_dir"

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->tempBundleCleanupDir:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    const-string v0, "src_is_temp"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->srcIsTempFile:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 391
    const-string v0, "is_split"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->isSplitApk:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 392
    const-string v0, "quick_clone"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->quickCloneStart:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 393
    const-string v0, "preset_target_pkg"

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetTargetPkg:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    const-string v0, "preset_app_label"

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->presetAppLabel:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    const-string v0, "display_title"

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->displayTitle:Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
