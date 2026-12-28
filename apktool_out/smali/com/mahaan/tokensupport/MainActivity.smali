.class public Lcom/mahaan/tokensupport/MainActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;,
        Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;
    }
.end annotation


# static fields
.field private static final ACTION_QUICK_LOGIN:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_QUICK_LOGIN"

.field private static final ACTION_QUICK_OPEN:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_QUICK_OPEN"

.field private static final ACTION_SHORTCUT_OPEN_PKG:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_SHORTCUT_OPEN_PKG"

.field private static final EXTRA_SHORTCUT_PKG:Ljava/lang/String; = "shortcut_pkg"

.field private static final FILTER_ALL:I = 0x0

.field private static final FILTER_FAVS:I = 0x3

.field private static final FILTER_NEEDS_PATCH:I = 0x2

.field private static final FILTER_READY:I = 0x1

.field private static final FILTER_WORKSPACE:I = 0x4

.field private static final GMAIL_FILTER_ALL:I = 0x0

.field private static final GMAIL_FILTER_CUSTOM_AUD:I = 0x3

.field private static final GMAIL_FILTER_EXPIRING:I = 0x2

.field private static final GMAIL_FILTER_HEALTHY:I = 0x1

.field private static final MAX_LOG_LINES:I = 0x78

.field private static final REQ_EXPORT_FILE:I = 0x3ea

.field private static final REQ_EXPORT_VAULT_JSON:I = 0x3ed

.field private static final REQ_IMPORT_VAULT_JSON:I = 0x3ee

.field private static final REQ_INSPECT_EXTERNAL_APK:I = 0x3f2

.field private static final REQ_INSTALL_EXTERNAL_APK:I = 0x3f3

.field private static final REQ_NOTIF_PERM:I = 0x3e9

.field private static final REQ_PICK_FOLDER_TREE:I = 0x3f1

.field private static final REQ_PICK_PATCH_APK:I = 0x3eb

.field private static final REQ_SAVE_BUILT_APK:I = 0x3ec

.field private static final REQ_UNINSTALL_ONLY:I = 0x3f0

.field private static final REQ_UNINSTALL_THEN_INSTALL:I = 0x3ef

.field private static final TAB_APPS:I = 0x0

.field private static final TAB_GMAIL:I = 0x1

.field private static final TAB_PATCH:I = 0x2

.field private static final TAB_TOOLS:I = 0x3


# instance fields
.field private activeAppFilter:I

.field private activeWorkspaceFilter:Ljava/lang/String;

.field private appActionHost:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field private appSearchQuery:Ljava/lang/String;

.field private appSortMode:I

.field private appsFilterRow:Landroid/widget/LinearLayout;

.field private appsFleetStrip:Landroid/widget/LinearLayout;

.field private batchActionBar:Landroid/widget/LinearLayout;

.field private final batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

.field private cachedAccountCount:I

.field private cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

.field private compactAppCards:Z

.field private compactChip:Landroid/widget/TextView;

.field private currentApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field private currentTab:I

.field private dismissedClipboardToken:Ljava/lang/String;

.field private final eventReceiver:Landroid/content/BroadcastReceiver;

.field private gmailAccountsContainer:Landroid/widget/LinearLayout;

.field private gmailBatchBar:Landroid/widget/LinearLayout;

.field private final gmailCardTicks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;",
            ">;"
        }
    .end annotation
.end field

.field private gmailClipboardContainer:Landroid/widget/LinearLayout;

.field private gmailCountTitle:Landroid/widget/TextView;

.field private gmailFilterMode:I

.field private gmailFilterRow:Landroid/widget/LinearLayout;

.field private gmailHealthSub:Landroid/widget/TextView;

.field private gmailRefreshExpiringBtn:Landroid/widget/TextView;

.field private gmailSearchBar:Lcom/mahaan/tokensupport/UiKit$SearchBar;

.field private gmailSearchQuery:Ljava/lang/String;

.field private guidedCard:Landroid/widget/LinearLayout;

.field private headerActionBtn:Landroid/widget/TextView;

.field private headerSubView:Landroid/widget/TextView;

.field private lastHandledAutoOpenSeq:J

.field private logBodyWrap:Landroid/widget/LinearLayout;

.field private final logLines:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private logToggleBtn:Landroid/widget/TextView;

.field private logView:Landroid/widget/TextView;

.field private multiSelectMode:Z

.field private navBadges:[Landroid/widget/TextView;

.field private navIcons:[Landroid/widget/ImageView;

.field private navLabels:[Landroid/widget/TextView;

.field private navTabs:[Landroid/widget/LinearLayout;

.field private patchActiveContainer:Landroid/widget/LinearLayout;

.field private patchBuiltContainer:Landroid/widget/LinearLayout;

.field private patchController:Lcom/mahaan/tokensupport/PatchDialogController;

.field private patchLiveBar:Landroid/widget/ProgressBar;

.field private patchLiveStatusTv:Landroid/widget/TextView;

.field private patchLiveTitleTv:Landroid/widget/TextView;

.field private patchQueueContainer:Landroid/widget/LinearLayout;

.field private patchUpdatesContainer:Landroid/widget/LinearLayout;

.field private pendingInstallApkAfterUninstall:Ljava/io/File;

.field private pendingLaunchAfterLoginPkg:Ljava/lang/String;

.field private pendingQuickOpen:Z

.field private pendingSaveBuiltApk:Ljava/io/File;

.field private pendingUninstallPkg:Ljava/lang/String;

.field private pendingUninstallReqCode:I

.field private receiverRegistered:Z

.field private scanInProgress:Z

.field private selectModeChip:Landroid/widget/TextView;

.field private sortChip:Landroid/widget/TextView;

.field private statusActionBtn:Landroid/widget/TextView;

.field private statusAvatarHost:Landroid/widget/FrameLayout;

.field private statusNextBtn:Landroid/widget/TextView;

.field private statusPillCard:Landroid/widget/LinearLayout;

.field private statusSubTv:Landroid/widget/TextView;

.field private statusSwitchBtn:Landroid/widget/TextView;

.field private statusTitleTv:Landroid/widget/TextView;

.field private supportPrefs:Landroid/content/SharedPreferences;

.field private tabScrolls:[Landroid/widget/ScrollView;

.field private targetContainer:Landroid/widget/LinearLayout;

.field private tickerActive:Z

.field private toolsAccentRow:Landroid/widget/LinearLayout;

.field private toolsBrowserIcon:Landroid/widget/ImageView;

.field private toolsBrowserRow:Landroid/widget/LinearLayout;

.field private toolsBrowserSub:Landroid/widget/TextView;

.field private toolsClientIdSub:Landroid/widget/TextView;

.field private toolsProviderStatusTv:Landroid/widget/TextView;

.field private toolsPullsContainer:Landroid/widget/LinearLayout;

.field private toolsStorageSubTv:Landroid/widget/TextView;

.field private toolsThemeRow:Landroid/widget/LinearLayout;

.field private ttlFill:Landroid/view/View;

.field private ttlSpacer:Landroid/view/View;

.field private final ttlTicker:Ljava/lang/Runnable;

.field private ttlTrack:Landroid/widget/LinearLayout;

.field private final ui:Landroid/os/Handler;

.field private vaultHost:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

.field private final vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 93
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 128
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    .line 129
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->logLines:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 132
    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    const/4 v1, 0x4

    .line 137
    new-array v2, v1, [Landroid/widget/ScrollView;

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->tabScrolls:[Landroid/widget/ScrollView;

    .line 138
    new-array v2, v1, [Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navTabs:[Landroid/widget/LinearLayout;

    .line 139
    new-array v2, v1, [Landroid/widget/ImageView;

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navIcons:[Landroid/widget/ImageView;

    .line 140
    new-array v2, v1, [Landroid/widget/TextView;

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navLabels:[Landroid/widget/TextView;

    .line 141
    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->navBadges:[Landroid/widget/TextView;

    .line 172
    new-instance v1, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;-><init>()V

    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    .line 173
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailCardTicks:Ljava/util/List;

    .line 206
    new-instance v1, Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;-><init>()V

    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    .line 212
    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallReqCode:I

    .line 214
    const-string v1, ""

    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->dismissedClipboardToken:Ljava/lang/String;

    .line 216
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    const/4 v2, 0x0

    .line 217
    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 218
    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedAccountCount:I

    const-wide/16 v2, -0x1

    .line 219
    iput-wide v2, p0, Lcom/mahaan/tokensupport/MainActivity;->lastHandledAutoOpenSeq:J

    .line 220
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->receiverRegistered:Z

    .line 221
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->tickerActive:Z

    .line 222
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->scanInProgress:Z

    .line 223
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    .line 224
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingQuickOpen:Z

    .line 225
    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    .line 226
    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->appSortMode:I

    .line 227
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    .line 228
    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    .line 229
    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    .line 230
    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    .line 231
    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    .line 233
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$1;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ttlTicker:Ljava/lang/Runnable;

    .line 242
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$2;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->eventReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public static synthetic access$000(Lcom/mahaan/tokensupport/MainActivity;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/MainActivity;->tickerActive:Z

    return p0
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateCountdownOnly()V

    return-void
.end method

.method public static synthetic access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/MainActivity;->launchUninstall(Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method

.method public static synthetic access$10000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$10100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->launchExportVaultDocument(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$10200(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->shortenEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$10300(Lcom/mahaan/tokensupport/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppVersionName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$10400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Z
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->assetExists(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$10500(Lcom/mahaan/tokensupport/MainActivity;)J
    .locals 2

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->measurePatcherTempBytes()J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic access$1100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveStatusTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$1200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public static synthetic access$1300(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveTitleTv:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$1400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/PatchDialogController;
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getPatchController()Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$1500(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->onHeaderActionClick()V

    return-void
.end method

.method public static synthetic access$1600(Lcom/mahaan/tokensupport/MainActivity;I)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->switchTab(I)V

    return-void
.end method

.method public static synthetic access$1700(Landroid/view/WindowInsets;)I
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->getLegacyTopInset(Landroid/view/WindowInsets;)I

    move-result p0

    return p0
.end method

.method public static synthetic access$1800(Landroid/view/WindowInsets;)I
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->getLegacyBottomInset(Landroid/view/WindowInsets;)I

    move-result p0

    return p0
.end method

.method public static synthetic access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->startLogin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method public static synthetic access$2000(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiOnly()V

    return-void
.end method

.method public static synthetic access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$2200(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    return-object p0
.end method

.method public static synthetic access$2302(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic access$2402(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    return-object p1
.end method

.method public static synthetic access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic access$2600(Lcom/mahaan/tokensupport/MainActivity;)I
    .locals 0

    .line 93
    iget p0, p0, Lcom/mahaan/tokensupport/MainActivity;->appSortMode:I

    return p0
.end method

.method public static synthetic access$2602(Lcom/mahaan/tokensupport/MainActivity;I)I
    .locals 0

    .line 93
    iput p1, p0, Lcom/mahaan/tokensupport/MainActivity;->appSortMode:I

    return p1
.end method

.method public static synthetic access$2700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/content/SharedPreferences;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static synthetic access$2800(I)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->sortChipLabel(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$2900(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->sortChip:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiAndAutoOpen()V

    return-void
.end method

.method public static synthetic access$3000(Lcom/mahaan/tokensupport/MainActivity;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    return p0
.end method

.method public static synthetic access$3002(Lcom/mahaan/tokensupport/MainActivity;Z)Z
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    return p1
.end method

.method public static synthetic access$3100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->compactChip:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$3200(Lcom/mahaan/tokensupport/MainActivity;I)I
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method public static synthetic access$3300(Lcom/mahaan/tokensupport/MainActivity;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    return p0
.end method

.method public static synthetic access$3302(Lcom/mahaan/tokensupport/MainActivity;Z)Z
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    return p1
.end method

.method public static synthetic access$3400(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->selectModeChip:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$3500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->showBrowserPickerForLogin(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$3600(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->showPasteTokenDialog()V

    return-void
.end method

.method public static synthetic access$3700(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->startBatchRefreshExpiring()V

    return-void
.end method

.method public static synthetic access$3802(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$3900(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshGmailTab()V

    return-void
.end method

.method public static synthetic access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$4000(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->launchPickApkDocumentAction()V

    return-void
.end method

.method public static synthetic access$4100(Lcom/mahaan/tokensupport/MainActivity;I)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->launchPickDocumentForReq(I)V

    return-void
.end method

.method public static synthetic access$4200(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->showDefaultBrowserSetting()V

    return-void
.end method

.method public static synthetic access$4300(Lcom/mahaan/tokensupport/MainActivity;Z)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->startCaptureService(Z)V

    return-void
.end method

.method public static synthetic access$4400(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->showClientIdDialog()V

    return-void
.end method

.method public static synthetic access$4500(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->showExtractClientIdFromAppDialog()V

    return-void
.end method

.method public static synthetic access$4600(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->showCloneMatrixDialog()V

    return-void
.end method

.method public static synthetic access$4700(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->runDeepDiagnosticsDialog()V

    return-void
.end method

.method public static synthetic access$4800(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->cleanupPatcherTempDirs()V

    return-void
.end method

.method public static synthetic access$4900(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsStorageSummary()V

    return-void
.end method

.method public static synthetic access$500(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateStatusCard()V

    return-void
.end method

.method public static synthetic access$5000(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->runProviderSelfTest()V

    return-void
.end method

.method public static synthetic access$5100(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->promptExportVaultOptions()V

    return-void
.end method

.method public static synthetic access$5200(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->launchImportVaultJson()V

    return-void
.end method

.method public static synthetic access$5300(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->clearSavedTokenPrompt()V

    return-void
.end method

.method public static synthetic access$5400(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$5500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$5600(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/LinkedList;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->logLines:Ljava/util/LinkedList;

    return-object p0
.end method

.method public static synthetic access$5700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->logBodyWrap:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$5800(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->logToggleBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method public static synthetic access$5900(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->selectedPackages()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$600(Lcom/mahaan/tokensupport/MainActivity;)I
    .locals 0

    .line 93
    iget p0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    return p0
.end method

.method public static synthetic access$6000(Lcom/mahaan/tokensupport/MainActivity;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/MainActivity;->scanInProgress:Z

    return p0
.end method

.method public static synthetic access$6002(Lcom/mahaan/tokensupport/MainActivity;Z)Z
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/MainActivity;->scanInProgress:Z

    return p1
.end method

.method public static synthetic access$6100(Lcom/mahaan/tokensupport/MainActivity;)Z
    .locals 0

    .line 93
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingQuickOpen:Z

    return p0
.end method

.method public static synthetic access$6102(Lcom/mahaan/tokensupport/MainActivity;Z)Z
    .locals 0

    .line 93
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingQuickOpen:Z

    return p1
.end method

.method public static synthetic access$6200(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->openSelectedAction()V

    return-void
.end method

.method public static synthetic access$6300(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackage(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$6400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/ui/BatchRefreshManager;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    return-object p0
.end method

.method public static synthetic access$6500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->importManualToken(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$6602(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->dismissedClipboardToken:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$6700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailClipboardContainer:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic access$6900(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->showJwtInspectorForAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    return-void
.end method

.method public static synthetic access$700(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsPulls()V

    return-void
.end method

.method public static synthetic access$7000(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->showEditNicknameDialog(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    return-void
.end method

.method public static synthetic access$7102(Lcom/mahaan/tokensupport/MainActivity;I)I
    .locals 0

    .line 93
    iput p1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    return p1
.end method

.method public static synthetic access$7300(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveApkPathForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$7400(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->confirmAndEnqueueBatchFix(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic access$7500(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->openPatcherForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public static synthetic access$7600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->installApkWithConflictGuard(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$7700(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->shareBuiltApkFile(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic access$7800(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->saveBuiltApkPrompt(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic access$7900(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsTab()V

    return-void
.end method

.method public static synthetic access$800(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTargets()V

    return-void
.end method

.method public static synthetic access$8000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$8100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->recordCrashToDisk(Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic access$8200(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshGuidedCard()V

    return-void
.end method

.method public static synthetic access$8300(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateHeaderContext()V

    return-void
.end method

.method public static synthetic access$8400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$8500(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->openAppBottomSheet(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public static synthetic access$8600(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateBatchActionBar()V

    return-void
.end method

.method public static synthetic access$8700(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->showAppBindingSheet(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public static synthetic access$8802(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingLaunchAfterLoginPkg:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$8902(Lcom/mahaan/tokensupport/MainActivity;I)I
    .locals 0

    .line 93
    iput p1, p0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    return p1
.end method

.method public static synthetic access$900(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V

    return-void
.end method

.method public static synthetic access$9002(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic access$9100(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->batchPinGmailSheet(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic access$9200(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->batchPatchFirstSelected(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic access$9300(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->enqueueBatchFixAll(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic access$9400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->verifyTokenAndLaunch(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic access$9500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackageNow(Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V

    return-void
.end method

.method public static synthetic access$9600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->installBuiltApkFile(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic access$9700(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->renderBatchRefreshBar()V

    return-void
.end method

.method public static synthetic access$9800(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;ILjava/io/File;I)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mahaan/tokensupport/MainActivity;->checkMainUninstallCompleted(Ljava/lang/String;ILjava/io/File;I)V

    return-void
.end method

.method public static synthetic access$9900(Lcom/mahaan/tokensupport/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 93
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->readClipboardText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private addGmailFilterChip(Ljava/lang/String;I)V
    .locals 3

    .line 2086
    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    if-ne v0, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2087
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    .line 2088
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    :goto_1
    if-eqz v0, :cond_2

    const/4 v0, -0x1

    goto :goto_2

    .line 2089
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v0

    .line 2087
    :goto_2
    invoke-static {p0, v1, p1, v2, v0}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$63;

    invoke-direct {v0, p0, p2}, Lcom/mahaan/tokensupport/MainActivity$63;-><init>(Lcom/mahaan/tokensupport/MainActivity;I)V

    .line 2090
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private addGuideStep(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 7

    .line 1751
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 1752
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 1753
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v0, 0x4

    .line 1754
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {v1, v6, v2, v6, v0}, Landroid/view/View;->setPadding(IIII)V

    if-eqz p4, :cond_0

    const/4 v0, 0x1

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    const/high16 v3, 0x41480000    # 12.5f

    move-object v0, p0

    move-object v2, p2

    move v4, p3

    .line 1755
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    .line 1756
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v6, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_1

    .line 1758
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result p0

    const/4 p2, -0x1

    const-string p3, "Go \u2192"

    invoke-static {v0, v1, p3, p0, p2}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    new-instance p2, Lcom/mahaan/tokensupport/MainActivity$53;

    invoke-direct {p2, v0, p4}, Lcom/mahaan/tokensupport/MainActivity$53;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/Runnable;)V

    .line 1759
    invoke-virtual {p0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1766
    :cond_1
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addHomeFilterChip(Ljava/lang/String;I)V
    .locals 3

    .line 3318
    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    if-ne v0, p2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 3319
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->appsFilterRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    .line 3321
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v2

    :goto_1
    if-eqz v0, :cond_2

    const/4 v0, -0x1

    goto :goto_2

    .line 3322
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v0

    .line 3319
    :goto_2
    invoke-static {p0, v1, p1, v2, v0}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$98;

    invoke-direct {v0, p0, p2}, Lcom/mahaan/tokensupport/MainActivity$98;-><init>(Lcom/mahaan/tokensupport/MainActivity;I)V

    .line 3323
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private addWorkspaceFilterChip(Ljava/lang/String;)V
    .locals 4

    .line 3334
    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 3335
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->appsFilterRow:Landroid/widget/LinearLayout;

    const-string v2, "#"

    .line 0
    invoke-static {v2, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v0, :cond_1

    .line 3337
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    :goto_1
    if-eqz v0, :cond_2

    const/4 v0, -0x1

    goto :goto_2

    .line 3338
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v0

    .line 3335
    :goto_2
    invoke-static {p0, v1, v2, v3, v0}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$99;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/MainActivity$99;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 3339
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private applySystemBarIconStyle()V
    .locals 2

    .line 2722
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2723
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2725
    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/WindowInsetsController;)V

    .line 2726
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 p0, 0x10

    .line 2727
    :goto_0
    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/WindowInsetsController;I)V

    :cond_1
    return-void
.end method

.method private assetExists(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    .line 4455
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    if-eqz p0, :cond_1

    .line 4457
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return p1

    :catchall_0
    return v0
.end method

.method private batchPatchFirstSelected(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3409
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 3410
    iget-object v2, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 3411
    :cond_1
    iget-object v2, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v3, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v2, v3, :cond_2

    .line 3412
    invoke-static {v1}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3414
    :cond_2
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->openPatcherForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void

    .line 3418
    :cond_3
    const-string p1, "All selected apps are already on v12."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private batchPinGmailSheet(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3405
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->batchPinGmailSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/util/List;)V

    return-void
.end method

.method private buildAppsTab(Landroid/widget/FrameLayout;)V
    .locals 16

    move-object/from16 v0, p0

    .line 665
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 666
    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 667
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 668
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v8, 0x6

    .line 669
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/4 v9, 0x0

    invoke-virtual {v7, v9, v2, v9, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 670
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 671
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->tabScrolls:[Landroid/widget/ScrollView;

    aput-object v1, v2, v9

    move-object/from16 v2, p1

    .line 672
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 675
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusPillCard:Landroid/widget/LinearLayout;

    const/16 v10, 0xc

    .line 676
    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v11, 0xa

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 677
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 678
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 679
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 680
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusPillCard:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 682
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusAvatarHost:Landroid/widget/FrameLayout;

    .line 683
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x26

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 684
    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v9, v9, v2, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 685
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusAvatarHost:Landroid/widget/FrameLayout;

    invoke-virtual {v12, v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 687
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 688
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 689
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v2, v9, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 690
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const-string v2, "Not logged in"

    const/high16 v3, 0x41580000    # 13.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusTitleTv:Landroid/widget/TextView;

    .line 691
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 692
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusTitleTv:Landroid/widget/TextView;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 693
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "Tap Login to connect Gmail"

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSubTv:Landroid/widget/TextView;

    .line 694
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 695
    invoke-virtual {v12, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 697
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Switch"

    invoke-static {v0, v12, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSwitchBtn:Landroid/widget/TextView;

    .line 698
    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 699
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSwitchBtn:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 700
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSwitchBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$8;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$8;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 727
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Next"

    invoke-static {v0, v12, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusNextBtn:Landroid/widget/TextView;

    .line 728
    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v1, v3, v4, v5, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 729
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusNextBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 730
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusNextBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$9;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$9;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 744
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    const-string v3, "Login"

    const/4 v4, -0x1

    invoke-static {v0, v12, v3, v1, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    .line 745
    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v1, v3, v5, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 746
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$10;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$10;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 754
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusPillCard:Landroid/widget/LinearLayout;

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$11;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$11;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 781
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    .line 782
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 783
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    const/4 v5, 0x3

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-static {v3, v5, v9, v9}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 784
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x4

    .line 785
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 786
    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v9, v5, v9, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 787
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->statusPillCard:Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v12, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 788
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlFill:Landroid/view/View;

    .line 789
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v9, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 790
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlSpacer:Landroid/view/View;

    .line 791
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, 0x0

    invoke-direct {v12, v9, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 794
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    .line 795
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 797
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    .line 798
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 799
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 800
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v5

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v8

    invoke-static {v5, v12, v14, v8}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 801
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v1, v5, v8, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 802
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 804
    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    const/4 v8, 0x2

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v1, v5, v11, v12, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 805
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/view/View;->setVisibility(I)V

    .line 806
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 809
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 810
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 811
    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v1, v5, v8, v11, v12}, Landroid/view/View;->setPadding(IIII)V

    .line 812
    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 814
    const-string v5, "Search apps, packages, or Gmail..."

    invoke-static {v0, v1, v5}, Lcom/mahaan/tokensupport/UiKit;->createSearchBar(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Lcom/mahaan/tokensupport/UiKit$SearchBar;

    move-result-object v5

    .line 815
    iget-object v5, v5, Lcom/mahaan/tokensupport/UiKit$SearchBar;->input:Landroid/widget/EditText;

    new-instance v8, Lcom/mahaan/tokensupport/MainActivity$12;

    invoke-direct {v8, v0}, Lcom/mahaan/tokensupport/MainActivity$12;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 831
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 832
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 833
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 834
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 836
    new-instance v1, Landroid/widget/HorizontalScrollView;

    invoke-direct {v1, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 837
    invoke-virtual {v1, v9}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 838
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v8, v9, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 839
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFilterRow:Landroid/widget/LinearLayout;

    .line 840
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 841
    iget-object v8, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFilterRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v8}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 842
    invoke-virtual {v5, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 844
    iget v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appSortMode:I

    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->sortChipLabel(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v8

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v11

    invoke-static {v0, v5, v1, v8, v11}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->sortChip:Landroid/widget/TextView;

    .line 845
    new-instance v8, Lcom/mahaan/tokensupport/MainActivity$13;

    invoke-direct {v8, v0}, Lcom/mahaan/tokensupport/MainActivity$13;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 856
    iget-boolean v1, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v1, :cond_0

    const-string v8, "Compact \u2713"

    goto :goto_0

    :cond_0
    const-string v8, "Cards"

    :goto_0
    if-eqz v1, :cond_1

    .line 857
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    .line 858
    :goto_1
    iget-boolean v11, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v11, :cond_2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v11

    goto :goto_2

    :cond_2
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v11

    .line 855
    :goto_2
    invoke-static {v0, v5, v8, v1, v11}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->compactChip:Landroid/widget/TextView;

    .line 859
    new-instance v8, Lcom/mahaan/tokensupport/MainActivity$14;

    invoke-direct {v8, v0}, Lcom/mahaan/tokensupport/MainActivity$14;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 874
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v8

    const-string v11, "Select"

    invoke-static {v0, v5, v11, v1, v8}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->selectModeChip:Landroid/widget/TextView;

    .line 875
    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$15;

    invoke-direct {v5, v0}, Lcom/mahaan/tokensupport/MainActivity$15;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 888
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    .line 889
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 890
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 891
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    .line 892
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowActive(Landroid/content/Context;)I

    move-result v5

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v12

    .line 891
    invoke-static {v5, v8, v11, v12}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 893
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    const/4 v8, 0x6

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v1, v5, v11, v12, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 894
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 896
    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v4, v5, v8, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 897
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 898
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    .line 901
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 902
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v9, v4, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 903
    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildGmailTab(Landroid/widget/FrameLayout;)V
    .locals 13

    .line 908
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 909
    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 910
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 911
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v7, 0x6

    .line 912
    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/4 v8, 0x0

    invoke-virtual {v2, v8, v3, v8, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 913
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 914
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->tabScrolls:[Landroid/widget/ScrollView;

    aput-object v1, v3, v6

    .line 915
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 917
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 918
    const-string v3, "GMAIL ACCOUNTS"

    invoke-static {p0, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 919
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const/4 v4, -0x1

    const-string v5, "+ Login New Gmail"

    invoke-static {p0, v1, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$16;

    invoke-direct {v4, p0}, Lcom/mahaan/tokensupport/MainActivity$16;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 920
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 927
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 928
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v9, 0x4

    .line 929
    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 930
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 933
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    .line 932
    const-string v10, "Choose Browser"

    invoke-static {p0, v3, v10, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 934
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 935
    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$17;

    invoke-direct {v5, p0}, Lcom/mahaan/tokensupport/MainActivity$17;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 943
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    .line 942
    const-string v12, "Paste Link / JWT"

    invoke-static {p0, v3, v12, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 944
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    .line 945
    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-virtual {v4, v12, v8, v8, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 946
    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 947
    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$18;

    invoke-direct {v4, p0}, Lcom/mahaan/tokensupport/MainActivity$18;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 954
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailClipboardContainer:Landroid/widget/LinearLayout;

    .line 955
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 956
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailClipboardContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 958
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailBatchBar:Landroid/widget/LinearLayout;

    .line 959
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 960
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailBatchBar:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 961
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailBatchBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 963
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 964
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 965
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 966
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 967
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 969
    const-string v3, "SAVED ACCOUNTS (0)"

    invoke-static {p0, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailCountTitle:Landroid/widget/TextView;

    .line 970
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 973
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    .line 972
    const-string v10, "\u21bb Fix Expiring"

    invoke-static {p0, v2, v10, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailRefreshExpiringBtn:Landroid/widget/TextView;

    .line 974
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 975
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailRefreshExpiringBtn:Landroid/widget/TextView;

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$19;

    invoke-direct {v4, p0}, Lcom/mahaan/tokensupport/MainActivity$19;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 982
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Auto-Assign"

    invoke-static {p0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$20;

    invoke-direct {v4, p0}, Lcom/mahaan/tokensupport/MainActivity$20;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 983
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 994
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Purge Expired"

    invoke-static {p0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$21;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/MainActivity$21;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 995
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1004
    const-string v2, "Search email or nickname..."

    invoke-static {p0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->createSearchBar(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Lcom/mahaan/tokensupport/UiKit$SearchBar;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchBar:Lcom/mahaan/tokensupport/UiKit$SearchBar;

    .line 1005
    iget-object v2, v2, Lcom/mahaan/tokensupport/UiKit$SearchBar;->input:Landroid/widget/EditText;

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$22;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/MainActivity$22;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1021
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, ""

    const/high16 v3, 0x41300000    # 11.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailHealthSub:Landroid/widget/TextView;

    const/4 v3, 0x2

    .line 1022
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v8, v4, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1024
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, p0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1025
    invoke-virtual {v2, v8}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 1026
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterRow:Landroid/widget/LinearLayout;

    .line 1027
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1028
    iget-object v4, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterRow:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v4, v8, v3, v8, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 1029
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1030
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1032
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    .line 1033
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1034
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildPatchTab(Landroid/widget/FrameLayout;)V
    .locals 10

    .line 1039
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1040
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1041
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1042
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x8

    .line 1043
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x10

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v2, v5, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 1044
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1045
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->tabScrolls:[Landroid/widget/ScrollView;

    const/4 v4, 0x2

    aput-object v0, v2, v4

    .line 1046
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1052
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v7

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v8

    new-instance v9, Lcom/mahaan/tokensupport/MainActivity$23;

    invoke-direct {v9, p0}, Lcom/mahaan/tokensupport/MainActivity$23;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    const v4, 0x7f01000b

    .line 1048
    const-string v5, "Pick Installed App"

    const-string v6, "Browse installed apps with icons, search & shield check"

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/UiKit;->quickTileCard(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    .line 1064
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v7

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v8

    new-instance v9, Lcom/mahaan/tokensupport/MainActivity$24;

    invoke-direct {v9, v2}, Lcom/mahaan/tokensupport/MainActivity$24;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    const v4, 0x7f010005

    .line 1060
    const-string v5, "Pick .APK / Bundle from Storage"

    const-string v6, "Load any downloaded ShareChat or clone APK"

    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/UiKit;->quickTileCard(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    .line 1076
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v7

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v8

    new-instance v9, Lcom/mahaan/tokensupport/MainActivity$25;

    invoke-direct {v9, v2}, Lcom/mahaan/tokensupport/MainActivity$25;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    const v4, 0x7f010011

    .line 1072
    const-string v5, "Scan APK Folder (X-Ray)"

    const-string v6, "Batch inspect APK backups in Downloads or backup folders"

    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/UiKit;->quickTileCard(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    .line 1088
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v7

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v8

    new-instance v9, Lcom/mahaan/tokensupport/MainActivity$26;

    invoke-direct {v9, v2}, Lcom/mahaan/tokensupport/MainActivity$26;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    const v4, 0x7f010012

    .line 1084
    const-string v5, "Inspect External APK / Bundle"

    const-string v6, "Check Client ID, hook v12, v2+v3 cert & conflicts before building"

    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/UiKit;->quickTileCard(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    .line 1100
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v7

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v8

    new-instance v9, Lcom/mahaan/tokensupport/MainActivity$27;

    invoke-direct {v9, v2}, Lcom/mahaan/tokensupport/MainActivity$27;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    const/high16 v4, 0x7f010000

    .line 1096
    const-string v5, "Install .APK / Split .APKS File"

    const-string v6, "Direct installer for standalone APKs & Play split bundles"

    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/UiKit;->quickTileCard(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    .line 1108
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchActiveContainer:Landroid/widget/LinearLayout;

    .line 1109
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1110
    iget-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchActiveContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1112
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchUpdatesContainer:Landroid/widget/LinearLayout;

    .line 1113
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1114
    iget-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchUpdatesContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1116
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchBuiltContainer:Landroid/widget/LinearLayout;

    .line 1117
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1118
    iget-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchBuiltContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1120
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchQueueContainer:Landroid/widget/LinearLayout;

    .line 1121
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1122
    iget-object p0, v2, Lcom/mahaan/tokensupport/MainActivity;->patchQueueContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildToolsTab(Landroid/widget/FrameLayout;)V
    .locals 17

    move-object/from16 v0, p0

    .line 1127
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 1128
    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1129
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1130
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v8, 0x6

    .line 1131
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v9, 0x10

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/4 v10, 0x0

    invoke-virtual {v7, v10, v2, v10, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 1132
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1133
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->tabScrolls:[Landroid/widget/ScrollView;

    const/4 v3, 0x3

    aput-object v1, v2, v3

    move-object/from16 v2, p1

    .line 1134
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1137
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1138
    const-string v2, "APPEARANCE & ACCENT"

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1139
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1140
    invoke-virtual {v2, v10}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 1141
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsThemeRow:Landroid/widget/LinearLayout;

    .line 1142
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1143
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsThemeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1144
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1146
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "Accent Studio Color"

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1147
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1148
    invoke-virtual {v2, v10}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 1149
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsAccentRow:Landroid/widget/LinearLayout;

    .line 1150
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1151
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsAccentRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1152
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsAccentRow:Landroid/widget/LinearLayout;

    const/4 v11, 0x4

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/4 v12, 0x2

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v10, v4, v10, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 1153
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsAccentRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1154
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1155
    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->rebuildThemeChips()V

    .line 1158
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 1159
    const-string v1, "LOGIN & AUTOMATION"

    invoke-static {v0, v13, v1}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1161
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    .line 1162
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1163
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1164
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x1a

    invoke-static {v0, v4}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1165
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    const/16 v14, 0xa

    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 1166
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$28;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$28;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1172
    const-string v1, ""

    const/16 v2, 0x20

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserIcon:Landroid/widget/ImageView;

    .line 1173
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1174
    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v10, v10, v2, v10}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1175
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1177
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1178
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1179
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const-string v2, "Default Login Browser"

    move/from16 v16, v3

    const/high16 v3, 0x41580000    # 13.5f

    move/from16 v14, v16

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 1181
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "System Default"

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserSub:Landroid/widget/TextView;

    .line 1182
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1183
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Change"

    invoke-static {v0, v1, v4, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    .line 1184
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1186
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v10, v10, v10, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1187
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserRow:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1192
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->isUseCustomTabsEnabled(Landroid/content/Context;)Z

    move-result v4

    .line 1193
    const-string v1, "use_custom_tabs"

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Lcom/mahaan/tokensupport/MainActivity;->prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    move v1, v2

    .line 1189
    const-string v2, "In-App Custom Tabs Overlay"

    move-object/from16 v16, v3

    const-string v3, "Keep Google login inside an in-app Chrome/browser sheet"

    move-object v12, v13

    move v13, v1

    move-object v1, v12

    move-object/from16 v12, v16

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    .line 1195
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 1198
    const-string v3, "auto_open"

    invoke-static {v2, v3, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1199
    invoke-direct {v0, v3, v12}, Lcom/mahaan/tokensupport/MainActivity;->prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1195
    const-string v2, "Auto-open selected app after Gmail login"

    const-string v3, "Launches your selected clone as soon as login captures"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    .line 1201
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 1204
    const-string v3, "keep_listener"

    invoke-static {v2, v3, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$29;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$29;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1205
    invoke-direct {v0, v3, v2}, Lcom/mahaan/tokensupport/MainActivity;->prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1201
    const-string v2, "Keep OAuth listener running (:43213)"

    const-string v3, "Keeps local capture service ready in the background"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    .line 1218
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 1221
    const-string v3, "notify_expiry"

    invoke-static {v2, v3, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$30;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$30;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1222
    invoke-direct {v0, v3, v2}, Lcom/mahaan/tokensupport/MainActivity;->prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1218
    const-string v2, "Notify 5m before token expires"

    const-string v3, "Reminder notification before your active token expires"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    .line 1229
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 1232
    const-string v3, "block_expired"

    invoke-static {v2, v3, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    .line 1233
    invoke-direct {v0, v3, v12}, Lcom/mahaan/tokensupport/MainActivity;->prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1229
    const-string v2, "Block expired tokens"

    const-string v3, "Withhold expired tokens instead of passing old JWTs"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    .line 1235
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 1238
    const-string v3, "scan_all_apps"

    invoke-static {v2, v3, v10}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$31;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$31;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1239
    invoke-direct {v0, v3, v2}, Lcom/mahaan/tokensupport/MainActivity;->prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;

    move-result-object v5

    .line 1235
    const-string v2, "Scan all user apps"

    const-string v3, "Find heavily renamed or custom package clones"

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->switchRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/Switch;

    .line 1247
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1248
    const-string v2, "OAUTH CLIENT ID"

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1249
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsClientIdSub:Landroid/widget/TextView;

    .line 1250
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1251
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1252
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v10, v3, v10, v10}, Landroid/view/View;->setPadding(IIII)V

    .line 1253
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1254
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Switch / Add Client ID"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$32;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$32;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1255
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1261
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Extract from App"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$33;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$33;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1262
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1270
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1271
    const-string v2, "STUDIO DIAGNOSTICS & STORAGE"

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1272
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const-string v2, "Checking storage cache..."

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsStorageSubTv:Landroid/widget/TextView;

    .line 1273
    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v10, v10, v10, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1274
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1275
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1276
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1277
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Clone Matrix"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$34;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/MainActivity$34;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1278
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1284
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Diagnostics"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$35;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$35;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1285
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1291
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1292
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1293
    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v10, v3, v10, v10}, Landroid/view/View;->setPadding(IIII)V

    .line 1294
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1295
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Built APKs"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$36;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$36;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1296
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1302
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Sweep Temp"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$37;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$37;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1303
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1312
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1313
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1314
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1315
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1316
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1317
    const-string v3, "PROVIDER HEALTH & RECENT PULLS"

    invoke-static {v0, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1318
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1319
    const-string v3, "Test Now"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0, v2, v3, v4, v13}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$38;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/MainActivity$38;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1320
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1327
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v11, "Clear"

    invoke-static {v0, v2, v11, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$39;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$39;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1328
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1335
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, ""

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsProviderStatusTv:Landroid/widget/TextView;

    .line 1336
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsPullsContainer:Landroid/widget/LinearLayout;

    .line 1337
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1338
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsPullsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1341
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1342
    const-string v2, "VAULT BACKUP & TOKENS"

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1343
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1344
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1345
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1346
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Export Vault"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$40;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$40;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1347
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1353
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Import Vault"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$41;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/MainActivity$41;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1354
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1360
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Clear Tokens"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$42;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$42;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1361
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1369
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1370
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1371
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1372
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1373
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1374
    const-string v3, "ACTIVITY LOG"

    invoke-static {v0, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    .line 1375
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1376
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Copy"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$43;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/MainActivity$43;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1377
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1384
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0, v2, v11, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$44;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/MainActivity$44;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1385
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1392
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Show \u25be"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->logToggleBtn:Landroid/widget/TextView;

    .line 1394
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->logBodyWrap:Landroid/widget/LinearLayout;

    .line 1395
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1396
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->logBodyWrap:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1397
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->logBodyWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1399
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    const/high16 v2, 0x41200000    # 10.0f

    const/4 v4, 0x2

    .line 1400
    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1401
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->logText(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1402
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1403
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v10, v2, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1404
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->logBodyWrap:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1406
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->logToggleBtn:Landroid/widget/TextView;

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$45;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$45;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1415
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1416
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "made by Mahaan  \u2022  v"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->getAppVersionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " Studio"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41300000    # 11.0f

    const/4 v4, 0x2

    .line 1417
    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1418
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v2, 0x11

    .line 1419
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1420
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xa

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {v1, v10, v2, v10, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1421
    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildUi()V
    .locals 20

    move-object/from16 v1, p0

    .line 499
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 500
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 501
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 504
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 505
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 506
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 507
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 509
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerStart(Landroid/content/Context;)I

    move-result v6

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerEnd(Landroid/content/Context;)I

    move-result v8

    filled-new-array {v6, v8}, [I

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 507
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v4, 0x12

    .line 510
    invoke-direct {v1, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xe

    .line 511
    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    .line 512
    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    .line 513
    invoke-virtual {v2, v4, v6, v4, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 514
    new-instance v9, Landroid/view/ViewGroup$LayoutParams;

    const/4 v10, -0x1

    const/4 v11, -0x2

    invoke-direct {v9, v10, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 519
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v12, v3, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 522
    const-string v14, "Mahaan Token Studio"

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 523
    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41a00000    # 20.0f

    const/4 v15, 0x2

    .line 524
    invoke-virtual {v12, v15, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 525
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 526
    invoke-virtual {v9, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 528
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v12, v1, Lcom/mahaan/tokensupport/MainActivity;->headerSubView:Landroid/widget/TextView;

    .line 529
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v5, "Token Support  \u00b7  v"

    invoke-direct {v14, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {v1}, Lcom/mahaan/tokensupport/MainActivity;->getAppVersionName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 530
    iget-object v5, v1, Lcom/mahaan/tokensupport/MainActivity;->headerSubView:Landroid/widget/TextView;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerSub(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 531
    iget-object v5, v1, Lcom/mahaan/tokensupport/MainActivity;->headerSubView:Landroid/widget/TextView;

    const/high16 v12, 0x41380000    # 11.5f

    invoke-virtual {v5, v15, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 532
    iget-object v5, v1, Lcom/mahaan/tokensupport/MainActivity;->headerSubView:Landroid/widget/TextView;

    invoke-virtual {v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 533
    invoke-virtual {v2, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 535
    const-string v5, "\u21bb Scan"

    const v9, 0x33ffffff

    invoke-static {v1, v2, v5, v9, v10}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v1, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    const/high16 v9, 0x41400000    # 12.0f

    .line 536
    invoke-virtual {v5, v15, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 537
    iget-object v5, v1, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    const/16 v9, 0xc

    invoke-direct {v1, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    const/4 v14, 0x7

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v5, v12, v15, v9, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 538
    iget-object v5, v1, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    new-instance v9, Lcom/mahaan/tokensupport/MainActivity$5;

    invoke-direct {v9, v1}, Lcom/mahaan/tokensupport/MainActivity$5;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {v5, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 546
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 547
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v3, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    invoke-virtual {v7, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 551
    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->buildAppsTab(Landroid/widget/FrameLayout;)V

    .line 552
    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->buildGmailTab(Landroid/widget/FrameLayout;)V

    .line 553
    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->buildPatchTab(Landroid/widget/FrameLayout;)V

    .line 554
    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->buildToolsTab(Landroid/widget/FrameLayout;)V

    move v5, v4

    move v4, v6

    .line 557
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 558
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 559
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->navBg(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v9, 0x8

    .line 560
    invoke-direct {v1, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v6, v12}, Landroid/view/View;->setElevation(F)V

    .line 562
    new-instance v12, Landroid/view/View;

    invoke-direct {v12, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 563
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/view/View;->setBackgroundColor(I)V

    .line 564
    new-instance v14, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v14, v10, v15}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v12, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 566
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 567
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v14, 0x6

    .line 568
    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    invoke-virtual {v12, v15, v9, v10, v14}, Landroid/view/View;->setPadding(IIII)V

    .line 569
    invoke-virtual {v6, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const v9, 0x7f01000d

    const v10, 0x7f01000e

    const v14, 0x7f01000b

    const v15, 0x7f01000c

    .line 571
    filled-new-array {v14, v15, v9, v10}, [I

    move-result-object v9

    .line 577
    const-string v10, "Patch"

    const-string v14, "Tools"

    const-string v15, "Apps"

    const-string v3, "Gmail"

    filled-new-array {v15, v3, v10, v14}, [Ljava/lang/String;

    move-result-object v3

    const/4 v10, 0x0

    :goto_0
    const/4 v14, 0x4

    if-ge v10, v14, :cond_0

    .line 580
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 581
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x11

    .line 582
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 583
    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    move-object/from16 v18, v2

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v15, v0, v11, v13, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 584
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v11, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 585
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$6;

    invoke-direct {v0, v1, v10}, Lcom/mahaan/tokensupport/MainActivity$6;-><init>(Lcom/mahaan/tokensupport/MainActivity;I)V

    invoke-virtual {v15, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 592
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 593
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v11, 0x38

    invoke-direct {v1, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    const/16 v13, 0x1e

    invoke-direct {v1, v13}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 594
    invoke-virtual {v15, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 597
    aget v11, v9, v10

    invoke-virtual {v2, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 598
    sget-object v11, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v11, 0xe

    .line 599
    invoke-direct {v1, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    move-object/from16 v16, v3

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    move/from16 v19, v4

    invoke-direct {v1, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v2, v13, v3, v4, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 600
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-direct {v1, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/16 v11, 0x1c

    invoke-direct {v1, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    const/16 v13, 0x11

    invoke-direct {v3, v4, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 601
    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41080000    # 8.5f

    const/4 v11, 0x2

    .line 604
    invoke-virtual {v3, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 605
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v4, -0x1

    .line 606
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 607
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v4, 0xf

    .line 608
    invoke-direct {v1, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 609
    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/4 v11, 0x1

    invoke-direct {v1, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v1, v14}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    move-object/from16 v17, v2

    invoke-direct {v1, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v3, v4, v13, v14, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v2, 0x8

    .line 610
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 611
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v13, 0x800035

    const/4 v14, -0x2

    invoke-direct {v4, v14, v14, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 614
    invoke-virtual {v0, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 616
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 617
    aget-object v4, v16, v10

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v13, 0x11

    .line 618
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v13, 0x2

    .line 619
    invoke-virtual {v0, v13, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 620
    invoke-direct {v1, v13}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/4 v14, 0x0

    invoke-virtual {v0, v14, v4, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 621
    invoke-virtual {v15, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 623
    iget-object v4, v1, Lcom/mahaan/tokensupport/MainActivity;->navTabs:[Landroid/widget/LinearLayout;

    aput-object v15, v4, v10

    .line 624
    iget-object v4, v1, Lcom/mahaan/tokensupport/MainActivity;->navIcons:[Landroid/widget/ImageView;

    aput-object v17, v4, v10

    .line 625
    iget-object v4, v1, Lcom/mahaan/tokensupport/MainActivity;->navLabels:[Landroid/widget/TextView;

    aput-object v0, v4, v10

    .line 626
    iget-object v0, v1, Lcom/mahaan/tokensupport/MainActivity;->navBadges:[Landroid/widget/TextView;

    aput-object v3, v0, v10

    .line 627
    invoke-virtual {v12, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v10, v10, 0x1

    move v0, v11

    move-object/from16 v3, v16

    move-object/from16 v2, v18

    move/from16 v4, v19

    const/4 v11, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    goto/16 :goto_0

    :cond_0
    move-object/from16 v18, v2

    move/from16 v19, v4

    .line 630
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v4, -0x1

    const/4 v11, -0x2

    invoke-direct {v0, v4, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v6, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$7;

    move v3, v5

    move v5, v8

    move/from16 v4, v19

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/MainActivity$7;-><init>(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;IIILandroid/widget/LinearLayout;)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 656
    invoke-virtual {v1, v7}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    invoke-static {v1, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->install(Landroid/app/Activity;Landroid/view/View;)V

    .line 658
    :try_start_0
    invoke-virtual {v7}, Landroid/view/View;->requestApplyInsets()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private checkMainUninstallCompleted(Ljava/lang/String;ILjava/io/File;I)V
    .locals 7

    .line 3981
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3983
    invoke-static {p1}, Lcom/mahaan/tokensupport/UiKit;->clearIconCacheFor(Ljava/lang/String;)V

    .line 3984
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Uninstalled "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 3985
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTargets()V

    const/16 p1, 0x3ef

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 3986
    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3987
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/mahaan/tokensupport/MainActivity$117;

    invoke-direct {p2, p0, p3}, Lcom/mahaan/tokensupport/MainActivity$117;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    const-wide/16 p3, 0xfa

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void

    :cond_1
    if-lez p4, :cond_2

    .line 3995
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$118;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/mahaan/tokensupport/MainActivity$118;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;ILjava/io/File;I)V

    const-wide/16 p0, 0x12c

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    move-object v2, p0

    move-object v3, p1

    .line 4004
    const-string p0, "Uninstall cancelled \u2014 "

    const-string p1, " is still installed."

    .line 0
    invoke-static {p0, v3, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 4004
    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private cleanupPatcherTempDirs()V
    .locals 10

    .line 4463
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4465
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-wide/16 v1, 0x0

    if-eqz v0, :cond_3

    .line 4467
    array-length v3, v0

    const/4 v4, 0x0

    move-wide v5, v1

    :goto_1
    if-ge v4, v3, :cond_4

    aget-object v7, v0, v4

    .line 4468
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    .line 4469
    const-string v9, "patch_work_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "studio_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "xray_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "bundle_work_"

    .line 4470
    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "tree_scan_tmp.apk"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "picked_source.apk"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 4471
    :cond_1
    invoke-static {v7}, Lcom/mahaan/tokensupport/MainActivity;->deleteTreeBytes(Ljava/io/File;)J

    move-result-wide v7

    add-long/2addr v5, v7

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    move-wide v5, v1

    :cond_4
    cmp-long v0, v5, v1

    if-lez v0, :cond_5

    .line 4475
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cleaned "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " temp cache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    const-string v0, "Temp cache already clean"

    :goto_2
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private clearSavedTokenPrompt()V
    .locals 4

    .line 3661
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 3662
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    .line 3663
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->clearAll(Landroid/content/Context;)V

    .line 3664
    const-string v0, "Cleared saved tokens"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    .line 3665
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiOnly()V

    return-void

    .line 3668
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 3669
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "active account"

    .line 3670
    :goto_0
    const-string v2, "Clear active only ("

    const-string v3, ")"

    .line 0
    invoke-static {v2, v1, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3670
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Clear ALL "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3672
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " saved accounts"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 3674
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Clear Saved Tokens"

    .line 3675
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$111;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/MainActivity$111;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3676
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Cancel"

    const/4 v1, 0x0

    .line 3687
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3688
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private configureSystemBars()V
    .locals 3

    .line 2699
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2700
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->navBg(Landroid/content/Context;)I

    move-result v0

    .line 2701
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x23

    if-lt v1, v2, :cond_1

    .line 2702
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->applySystemBarIconStyle()V

    return-void

    :cond_1
    const/16 v2, 0x1e

    if-lt v1, v2, :cond_2

    .line 2704
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->enableEdgeToEdgePre35()V

    const/4 v1, 0x0

    .line 2705
    invoke-direct {p0, v1, v0}, Lcom/mahaan/tokensupport/MainActivity;->setLegacySystemBarColors(II)V

    .line 2706
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->applySystemBarIconStyle()V

    return-void

    .line 2708
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerStart(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p0, v1, v0}, Lcom/mahaan/tokensupport/MainActivity;->setLegacySystemBarColors(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private confirmAndEnqueueBatchFix(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 3422
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 3423
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 3424
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 3425
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    add-int/lit8 v1, v1, 0x1

    .line 3426
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 3428
    :cond_1
    const-string v1, "\nEach app keeps its package name & saved Studio profile and injects MahaanHook v12 in background."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3429
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Batch Upgrade "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3430
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " Apps?"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 3431
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$104;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/MainActivity$104;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 3432
    const-string p0, "Fix All Now"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 3438
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3439
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :goto_1
    return-void
.end method

.method private copyText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 4176
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/ClipboardManager;

    if-eqz p0, :cond_0

    .line 4177
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    :cond_0
    return-void
.end method

.method private static deleteTreeBytes(Ljava/io/File;)J
    .locals 7

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    .line 4479
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 4481
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 4482
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 4484
    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    invoke-static {v5}, Lcom/mahaan/tokensupport/MainActivity;->deleteTreeBytes(Ljava/io/File;)J

    move-result-wide v5

    add-long/2addr v0, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 4487
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    .line 4489
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_3
    :goto_1
    return-wide v0
.end method

.method private static dirSizeBytes(Ljava/io/File;)J
    .locals 6

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_2

    .line 4444
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 4445
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0

    .line 4447
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 4449
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p0, v3

    invoke-static {v4}, Lcom/mahaan/tokensupport/MainActivity;->dirSizeBytes(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-wide v0
.end method

.method private dp(I)I
    .locals 0

    .line 4505
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method private enableEdgeToEdgePre35()V
    .locals 2

    .line 2716
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2717
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/Window;)V

    :cond_0
    return-void
.end method

.method private enqueueBatchFixAll(Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)V"
        }
    .end annotation

    .line 3443
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v2, v0

    if-lez v2, :cond_0

    .line 3444
    aget-object v0, v0, v1

    goto :goto_0

    :cond_0
    const-string v0, "arm64-v8a"

    .line 3445
    :goto_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getOutputDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 3447
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v3, v1

    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 3448
    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/MainActivity;->resolveApkPathForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 3449
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 3451
    :cond_2
    iget-object v6, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/TokenVault;->getPatchProfile(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/data/PatchProfile;

    move-result-object v6

    .line 3452
    new-instance v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-direct {v7}, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;-><init>()V

    .line 3453
    iput-object v5, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    .line 3454
    iget-object v5, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iput-object v5, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    .line 3455
    iget-wide v8, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    iput-wide v8, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourceVersionCode:J

    .line 3456
    const-string v5, ""

    iput-object v5, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    .line 3457
    iput-object v5, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    .line 3459
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 3460
    iget-object v9, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v9, :cond_4

    .line 3461
    array-length v10, v9

    move v11, v1

    :goto_2
    if-ge v11, v10, :cond_4

    aget-object v12, v9, v11

    if-eqz v12, :cond_3

    .line 3462
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_3

    .line 3463
    iget-object v13, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->splitPaths:Ljava/util/ArrayList;

    invoke-virtual {v13, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 3464
    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v12}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 3468
    :cond_4
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_5

    .line 3469
    invoke-static {v8, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->canMergeSplitBundleToSingleApk(Ljava/util/List;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    move v9, v10

    goto :goto_3

    :cond_5
    move v9, v1

    .line 3470
    :goto_3
    iput-boolean v9, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->mergeSplitsToUniversal:Z

    .line 3471
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_7

    if-eqz v9, :cond_6

    goto :goto_4

    :cond_6
    const-string v8, "_mahaan_patched.apks"

    goto :goto_5

    :cond_7
    :goto_4
    const-string v8, "_mahaan_patched.apk"

    .line 3472
    :goto_5
    new-instance v9, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v9, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->outPath:Ljava/lang/String;

    .line 3474
    iput-boolean v10, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->patchToken:Z

    if-eqz v6, :cond_9

    .line 3475
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    if-eqz v4, :cond_8

    goto :goto_6

    :cond_8
    move v4, v1

    goto :goto_7

    :cond_9
    :goto_6
    move v4, v10

    :goto_7
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->injectQueryAll:Z

    if-eqz v6, :cond_a

    .line 3476
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    if-eqz v4, :cond_a

    move v4, v10

    goto :goto_8

    :cond_a
    move v4, v1

    :goto_8
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->showPullToast:Z

    if-eqz v6, :cond_b

    .line 3477
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    if-eqz v4, :cond_b

    move-object v5, v0

    :cond_b
    iput-object v5, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    if-eqz v6, :cond_c

    .line 3478
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    if-eqz v4, :cond_c

    move v4, v10

    goto :goto_9

    :cond_c
    move v4, v1

    :goto_9
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofAndroidId:Z

    if-eqz v6, :cond_d

    .line 3479
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    if-eqz v4, :cond_d

    move v4, v10

    goto :goto_a

    :cond_d
    move v4, v1

    :goto_a
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAudioFocus:Z

    if-eqz v6, :cond_e

    .line 3480
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    if-eqz v4, :cond_e

    move v4, v10

    goto :goto_b

    :cond_e
    move v4, v1

    :goto_b
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableFlagSecure:Z

    if-eqz v6, :cond_f

    .line 3481
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    if-eqz v4, :cond_f

    move v4, v10

    goto :goto_c

    :cond_f
    move v4, v1

    :goto_c
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAds:Z

    if-eqz v6, :cond_10

    .line 3482
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    if-eqz v4, :cond_10

    move v4, v10

    goto :goto_d

    :cond_10
    move v4, v1

    :goto_d
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->alignSoStored:Z

    if-eqz v6, :cond_11

    .line 3483
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    if-eqz v4, :cond_11

    move v4, v10

    goto :goto_e

    :cond_11
    move v4, v1

    :goto_e
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofInstaller:Z

    if-eqz v6, :cond_12

    .line 3484
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    if-eqz v4, :cond_12

    move v4, v10

    goto :goto_f

    :cond_12
    move v4, v1

    :goto_f
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSignature:Z

    if-eqz v6, :cond_13

    .line 3485
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    if-eqz v4, :cond_13

    goto :goto_10

    :cond_13
    move v10, v1

    :goto_10
    iput-boolean v10, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->turboSignV2Only:Z

    if-eqz v6, :cond_14

    .line 3486
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    if-eqz v4, :cond_14

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_14

    .line 3487
    iget-object v4, v6, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    iput-object v4, v7, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetClientId:Ljava/lang/String;

    .line 3489
    :cond_14
    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/service/PatchBuildService;->enqueueBuild(Landroid/content/Context;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Ljava/lang/String;

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :cond_15
    if-lez v3, :cond_16

    .line 3493
    const-string p1, "Queued batch Fix All for "

    const-string v0, " app(s)."

    .line 0
    invoke-static {p1, v3, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3493
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 3494
    const-string p1, "Started batch queue ("

    const-string v0, " apps)"

    .line 0
    invoke-static {p1, v3, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3494
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    .line 3495
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V

    return-void

    .line 3497
    :cond_16
    const-string p1, "No readable APK paths found."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private findAvailableCloneUpdates()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;",
            ">;"
        }
    .end annotation

    .line 2130
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2131
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 2132
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 2133
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2134
    iget-object v4, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2136
    :cond_1
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 2137
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getBuildHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/data/BuildRecord;

    .line 2138
    iget-object v5, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    if-eqz v5, :cond_2

    .line 2139
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    iget-object v6, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    .line 2140
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    .line 2141
    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 2142
    iget-object v5, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    iget-object v4, v4, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    invoke-interface {v2, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 2145
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllPatchProfiles(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/data/PatchProfile;

    .line 2146
    iget-boolean v4, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->cloneMode:Z

    if-eqz v4, :cond_4

    iget-object v4, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    if-eqz v4, :cond_4

    .line 2147
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    iget-object v5, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    .line 2148
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    .line 2149
    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 2150
    iget-object v4, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    iget-object v3, v3, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 2153
    :cond_5
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 2154
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2155
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    if-eqz v3, :cond_6

    if-eqz v2, :cond_6

    .line 2156
    iget-boolean v4, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-nez v4, :cond_6

    iget-wide v4, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    iget-wide v6, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    cmp-long v6, v4, v6

    if-lez v6, :cond_6

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_6

    .line 2158
    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;-><init>(Lcom/mahaan/tokensupport/MainActivity$1;)V

    .line 2159
    iput-object v2, v4, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->baseApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2160
    iput-object v3, v4, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->cloneApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2161
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    :goto_4
    return-object v0
.end method

.method private getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;
    .locals 1

    .line 4301
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->appActionHost:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    if-nez v0, :cond_0

    .line 4302
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$124;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$124;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->appActionHost:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    .line 4333
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->appActionHost:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    return-object p0
.end method

.method private getAppVersionName()Ljava/lang/String;
    .locals 2

    .line 4495
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 4496
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4497
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 4501
    :catchall_0
    :cond_0
    const-string p0, "14.0"

    return-object p0
.end method

.method private static getLegacyBottomInset(Landroid/view/WindowInsets;)I
    .locals 0

    .line 2747
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0

    return p0
.end method

.method private static getLegacyTopInset(Landroid/view/WindowInsets;)I
    .locals 0

    .line 2742
    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result p0

    return p0
.end method

.method private getPatchController()Lcom/mahaan/tokensupport/PatchDialogController;
    .locals 2

    .line 3700
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->patchController:Lcom/mahaan/tokensupport/PatchDialogController;

    if-nez v0, :cond_0

    .line 3701
    new-instance v0, Lcom/mahaan/tokensupport/PatchDialogController;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$112;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/MainActivity$112;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-direct {v0, p0, v1}, Lcom/mahaan/tokensupport/PatchDialogController;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/PatchDialogController$Host;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->patchController:Lcom/mahaan/tokensupport/PatchDialogController;

    .line 3780
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->patchController:Lcom/mahaan/tokensupport/PatchDialogController;

    return-object p0
.end method

.method private getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;
    .locals 1

    .line 4262
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultHost:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    if-nez v0, :cond_0

    .line 4263
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$123;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$123;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultHost:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    .line 4297
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultHost:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    return-object p0
.end method

.method private handleIncomingIntent(Landroid/content/Intent;)V
    .locals 4

    if-nez p1, :cond_0

    goto :goto_0

    .line 1537
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 1538
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 1539
    const-string v2, "com.mahaan.tokensupport.ACTION_QUICK_LOGIN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 1540
    const-string v0, "login_hint"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1541
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1542
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$47;

    invoke-direct {v1, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$47;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1548
    :cond_1
    const-string v2, "com.mahaan.tokensupport.ACTION_QUICK_OPEN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1549
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1550
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$48;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$48;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1561
    :cond_2
    const-string v2, "com.mahaan.tokensupport.ACTION_SHORTCUT_OPEN_PKG"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1562
    const-string v0, "shortcut_pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1563
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v0, :cond_4

    .line 1564
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 1565
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$49;

    invoke-direct {v1, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$49;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3
    if-eqz v1, :cond_4

    .line 1572
    const-string v0, "mahaantoken"

    invoke-virtual {v1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1573
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1574
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiAndAutoOpen()V

    :cond_4
    :goto_0
    return-void
.end method

.method private handlePendingUninstallReturn()V
    .locals 4

    .line 3968
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallPkg:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 3969
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 3970
    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingInstallApkAfterUninstall:Ljava/io/File;

    .line 3971
    iget v2, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallReqCode:I

    const/4 v3, 0x0

    .line 3972
    iput-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 3973
    iput-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingInstallApkAfterUninstall:Ljava/io/File;

    const/4 v3, 0x0

    .line 3974
    iput v3, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallReqCode:I

    const/4 v3, 0x3

    .line 3976
    invoke-direct {p0, v0, v2, v1, v3}, Lcom/mahaan/tokensupport/MainActivity;->checkMainUninstallCompleted(Ljava/lang/String;ILjava/io/File;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private importManualToken(Ljava/lang/String;)V
    .locals 1

    .line 2812
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->importManualToken(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/lang/String;)V

    return-void
.end method

.method private installApkWithConflictGuard(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    if-eqz p2, :cond_0

    .line 3905
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 3907
    :cond_0
    const-string p2, ""

    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->resolvePackageName(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 3909
    :goto_0
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 3910
    iget-object v1, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 3911
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3912
    iget-boolean v1, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->samePackage:Z

    if-eqz v1, :cond_1

    const-string v1, "Signature / Version Conflict"

    goto :goto_1

    :cond_1
    const-string v1, "Provider / Permission Conflict"

    :goto_1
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

    const-string v2, " and install now?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3913
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$116;

    invoke-direct {v1, p0, v0, p1}, Lcom/mahaan/tokensupport/MainActivity$116;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;Ljava/io/File;)V

    .line 3914
    const-string p0, "Uninstall & Install"

    invoke-virtual {p2, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 3920
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3921
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3924
    :cond_2
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->installApkOrBundle(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    return-void
.end method

.method private installBuiltApkFile(Ljava/io/File;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 3897
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 3901
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/BuiltApksDialog;->inferPackageFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->installApkWithConflictGuard(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 3898
    :cond_1
    :goto_0
    const-string p1, "APK file not found."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private installCrashRecorder()V
    .locals 2

    .line 2613
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 2614
    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$81;

    invoke-direct {v1, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$81;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method private installPickedExternalUri(Landroid/net/Uri;)V
    .locals 2

    .line 3817
    const-string v0, "Reading selected APK/bundle..."

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    .line 3818
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$113;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/MainActivity$113;-><init>(Lcom/mahaan/tokensupport/MainActivity;Landroid/net/Uri;)V

    const-string p0, "mahaan-ext-install"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3839
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private launchExportVaultDocument(Ljava/lang/String;)V
    .locals 2

    .line 4064
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4065
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 4066
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 4067
    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x3ed

    .line 4069
    :try_start_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4071
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File saver unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 4071
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private launchImportVaultJson()V
    .locals 3

    .line 4080
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4081
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 4082
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x3ee

    .line 4084
    :try_start_0
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4086
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "File picker unavailable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {v0, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    .line 4086
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private launchPickApkDocumentAction()V
    .locals 1

    const/16 v0, 0x3eb

    .line 3802
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->launchPickDocumentForReq(I)V

    return-void
.end method

.method private launchPickDocumentForReq(I)V
    .locals 2

    .line 3806
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3807
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 3808
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3810
    :try_start_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3812
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File picker unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 3812
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private launchTargetPackage(Ljava/lang/String;)V
    .locals 9

    .line 3556
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/AppScanner;->resolveLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    .line 3558
    const-string v0, "No launcher found for "

    .line 0
    invoke-static {v0, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3558
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 3561
    :cond_0
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->isAskOnLaunch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3562
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v7

    .line 3563
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 3564
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3565
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Select Gmail for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3567
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_1

    :goto_0
    move-object v6, v1

    goto :goto_1

    .line 3570
    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :goto_1
    new-instance v8, Lcom/mahaan/tokensupport/MainActivity$106;

    invoke-direct {v8, p0, p1, v0}, Lcom/mahaan/tokensupport/MainActivity$106;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;)V

    .line 3565
    const-string v4, "Ask-on-launch is enabled for this app"

    const/4 v5, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    return-void

    :cond_2
    move-object v2, p0

    .line 3585
    invoke-direct {v2, p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->verifyTokenAndLaunch(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method private launchTargetPackageNow(Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V
    .locals 4

    .line 3644
    const-string v0, " ("

    const-string v1, "Launched "

    iget-object v2, p3, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v2, :cond_0

    iget-boolean v3, p3, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->expiredBlocked:Z

    if-nez v3, :cond_0

    .line 3645
    invoke-static {v2}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/TokenVault;->markAccountUsed(Landroid/content/Context;Ljava/lang/String;)V

    .line 3646
    iget-object v2, p3, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v2, v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    const-string v3, "WEB_ID_TOKEN"

    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3647
    iget-object v2, p3, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WEB_EMAIL"

    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    const/high16 v2, 0x10000000

    .line 3649
    invoke-virtual {p2, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3651
    :try_start_0
    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 3652
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3653
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p3, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromBinding:Z

    if-eqz v0, :cond_1

    const-string v0, "bound: "

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_2

    :cond_1
    const-string v0, "token: "

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p3, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {p3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_1

    .line 3654
    :cond_2
    const-string p3, " (no saved token)"

    :goto_1
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 3652
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 3656
    :goto_2
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Failed to launch "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 0
    invoke-static {p2, p3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 3656
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method private launchUninstall(Ljava/lang/String;Ljava/io/File;I)V
    .locals 3

    if-eqz p1, :cond_2

    .line 3944
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3945
    :cond_0
    const-string v0, "package:"

    const/4 v1, 0x1

    if-eqz p2, :cond_1

    .line 3946
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v2

    if-nez v2, :cond_1

    .line 3947
    const-string p1, "Allow \'Install unknown apps\' first before Uninstall & Install."

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 3948
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 3949
    new-instance p1, Landroid/content/Intent;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3950
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-string p3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    invoke-direct {p1, p3, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3949
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3953
    :cond_1
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 3954
    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingInstallApkAfterUninstall:Ljava/io/File;

    .line 3955
    iput p3, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallReqCode:I

    .line 3956
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v0, "android.intent.action.DELETE"

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 3957
    const-string p1, "android.intent.extra.RETURN_RESULT"

    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3959
    :try_start_0
    invoke-virtual {p0, p2, p3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const/4 p2, 0x0

    .line 3961
    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingUninstallPkg:Ljava/lang/String;

    .line 3962
    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingInstallApkAfterUninstall:Ljava/io/File;

    .line 3963
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Cannot start uninstaller: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 3963
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private loadCachedTargetsAndScan()V
    .locals 2

    .line 2816
    invoke-static {p0}, Lcom/mahaan/tokensupport/AppScanner;->loadCachedList(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 2817
    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    const/4 v1, 0x1

    .line 2818
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/MainActivity;->scanInProgress:Z

    .line 2819
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V

    .line 2820
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTargets()V

    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 2

    .line 4190
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$120;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/MainActivity$120;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private measurePatcherTempBytes()J
    .locals 7

    .line 4429
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 4430
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-wide/16 v0, 0x0

    if-eqz p0, :cond_3

    .line 4432
    array-length v2, p0

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_3

    aget-object v4, p0, v3

    .line 4433
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 4434
    const-string v6, "patch_work_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "studio_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "xray_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "bundle_work_"

    .line 4435
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "tree_scan_tmp.apk"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "picked_source.apk"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 4436
    :cond_1
    invoke-static {v4}, Lcom/mahaan/tokensupport/MainActivity;->dirSizeBytes(Ljava/io/File;)J

    move-result-wide v4

    add-long/2addr v0, v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-wide v0
.end method

.method private onHeaderActionClick()V
    .locals 3

    .line 1510
    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    if-nez v0, :cond_0

    .line 1511
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTargets()V

    return-void

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    .line 1513
    invoke-direct {p0, v0, v0}, Lcom/mahaan/tokensupport/MainActivity;->startLogin(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 1515
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->clearBuiltApks(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_2

    .line 1516
    const-string v0, "Built APK cache is empty"

    goto :goto_0

    :cond_2
    const-string v1, "Cleared "

    const-string v2, " APK(s)"

    .line 0
    invoke-static {v1, v0, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1516
    :goto_0
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    .line 1517
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V

    return-void

    .line 1519
    :cond_3
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->runProviderSelfTest()V

    .line 1520
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsPulls()V

    return-void
.end method

.method private openAppBottomSheet(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 3393
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->openAppBottomSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method private openFirstSelectedDirect()V
    .locals 3

    .line 3544
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->selectedPackages()Ljava/util/List;

    move-result-object v0

    .line 3545
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3546
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 3548
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3549
    const-string v0, "No supported app selected for auto-open."

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void

    .line 3552
    :cond_1
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackage(Ljava/lang/String;)V

    return-void
.end method

.method private openPatcherForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 3

    .line 4019
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveApkPathForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 4021
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "APK path not accessible for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 4024
    :cond_1
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getPatchController()Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    iget-object v2, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-boolean p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/mahaan/tokensupport/PatchDialogController;->openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private openSelectedAction()V
    .locals 6

    .line 3512
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->selectedPackages()Ljava/util/List;

    move-result-object v0

    .line 3513
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 3514
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3515
    const-string v0, "No supported app found."

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 3518
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackage(Ljava/lang/String;)V

    return-void

    .line 3521
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    .line 3522
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackage(Ljava/lang/String;)V

    return-void

    .line 3525
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    .line 3526
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 3527
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 3528
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 3531
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Open which selected app?"

    .line 3532
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$105;

    invoke-direct {v3, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$105;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 3533
    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Cancel"

    const/4 v1, 0x0

    .line 3539
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3540
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private populateTargets(Ljava/util/List;)V
    .locals 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 2870
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    return-void

    .line 2871
    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2873
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v6, 0x8

    if-eqz v1, :cond_5

    .line 2874
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 2875
    :cond_1
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFilterRow:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2876
    :cond_2
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_3

    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    .line 2877
    :cond_3
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2879
    iget-boolean v2, v0, Lcom/mahaan/tokensupport/MainActivity;->scanInProgress:Z

    if-eqz v2, :cond_4

    .line 2880
    const-string v2, "Scanning your apps for ShareChat & clones..."

    goto :goto_0

    .line 2881
    :cond_4
    const-string v2, "No ShareChat apps found yet.\nGo to Tools \u2192 Scan all user apps, or Patch an APK from storage."

    .line 2882
    :goto_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41480000    # 12.5f

    .line 2878
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    return-void

    .line 2886
    :cond_5
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getFavoritePackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v7

    .line 2887
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getLastPullMap(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v8

    .line 2888
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAppConfigs(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v9

    .line 2889
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllWorkspaces(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v10

    .line 2890
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 2891
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 2892
    invoke-static {v2}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 2895
    :cond_6
    new-instance v12, Ljava/util/ArrayList;

    move-object/from16 v1, p1

    invoke-direct {v12, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2896
    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$85;

    invoke-direct {v1, v0, v8, v7}, Lcom/mahaan/tokensupport/MainActivity$85;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/Map;Ljava/util/Set;)V

    invoke-static {v12, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2926
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v13, 0x0

    move v2, v13

    move v3, v2

    move v14, v3

    move v15, v14

    :goto_2
    if-ge v3, v1, :cond_b

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2927
    iget-object v5, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v6, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v5, v6, :cond_7

    add-int/lit8 v14, v14, 0x1

    :cond_7
    if-ne v5, v6, :cond_8

    .line 2929
    invoke-static {v4}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v5

    if-eqz v5, :cond_9

    :cond_8
    add-int/lit8 v15, v15, 0x1

    .line 2932
    :cond_9
    iget-object v4, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v7, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    add-int/lit8 v2, v2, 0x1

    :cond_a
    const/16 v6, 0x8

    goto :goto_2

    .line 2935
    :cond_b
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    const-string v4, ")"

    if-eqz v1, :cond_11

    move-object/from16 v16, v4

    const-wide/16 v3, 0x258

    .line 2936
    invoke-static {v0, v3, v4}, Lcom/mahaan/tokensupport/TokenVault;->getExpiringAccounts(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 2937
    iget-object v4, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2938
    iget-object v4, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v13}, Landroid/view/View;->setVisibility(I)V

    .line 2939
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Ready  \u00b7  "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Fix  \u00b7  "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v3, :cond_c

    .line 2940
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " Expiring/Expired"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_c
    const-string v1, "Tokens Healthy"

    :goto_3
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move v4, v2

    move-object v2, v1

    .line 2941
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    if-lez v3, :cond_d

    .line 2942
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    goto :goto_4

    :cond_d
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v5

    :goto_4
    move/from16 v17, v4

    move v4, v5

    if-lez v3, :cond_e

    const/4 v5, 0x1

    :goto_5
    move/from16 v18, v3

    goto :goto_6

    :cond_e
    move v5, v13

    goto :goto_5

    :goto_6
    const/high16 v3, 0x41380000    # 11.5f

    move-object/from16 v22, v16

    move/from16 v20, v17

    move/from16 v21, v18

    const/4 v6, -0x2

    .line 2941
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2943
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v13, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2944
    iget v1, v0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_f

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f

    .line 2945
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    .line 2946
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    const-string v3, "Run #"

    .line 0
    invoke-static {v3, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2947
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    .line 2946
    invoke-static {v0, v2, v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$86;

    invoke-direct {v3, v0, v1}, Lcom/mahaan/tokensupport/MainActivity$86;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 2948
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_f
    move/from16 v1, v21

    if-lez v1, :cond_10

    .line 2956
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFleetStrip:Landroid/widget/LinearLayout;

    const-string v3, "\u21bb Refresh ("

    move-object/from16 v4, v22

    .line 0
    invoke-static {v3, v1, v4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2957
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    .line 2956
    invoke-static {v0, v2, v1, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$87;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/MainActivity$87;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2958
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_7

    :cond_10
    move-object/from16 v4, v22

    goto :goto_7

    :cond_11
    move/from16 v20, v2

    const/4 v6, -0x2

    .line 2968
    :goto_7
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appsFilterRow:Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-eqz v1, :cond_14

    .line 2969
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2970
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "All ("

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v13}, Lcom/mahaan/tokensupport/MainActivity;->addHomeFilterChip(Ljava/lang/String;I)V

    .line 2971
    const-string v1, "Ready ("

    .line 0
    invoke-static {v1, v14, v4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x1

    .line 2971
    invoke-direct {v0, v1, v5}, Lcom/mahaan/tokensupport/MainActivity;->addHomeFilterChip(Ljava/lang/String;I)V

    .line 2972
    const-string v1, "Needs Fix ("

    .line 0
    invoke-static {v1, v15, v4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2972
    invoke-direct {v0, v1, v3}, Lcom/mahaan/tokensupport/MainActivity;->addHomeFilterChip(Ljava/lang/String;I)V

    move/from16 v1, v20

    if-gtz v1, :cond_12

    .line 2973
    iget v5, v0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    if-ne v5, v2, :cond_13

    .line 2974
    :cond_12
    const-string v5, "\u2605 Favs ("

    .line 0
    invoke-static {v5, v1, v4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2974
    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/MainActivity;->addHomeFilterChip(Ljava/lang/String;I)V

    .line 2976
    :cond_13
    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 2977
    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->addWorkspaceFilterChip(Ljava/lang/String;)V

    goto :goto_8

    .line 2981
    :cond_14
    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->updateBatchActionBar()V

    .line 2984
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v10

    move v1, v13

    move v4, v1

    :goto_9
    if-ge v4, v10, :cond_49

    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v14, v4, 0x1

    move-object v15, v5

    check-cast v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2985
    iget-object v4, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v9, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    .line 2986
    const-string v5, ""

    if-eqz v4, :cond_15

    iget-object v6, v4, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    goto :goto_a

    :cond_15
    move-object v6, v5

    :goto_a
    if-eqz v4, :cond_16

    .line 2987
    iget-object v13, v4, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    goto :goto_b

    :cond_16
    move-object v13, v5

    :goto_b
    if-eqz v4, :cond_17

    .line 2988
    iget-object v2, v4, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    goto :goto_c

    :cond_17
    move-object v2, v5

    .line 2989
    :goto_c
    iget-object v3, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v7, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v4, :cond_18

    .line 2990
    iget v4, v4, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    :goto_d
    move/from16 v20, v1

    goto :goto_e

    :cond_18
    const/4 v4, 0x0

    goto :goto_d

    .line 2991
    :goto_e
    iget-object v1, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move/from16 v21, v3

    sget-object v3, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v1, v3, :cond_19

    .line 2992
    invoke-static {v15}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v1

    if-eqz v1, :cond_19

    const/16 v22, 0x1

    goto :goto_f

    :cond_19
    const/16 v22, 0x0

    .line 2993
    :goto_f
    iget-object v1, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move/from16 v23, v4

    sget-object v4, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->UNPATCHED_SHARECHAT:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-eq v1, v4, :cond_1b

    sget-object v4, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v1, v4, :cond_1a

    goto :goto_11

    :cond_1a
    const/4 v4, 0x0

    :goto_10
    move-object/from16 v24, v5

    goto :goto_12

    :cond_1b
    :goto_11
    const/4 v4, 0x1

    goto :goto_10

    .line 2996
    :goto_12
    iget v5, v0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    move-object/from16 v25, v7

    const/4 v7, 0x1

    if-ne v5, v7, :cond_1c

    if-eq v1, v3, :cond_1c

    :goto_13
    move-object/from16 v26, v9

    move/from16 v27, v10

    goto/16 :goto_19

    :cond_1c
    const/4 v1, 0x2

    if-ne v5, v1, :cond_1d

    if-nez v4, :cond_1d

    if-nez v22, :cond_1d

    goto :goto_13

    :cond_1d
    const/4 v1, 0x3

    if-ne v5, v1, :cond_1e

    if-nez v21, :cond_1e

    goto :goto_13

    :cond_1e
    const/4 v7, 0x4

    if-ne v5, v7, :cond_1f

    .line 2999
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    .line 3000
    invoke-virtual {v5, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1f

    goto :goto_13

    .line 3002
    :cond_1f
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_24

    .line 3003
    iget-object v5, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    if-eqz v5, :cond_20

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    goto :goto_14

    :cond_20
    move-object/from16 v5, v24

    .line 3004
    :goto_14
    iget-object v7, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    if-eqz v7, :cond_21

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    goto :goto_15

    :cond_21
    move-object/from16 v1, v24

    :goto_15
    if-eqz v6, :cond_22

    .line 3005
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    goto :goto_16

    :cond_22
    move-object/from16 v7, v24

    :goto_16
    move-object/from16 v26, v9

    if-eqz v2, :cond_23

    .line 3006
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_17
    move/from16 v27, v10

    goto :goto_18

    :cond_23
    move-object/from16 v9, v24

    goto :goto_17

    .line 3007
    :goto_18
    iget-object v10, v0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_25

    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    .line 3008
    invoke-virtual {v7, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    invoke-virtual {v9, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_25

    :goto_19
    move v4, v14

    move/from16 v1, v20

    move-object/from16 v7, v25

    move-object/from16 v9, v26

    move/from16 v10, v27

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v6, -0x2

    const/4 v13, 0x0

    goto/16 :goto_9

    :cond_24
    move-object/from16 v26, v9

    move/from16 v27, v10

    :cond_25
    add-int/lit8 v7, v20, 0x1

    .line 3014
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "sel_"

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x0

    invoke-static {v1, v5, v9}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v1

    .line 3016
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3017
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 3018
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3020
    iget-boolean v5, v0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    if-eqz v5, :cond_26

    if-eqz v1, :cond_26

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowActive(Landroid/content/Context;)I

    move-result v5

    goto :goto_1a

    :cond_26
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v5

    .line 3021
    :goto_1a
    iget-boolean v9, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v9, :cond_27

    const/16 v9, 0xe

    goto :goto_1b

    :cond_27
    const/16 v9, 0x10

    :goto_1b
    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    move/from16 v28, v7

    move-object/from16 v29, v12

    const/4 v7, 0x1

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    .line 3022
    iget-boolean v7, v0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    if-eqz v7, :cond_28

    if-eqz v1, :cond_28

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v7

    goto :goto_1c

    :cond_28
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v7

    .line 3019
    :goto_1c
    invoke-static {v5, v9, v12, v7}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v10, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v7, 0x1

    .line 3023
    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v10, v5}, Landroid/view/View;->setElevation(F)V

    .line 3024
    iget-boolean v5, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    const/16 v7, 0xa

    if-eqz v5, :cond_29

    const/4 v5, 0x7

    goto :goto_1d

    :cond_29
    move v5, v7

    :goto_1d
    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    .line 3025
    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v10, v12, v5, v9, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 3026
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v12, -0x2

    invoke-direct {v5, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3028
    iget-boolean v12, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v12, :cond_2a

    const/4 v12, 0x2

    goto :goto_1e

    :cond_2a
    const/4 v12, 0x4

    :goto_1e
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    const/4 v7, 0x0

    .line 3029
    invoke-virtual {v5, v7, v12, v7, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 3030
    iget-object v7, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v10, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3032
    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$88;

    invoke-direct {v5, v0, v15, v4}, Lcom/mahaan/tokensupport/MainActivity$88;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Z)V

    invoke-virtual {v10, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3046
    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$89;

    invoke-direct {v5, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$89;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v10, v5}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 3054
    iget-boolean v5, v0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    if-eqz v5, :cond_2b

    .line 3055
    new-instance v5, Landroid/widget/CheckBox;

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 3056
    invoke-virtual {v5, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 3057
    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$90;

    invoke-direct {v1, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$90;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v5, v1}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3064
    invoke-virtual {v10, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3067
    :cond_2b
    iget-boolean v1, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v1, :cond_2c

    const/16 v1, 0x26

    goto :goto_1f

    :cond_2c
    const/16 v1, 0x2e

    .line 3068
    :goto_1f
    iget-object v5, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v5, v1}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v5

    .line 3069
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {v7, v12, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3070
    iget-boolean v1, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v1, :cond_2d

    const/16 v1, 0xa

    goto :goto_20

    :cond_2d
    const/16 v1, 0xc

    :goto_20
    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v1

    const/4 v12, 0x0

    invoke-virtual {v7, v12, v12, v1, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 3071
    invoke-virtual {v5, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3072
    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$91;

    invoke-direct {v1, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$91;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v5, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3078
    invoke-virtual {v10, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3080
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 3081
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3082
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v1, v12, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3084
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3085
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v21, :cond_2e

    const-string v12, "\u2605 "

    goto :goto_21

    :cond_2e
    move-object/from16 v12, v24

    :goto_21
    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v12, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3086
    iget-boolean v9, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-eqz v9, :cond_2f

    const/high16 v9, 0x41580000    # 13.5f

    :goto_22
    const/4 v12, 0x2

    goto :goto_23

    :cond_2f
    const/high16 v9, 0x41680000    # 14.5f

    goto :goto_22

    :goto_23
    invoke-virtual {v1, v12, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 3087
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 3088
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v9, 0x1

    .line 3089
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3090
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 3091
    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3093
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    .line 3094
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 3095
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v5, 0x2

    .line 3096
    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    move/from16 v21, v4

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-virtual {v1, v12, v9, v12, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 3097
    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3099
    iget-object v4, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v4, v3, :cond_31

    if-eqz v22, :cond_30

    .line 3101
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v9

    const-string v12, "\u2191 v12"

    invoke-static {v0, v12, v4, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_24

    .line 3103
    :cond_30
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v9

    const-string v12, "Ready"

    invoke-static {v0, v12, v4, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_24

    .line 3105
    :cond_31
    sget-object v9, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->LEGACY_FILE:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v4, v9, :cond_32

    .line 3106
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v9

    const-string v12, "Legacy"

    invoke-static {v0, v12, v4, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_24

    .line 3108
    :cond_32
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v9

    const-string v12, "Not Patched"

    invoke-static {v0, v12, v4, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3110
    :goto_24
    iget-boolean v4, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-eqz v4, :cond_33

    .line 3111
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v9

    const-string v12, "Shielded"

    invoke-static {v0, v12, v4, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3113
    :cond_33
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-nez v4, :cond_36

    if-eqz v2, :cond_34

    .line 3114
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_34

    .line 3115
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v9

    invoke-static {v0, v2, v4, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_34
    if-eqz v13, :cond_35

    .line 3117
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    .line 3118
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    const-string v9, "CID"

    invoke-static {v0, v9, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3120
    :cond_35
    iget-object v2, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    if-eqz v2, :cond_36

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_36

    .line 3121
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "v"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    move v12, v5

    const/4 v5, 0x0

    move-object v9, v3

    const/high16 v3, 0x41280000    # 10.5f

    move/from16 v17, v12

    move-object v12, v9

    move/from16 v9, v23

    move-object/from16 v23, v13

    move/from16 v13, v17

    const/16 v17, 0x3

    const/high16 v19, 0x3f800000    # 1.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    goto :goto_25

    :cond_36
    move-object v12, v3

    move/from16 v9, v23

    const/16 v17, 0x3

    const/high16 v19, 0x3f800000    # 1.0f

    move-object/from16 v23, v13

    move v13, v5

    :goto_25
    if-eqz v6, :cond_37

    .line 3125
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_37

    .line 3126
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    goto :goto_26

    .line 3127
    :cond_37
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    :goto_26
    if-eqz v23, :cond_38

    .line 3128
    invoke-virtual/range {v23 .. v23}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_38

    move-object/from16 v3, v23

    goto :goto_27

    .line 3129
    :cond_38
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    :goto_27
    if-eq v9, v13, :cond_39

    .line 3130
    iget-object v4, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v4, v12, :cond_39

    if-eqz v2, :cond_39

    iget-object v4, v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v4, :cond_39

    .line 3133
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_39

    .line 3134
    invoke-virtual {v2, v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_39

    .line 3136
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v5

    const-string v12, "AUD !"

    invoke-static {v0, v12, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    .line 3137
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3138
    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$92;

    invoke-direct {v1, v0, v15, v3, v2}, Lcom/mahaan/tokensupport/MainActivity$92;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Ljava/lang/String;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3166
    :cond_39
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    .line 3167
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 3168
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3169
    invoke-virtual {v7, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3172
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    .line 3173
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const-wide/16 v4, 0x0

    if-ne v9, v13, :cond_3b

    .line 3175
    iget-object v2, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v2, v12}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;Z)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object v2

    .line 3176
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v3

    if-eqz v3, :cond_3a

    iget-object v3, v2, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v3, :cond_3a

    .line 3177
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v12, "\u21bb Pool \u00b7 "

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/MainActivity;->shortenEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3178
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    .line 3179
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v12

    goto/16 :goto_2a

    .line 3182
    :cond_3a
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v2

    .line 3183
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v3

    const-string v12, "\u21bb Auto-Pool \u00b7 No valid"

    goto :goto_29

    :cond_3b
    if-eqz v6, :cond_3e

    .line 3185
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_3e

    .line 3186
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 3187
    const-string v3, "@ "

    if-eqz v2, :cond_3d

    invoke-virtual {v2, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v12

    if-eqz v12, :cond_3c

    goto :goto_28

    .line 3193
    :cond_3c
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcom/mahaan/tokensupport/MainActivity;->shortenEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3194
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    .line 3195
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v12

    goto :goto_2a

    .line 3189
    :cond_3d
    :goto_28
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcom/mahaan/tokensupport/MainActivity;->shortenEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 EXPIRED"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3190
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v3

    .line 3191
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v12

    goto :goto_2a

    .line 3198
    :cond_3e
    const-string v12, "@ Global Gmail"

    :goto_29
    move/from16 v30, v3

    move v3, v2

    move-object v2, v12

    move/from16 v12, v30

    :goto_2a
    invoke-static {v0, v1, v2, v3, v12}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41280000    # 10.5f

    .line 3199
    invoke-virtual {v2, v13, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v3, 0x7

    .line 3200
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v12, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eq v9, v13, :cond_40

    .line 3202
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_40

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 3203
    invoke-virtual {v6, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_3f

    .line 3204
    invoke-virtual {v6, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v4, 0x0

    invoke-virtual {v3, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v3

    if-eqz v3, :cond_40

    :cond_3f
    const/4 v5, 0x1

    goto :goto_2b

    :cond_40
    const/4 v5, 0x0

    .line 3205
    :goto_2b
    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$93;

    invoke-direct {v3, v0, v5, v6, v15}, Lcom/mahaan/tokensupport/MainActivity$93;-><init>(Lcom/mahaan/tokensupport/MainActivity;ZLjava/lang/String;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3233
    iget-object v2, v15, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v8, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    .line 3234
    iget-boolean v3, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-nez v3, :cond_46

    if-eqz v2, :cond_46

    iget-wide v3, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    const-wide/16 v23, 0x0

    cmp-long v3, v3, v23

    if-lez v3, :cond_46

    .line 3235
    const-string v3, "SERVED"

    iget-object v4, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    const-string v3, "SERVED_BOUND"

    iget-object v4, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 3236
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    const-string v3, "SERVED_FALLBACK"

    iget-object v4, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 3237
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    const-string v3, "SERVED_POOL"

    iget-object v4, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 3238
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_41

    goto :goto_2c

    :cond_41
    const/4 v5, 0x0

    goto :goto_2d

    :cond_42
    :goto_2c
    const/4 v5, 0x1

    .line 3239
    :goto_2d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_43

    .line 3241
    const-string v4, "\u2713 "

    goto :goto_2e

    :cond_43
    const-string v4, "! "

    :goto_2e
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v4, v14

    iget-wide v13, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    invoke-static {v13, v14}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v5, :cond_44

    .line 3242
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    goto :goto_2f

    :cond_44
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v3

    :goto_2f
    if-eqz v5, :cond_45

    .line 3243
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v5

    goto :goto_30

    :cond_45
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v5

    .line 3239
    :goto_30
    invoke-static {v0, v2, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_31

    :cond_46
    move v4, v14

    .line 3246
    :goto_31
    invoke-virtual {v10, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 3249
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 3250
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 3251
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x4

    .line 3252
    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v3, v7, v7, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 3253
    invoke-virtual {v10, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/high16 v3, 0x41400000    # 12.0f

    if-eqz v21, :cond_47

    .line 3256
    const-string v5, "Patch"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v6

    const/4 v7, -0x1

    invoke-static {v0, v1, v5, v6, v7}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/4 v12, 0x2

    .line 3257
    invoke-virtual {v5, v12, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0xb

    .line 3258
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x7

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v5, v6, v9, v3, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3259
    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$94;

    invoke-direct {v3, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$94;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_32

    :cond_47
    if-eqz v22, :cond_48

    .line 3266
    iget-boolean v5, v0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    if-nez v5, :cond_48

    .line 3267
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v6

    const-string v7, "\u2191v12"

    invoke-static {v0, v1, v7, v5, v6}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x41380000    # 11.5f

    const/4 v12, 0x2

    .line 3268
    invoke-virtual {v5, v12, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v6, 0x8

    .line 3269
    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v7

    const/4 v9, 0x7

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v5, v7, v10, v13, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3270
    new-instance v6, Lcom/mahaan/tokensupport/MainActivity$95;

    invoke-direct {v6, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$95;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3277
    :cond_48
    const-string v5, "Open"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v6

    const/4 v7, -0x1

    invoke-static {v0, v1, v5, v6, v7}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    const/4 v12, 0x2

    .line 3278
    invoke-virtual {v5, v12, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0xc

    .line 3279
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    const/4 v7, 0x7

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v5, v6, v9, v3, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3280
    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$96;

    invoke-direct {v3, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$96;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v5, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3288
    :goto_32
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v5

    const-string v6, "\u2022\u2022\u2022"

    invoke-static {v0, v1, v6, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v3, 0x41300000    # 11.0f

    const/4 v12, 0x2

    .line 3289
    invoke-virtual {v1, v12, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v6, 0x8

    .line 3290
    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/4 v7, 0x7

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v1, v3, v5, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 3291
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v3, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x0

    .line 3293
    invoke-virtual {v3, v7, v7, v7, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 3294
    invoke-virtual {v1, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3295
    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$97;

    invoke-direct {v3, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$97;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move v13, v7

    move v6, v9

    move v3, v12

    move/from16 v2, v17

    move-object/from16 v7, v25

    move-object/from16 v9, v26

    move/from16 v10, v27

    move/from16 v1, v28

    move-object/from16 v12, v29

    goto/16 :goto_9

    :cond_49
    move/from16 v20, v1

    if-nez v20, :cond_4a

    .line 3304
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->targetContainer:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 3305
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const-string v2, "No apps match your search or filter."

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 3307
    :cond_4a
    invoke-direct/range {p0 .. p0}, Lcom/mahaan/tokensupport/MainActivity;->updateNavBadges()V

    return-void
.end method

.method private prefSwitch(Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)Landroid/widget/CompoundButton$OnCheckedChangeListener;
    .locals 1

    .line 1526
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$46;

    invoke-direct {v0, p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity$46;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-object v0
.end method

.method private promptExportVaultOptions()V
    .locals 1

    .line 4076
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->promptExportVaultOptions(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    return-void
.end method

.method private queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 4106
    const-string v1, "Error: "

    const-string v0, "OK -> "

    const-string v2, "content://com.mahaan.tokensupport.provider/token?test="

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 4109
    :try_start_0
    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :goto_0
    move-object v5, p1

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_3

    .line 4110
    :cond_0
    const-string p1, "content://com.mahaan.tokensupport.provider/token"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_0

    .line 4111
    :goto_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-nez v3, :cond_2

    .line 4112
    const-string p0, "Provider returned null cursor"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 4128
    :try_start_1
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    return-object p0

    .line 4113
    :cond_2
    :try_start_2
    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p0, 0x0

    .line 4114
    invoke-interface {v3, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 4115
    invoke-interface {v3}, Landroid/database/Cursor;->getColumnCount()I

    move-result p1

    const/4 v2, 0x1

    if-le p1, v2, :cond_3

    invoke-interface {v3, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    const-string p1, ""

    .line 4116
    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils;->maskToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 4128
    :try_start_3
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    return-object p0

    .line 4118
    :cond_4
    :try_start_4
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1

    if-eqz p1, :cond_5

    const-wide/16 v4, 0x0

    .line 4119
    invoke-virtual {p1, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isBlockExpiredEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 4120
    const-string p0, "0 rows (expired & blocked)"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 4128
    :try_start_5
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    return-object p0

    .line 4122
    :cond_5
    :try_start_6
    const-string p0, "0 rows (not logged in)"
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 4128
    :try_start_7
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    return-object p0

    .line 4124
    :goto_3
    :try_start_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    if-eqz v3, :cond_6

    .line 4128
    :try_start_9
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :catchall_5
    :cond_6
    return-object p0

    :catchall_6
    move-exception v0

    move-object p0, v0

    if-eqz v3, :cond_7

    :try_start_a
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 4132
    :catchall_7
    :cond_7
    throw p0
.end method

.method private readClipboardText()Ljava/lang/String;
    .locals 3

    .line 4181
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    .line 4182
    const-string v1, ""

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData;->getItemCount()I

    move-result v2

    if-lez v2, :cond_0

    .line 4183
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 4184
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v1
.end method

.method private readVaultJsonFromUri(Landroid/net/Uri;)V
    .locals 1

    .line 4095
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->readVaultJsonFromUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V

    return-void
.end method

.method private rebuildThemeChips()V
    .locals 11

    .line 4209
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsThemeRow:Landroid/widget/LinearLayout;

    const/4 v1, -0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    .line 4210
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 4211
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getThemeMode(Landroid/content/Context;)I

    move-result v0

    const/4 v4, 0x2

    const/4 v5, 0x3

    .line 4212
    filled-new-array {v3, v2, v4, v5}, [I

    move-result-object v4

    move v5, v3

    :goto_0
    const/4 v6, 0x4

    if-ge v5, v6, :cond_3

    .line 4215
    aget v6, v4, v5

    if-ne v0, v6, :cond_0

    move v7, v2

    goto :goto_1

    :cond_0
    move v7, v3

    .line 4217
    :goto_1
    iget-object v8, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsThemeRow:Landroid/widget/LinearLayout;

    invoke-static {v6}, Lcom/mahaan/tokensupport/ui/UiTheme;->modeLabel(I)Ljava/lang/String;

    move-result-object v9

    if-eqz v7, :cond_1

    .line 4218
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v10

    goto :goto_2

    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v10

    :goto_2
    if-eqz v7, :cond_2

    move v7, v1

    goto :goto_3

    .line 4219
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    .line 4217
    :goto_3
    invoke-static {p0, v8, v9, v10, v7}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    new-instance v8, Lcom/mahaan/tokensupport/MainActivity$121;

    invoke-direct {v8, p0, v6}, Lcom/mahaan/tokensupport/MainActivity$121;-><init>(Lcom/mahaan/tokensupport/MainActivity;I)V

    .line 4220
    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 4231
    :cond_3
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsAccentRow:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    .line 4232
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 4233
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result v0

    move v4, v3

    :goto_4
    const/4 v5, 0x5

    if-ge v4, v5, :cond_8

    if-ne v0, v4, :cond_4

    move v5, v2

    goto :goto_5

    :cond_4
    move v5, v3

    .line 4237
    :goto_5
    invoke-static {v4}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSwatchColor(I)I

    move-result v6

    .line 4238
    iget-object v7, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsAccentRow:Landroid/widget/LinearLayout;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_5

    .line 4241
    const-string v9, "\u25cf "

    goto :goto_6

    :cond_5
    const-string v9, ""

    :goto_6
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentLabel(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    if-eqz v5, :cond_6

    move v9, v6

    goto :goto_7

    .line 4242
    :cond_6
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v9

    :goto_7
    if-eqz v5, :cond_7

    move v6, v1

    .line 4238
    :cond_7
    invoke-static {p0, v7, v8, v9, v6}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    .line 4244
    new-instance v6, Lcom/mahaan/tokensupport/MainActivity$122;

    invoke-direct {v6, p0, v4}, Lcom/mahaan/tokensupport/MainActivity$122;-><init>(Lcom/mahaan/tokensupport/MainActivity;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_8
    return-void
.end method

.method private recordCrashToDisk(Ljava/lang/Throwable;)V
    .locals 2

    .line 2625
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "last_crash.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2626
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2628
    :try_start_1
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2630
    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 2631
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    return-void
.end method

.method private refreshClipboardBanner()V
    .locals 10

    .line 1770
    const-string v0, "Found token in clipboard ("

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailClipboardContainer:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 1771
    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1773
    :try_start_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->readClipboardText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 1774
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x14

    if-lt v2, v3, :cond_6

    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->dismissedClipboardToken:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 1775
    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 1776
    const-string v2, "id_token="

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "eyJ"

    .line 1777
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "\\."

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v2, v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 1779
    :cond_3
    :goto_0
    const-string v2, "Clipboard"

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/JwtUtils;->parseOAuthPayload(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object v2

    .line 1780
    iget-object v3, v2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v3, :cond_6

    iget-object v3, v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    goto/16 :goto_1

    .line 1781
    :cond_4
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v3, :cond_5

    iget-object v4, v2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v4, v4, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    iget-object v3, v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto/16 :goto_1

    .line 1784
    :cond_5
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 1785
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1786
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1787
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x1

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v9

    invoke-static {v5, v7, v8, v9}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1788
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v7

    const/4 v8, 0x6

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v3, v5, v7, v8, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 1789
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1791
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v5, v4, v6, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1792
    iget-object v6, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailClipboardContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1794
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1795
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ") \u2014 Tap to import"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    const/high16 v2, 0x41400000    # 12.0f

    .line 1796
    invoke-virtual {v5, v0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1797
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1798
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1799
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1800
    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1801
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$54;

    invoke-direct {v0, p0, v1}, Lcom/mahaan/tokensupport/MainActivity$54;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1809
    const-string v0, "\u2715"

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v3, v0, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$55;

    invoke-direct {v2, p0, v1}, Lcom/mahaan/tokensupport/MainActivity$55;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 1810
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_6
    :goto_1
    return-void
.end method

.method private refreshGmailTab()V
    .locals 26

    move-object/from16 v0, p0

    .line 1822
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    if-nez v1, :cond_0

    goto/16 :goto_21

    .line 1823
    :cond_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 1824
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 1825
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailCardTicks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 1827
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailCountTitle:Landroid/widget/TextView;

    const-string v7, ")"

    if-eqz v2, :cond_1

    .line 1828
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "SAVED ACCOUNTS ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1830
    :cond_1
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailHealthSub:Landroid/widget/TextView;

    const-string v8, ""

    const/16 v3, 0x8

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    if-eqz v2, :cond_7

    .line 1831
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1832
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailHealthSub:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_3

    .line 1835
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v11

    move v5, v4

    move v12, v5

    :cond_3
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 1836
    invoke-virtual {v13, v9, v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v14

    if-eqz v14, :cond_4

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v4, v4, 0x1

    .line 1838
    :goto_1
    invoke-static {v13}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/TokenVault;->getPackagesBoundToAccount(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_3

    .line 1839
    invoke-static {v13}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/TokenVault;->getPackagesBoundToAccount(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    add-int/2addr v12, v13

    goto :goto_0

    .line 1842
    :cond_5
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailHealthSub:Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1843
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailHealthSub:Landroid/widget/TextView;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " valid \u00b7 "

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v5, :cond_6

    .line 1844
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " expired \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_6
    move-object v4, v8

    :goto_2
    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " clone binding(s)"

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1843
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1848
    :cond_7
    :goto_3
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailRefreshExpiringBtn:Landroid/widget/TextView;

    const-wide/16 v12, 0x258

    if-eqz v2, :cond_9

    .line 1849
    invoke-static {v0, v12, v13}, Lcom/mahaan/tokensupport/TokenVault;->getExpiringAccounts(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v2

    .line 1850
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, v0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v4}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->isRunning()Z

    move-result v4

    if-nez v4, :cond_8

    .line 1851
    iget-object v4, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailRefreshExpiringBtn:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v14, "\u21bb Fix ("

    invoke-direct {v5, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1852
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailRefreshExpiringBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 1854
    :cond_8
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailRefreshExpiringBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1857
    :cond_9
    :goto_4
    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->renderBatchRefreshBar()V

    .line 1858
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchBar:Lcom/mahaan/tokensupport/UiKit$SearchBar;

    const/4 v14, 0x3

    if-eqz v2, :cond_b

    .line 1859
    iget-object v2, v2, Lcom/mahaan/tokensupport/UiKit$SearchBar;->container:Landroid/widget/LinearLayout;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-le v4, v14, :cond_a

    move v4, v11

    goto :goto_5

    :cond_a
    move v4, v3

    :goto_5
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1862
    :cond_b
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterRow:Landroid/widget/LinearLayout;

    const-string v15, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_14

    .line 1863
    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1864
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    move-wide/from16 v16, v12

    .line 1883
    iget-object v12, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterRow:Landroid/widget/LinearLayout;

    if-le v2, v5, :cond_13

    .line 1865
    invoke-virtual {v12, v11}, Landroid/view/View;->setVisibility(I)V

    .line 1867
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v11

    move v12, v3

    move v13, v12

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v14, v18

    check-cast v14, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 1868
    invoke-virtual {v14, v9, v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v18

    move-wide/from16 v20, v9

    if-nez v18, :cond_d

    iget-wide v9, v14, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    cmp-long v9, v9, v20

    if-lez v9, :cond_c

    invoke-virtual {v14}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v9

    cmp-long v9, v9, v16

    if-gtz v9, :cond_c

    goto :goto_7

    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_d
    :goto_7
    add-int/lit8 v12, v12, 0x1

    .line 1870
    :goto_8
    iget-object v9, v14, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v9, :cond_e

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_e

    invoke-virtual {v14, v15}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_e

    add-int/lit8 v13, v13, 0x1

    :cond_e
    move-wide/from16 v9, v20

    const/4 v14, 0x3

    goto :goto_6

    :cond_f
    move-wide/from16 v20, v9

    .line 1874
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v9, "All ("

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v9

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v11}, Lcom/mahaan/tokensupport/MainActivity;->addGmailFilterChip(Ljava/lang/String;I)V

    .line 1875
    const-string v2, "Healthy ("

    .line 0
    invoke-static {v2, v3, v7}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1875
    invoke-direct {v0, v2, v5}, Lcom/mahaan/tokensupport/MainActivity;->addGmailFilterChip(Ljava/lang/String;I)V

    if-gtz v12, :cond_10

    .line 1876
    iget v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    if-ne v2, v4, :cond_11

    .line 1877
    :cond_10
    const-string v2, "Expiring ("

    .line 0
    invoke-static {v2, v12, v7}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1877
    invoke-direct {v0, v2, v4}, Lcom/mahaan/tokensupport/MainActivity;->addGmailFilterChip(Ljava/lang/String;I)V

    :cond_11
    if-gtz v13, :cond_12

    .line 1879
    iget v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_15

    goto :goto_9

    :cond_12
    const/4 v3, 0x3

    .line 1880
    :goto_9
    const-string v2, "Custom AUD ("

    .line 0
    invoke-static {v2, v13, v7}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1880
    invoke-direct {v0, v2, v3}, Lcom/mahaan/tokensupport/MainActivity;->addGmailFilterChip(Ljava/lang/String;I)V

    goto :goto_a

    :cond_13
    move-wide/from16 v20, v9

    .line 1883
    invoke-virtual {v12, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1884
    iput v11, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    goto :goto_a

    :cond_14
    move-wide/from16 v20, v9

    move-wide/from16 v16, v12

    .line 1888
    :cond_15
    :goto_a
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1889
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_16

    .line 1890
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    .line 1892
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    .line 1890
    const-string v2, "No Gmail accounts saved yet.\nTap \'+ Login New Gmail\' above to sign in once and auto-share tokens with all clones."

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    return-void

    .line 1897
    :cond_16
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    move v1, v11

    :goto_b
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 1898
    invoke-static {v10}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v12

    move-wide/from16 v2, v20

    .line 1899
    invoke-virtual {v10, v2, v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v13

    if-nez v13, :cond_18

    iget-wide v13, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    cmp-long v13, v13, v2

    if-lez v13, :cond_17

    invoke-virtual {v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v2

    cmp-long v2, v2, v16

    if-gtz v2, :cond_17

    goto :goto_c

    :cond_17
    move v2, v11

    goto :goto_d

    :cond_18
    :goto_c
    move v2, v5

    .line 1900
    :goto_d
    iget-object v3, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v3, :cond_19

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_19

    .line 1901
    invoke-virtual {v10, v15}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_19

    move v3, v5

    goto :goto_e

    :cond_19
    move v3, v11

    .line 1902
    :goto_e
    iget v13, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    if-ne v13, v5, :cond_1a

    if-eqz v2, :cond_1a

    goto :goto_10

    :cond_1a
    if-ne v13, v4, :cond_1b

    if-nez v2, :cond_1b

    goto :goto_10

    :cond_1b
    const/4 v2, 0x3

    if-ne v13, v2, :cond_1c

    if-nez v3, :cond_1c

    goto :goto_10

    .line 1906
    :cond_1c
    iget-object v2, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    if-eqz v2, :cond_1d

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_1d
    move-object v2, v8

    .line 1907
    :goto_f
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1908
    invoke-virtual {v12, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget-object v13, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    invoke-virtual {v3, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1e

    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    .line 1909
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1e

    :goto_10
    const-wide/16 v20, 0x0

    goto :goto_b

    :cond_1e
    add-int/lit8 v13, v1, 0x1

    .line 1913
    invoke-virtual {v12, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    const-wide/16 v2, 0x0

    .line 1914
    invoke-virtual {v10, v2, v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v14

    move v2, v1

    .line 1916
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1917
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-eqz v2, :cond_1f

    .line 1919
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowActive(Landroid/content/Context;)I

    move-result v3

    goto :goto_11

    :cond_1f
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    :goto_11
    const/16 v4, 0xe

    .line 1920
    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    if-eqz v2, :cond_20

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v22

    :goto_12
    move/from16 v5, v22

    goto :goto_13

    :cond_20
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v22

    goto :goto_12

    .line 1918
    :goto_13
    invoke-static {v3, v4, v11, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0xc

    .line 1921
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xa

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    move/from16 v22, v2

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v3, v5, v11, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 1922
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v11, 0x4

    .line 1924
    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    const/4 v11, 0x0

    invoke-virtual {v2, v11, v3, v11, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1925
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1927
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1928
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1929
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1930
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1933
    invoke-static {v12}, Lcom/mahaan/tokensupport/UiKit;->avatarBgForKey(Ljava/lang/String;)I

    move-result v5

    invoke-static {v12}, Lcom/mahaan/tokensupport/UiKit;->avatarFgForKey(Ljava/lang/String;)I

    move-result v11

    const/16 v3, 0x26

    .line 1932
    invoke-static {v0, v12, v5, v11, v3}, Lcom/mahaan/tokensupport/UiKit;->circleAvatar(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 1934
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v11, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    .line 1935
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v11, v4, v4, v3, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1936
    invoke-virtual {v2, v5, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1938
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 1939
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1940
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    move-object/from16 v25, v6

    const/4 v6, -0x2

    invoke-direct {v5, v4, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1942
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1943
    invoke-virtual {v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41580000    # 13.5f

    const/4 v6, 0x2

    .line 1944
    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1945
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1946
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v5, 0x1

    .line 1947
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1948
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1949
    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v14, :cond_21

    .line 1951
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Expired ("

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_14

    :cond_21
    invoke-virtual {v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v4

    .line 1952
    :goto_14
    iget-wide v5, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    const-wide/16 v20, 0x0

    cmp-long v5, v5, v20

    if-lez v5, :cond_22

    .line 1953
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 used "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v24, v11

    move-object v6, v12

    iget-wide v11, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    invoke-static {v11, v12}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_15

    :cond_22
    move/from16 v24, v11

    move-object v6, v12

    .line 1955
    :goto_15
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1956
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v11, 0x2

    .line 1957
    invoke-virtual {v5, v11, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz v14, :cond_23

    .line 1958
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v4

    goto :goto_16

    :cond_23
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    :goto_16
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1959
    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1960
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1962
    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$56;

    invoke-direct {v3, v0, v6, v10}, Lcom/mahaan/tokensupport/MainActivity$56;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v22, :cond_24

    .line 1972
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    const-string v11, "Active \u2713"

    invoke-static {v0, v11, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_17

    .line 1974
    :cond_24
    const-string v3, "Use"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v11, -0x1

    invoke-static {v0, v2, v3, v4, v11}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$57;

    invoke-direct {v3, v0, v6}, Lcom/mahaan/tokensupport/MainActivity$57;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 1975
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1984
    :goto_17
    iget-wide v2, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v20, 0x0

    cmp-long v2, v2, v20

    if-lez v2, :cond_27

    .line 1985
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 1986
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1987
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v12

    const/4 v3, 0x3

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v11

    invoke-static {v12, v11, v4, v4}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v2, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1988
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    .line 1989
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    const/4 v3, -0x1

    invoke-direct {v11, v3, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x6

    .line 1990
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    move-object/from16 v18, v7

    const/4 v3, 0x2

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v11, v4, v12, v4, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 1991
    invoke-virtual {v1, v2, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v14, :cond_25

    move/from16 v4, v24

    goto :goto_18

    :cond_25
    const v4, 0x3cf5c28f    # 0.03f

    .line 1992
    invoke-virtual {v10}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->ttlFraction()F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1993
    :goto_18
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-eqz v14, :cond_26

    .line 1994
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v11

    :goto_19
    const/4 v12, 0x3

    goto :goto_1a

    :cond_26
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v11

    goto :goto_19

    :goto_1a
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v14

    const/4 v3, 0x0

    invoke-static {v11, v14, v3, v3}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1995
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v11, v3, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v7, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1996
    new-instance v11, Landroid/view/View;

    invoke-direct {v11, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1997
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    sub-float v4, v24, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v12, v4, v14, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v11, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1999
    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;-><init>(Lcom/mahaan/tokensupport/MainActivity$1;)V

    .line 2000
    iput-object v10, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 2001
    iput-object v5, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->subTv:Landroid/widget/TextView;

    .line 2002
    iput-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barFill:Landroid/view/View;

    .line 2003
    iput-object v11, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barGap:Landroid/view/View;

    .line 2004
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailCardTicks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_27
    move-object/from16 v18, v7

    const/4 v3, 0x0

    .line 2006
    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;

    invoke-direct {v2, v3}, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;-><init>(Lcom/mahaan/tokensupport/MainActivity$1;)V

    .line 2007
    iput-object v10, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 2008
    iput-object v5, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->subTv:Landroid/widget/TextView;

    .line 2009
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailCardTicks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2012
    :goto_1b
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 2013
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 2014
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v3, 0x4

    .line 2015
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 2016
    iget-object v3, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v3, :cond_2b

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2b

    .line 2017
    invoke-virtual {v10, v15}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 2019
    const-string v4, "ShareChat AUD \u2713"

    goto :goto_1c

    :cond_28
    const-string v4, "Custom AUD"

    :goto_1c
    if-eqz v3, :cond_29

    .line 2020
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v5

    goto :goto_1d

    :cond_29
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v5

    :goto_1d
    if-eqz v3, :cond_2a

    .line 2021
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v3

    goto :goto_1e

    :cond_2a
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v3

    .line 2018
    :goto_1e
    invoke-static {v0, v4, v5, v3}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2023
    :cond_2b
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/TokenVault;->getPackagesBoundToAccount(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 2024
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2d

    .line 2025
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 2026
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    .line 2027
    :cond_2c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 2028
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " pinned"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v7

    .line 2027
    invoke-static {v0, v3, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2029
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2030
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Pinned to: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, ", "

    invoke-static {v3, v4}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    const/16 v19, 0x2

    const/16 v23, 0x1

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    goto :goto_20

    :cond_2d
    const/16 v19, 0x2

    const/16 v23, 0x1

    .line 2031
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-lez v3, :cond_2e

    .line 2032
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2035
    :cond_2e
    :goto_20
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 2036
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x6

    .line 2037
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v4, v3, v4, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 2038
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2040
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v5, "\u21bb Refresh"

    invoke-static {v0, v2, v5, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$58;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$58;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    .line 2041
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2047
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v5, "Claims"

    invoke-static {v0, v2, v5, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$59;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$59;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    .line 2048
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2054
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v3

    const-string v5, "\u270e Name"

    invoke-static {v0, v2, v5, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$60;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$60;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    .line 2055
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2061
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const-string v5, "JWT"

    invoke-static {v0, v2, v5, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$61;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$61;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    .line 2062
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2069
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v3

    const-string v5, "\u2715"

    invoke-static {v0, v2, v5, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$62;

    invoke-direct {v2, v0, v6}, Lcom/mahaan/tokensupport/MainActivity$62;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 2070
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move v11, v4

    move v1, v13

    move-object/from16 v7, v18

    move/from16 v4, v19

    move/from16 v5, v23

    move-object/from16 v6, v25

    goto/16 :goto_b

    :cond_2f
    if-nez v1, :cond_30

    .line 2080
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailAccountsContainer:Landroid/widget/LinearLayout;

    .line 2081
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    .line 2080
    const-string v2, "No Gmail accounts match search or filter."

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    :cond_30
    :goto_21
    return-void
.end method

.method private refreshGuidedCard()V
    .locals 6

    .line 1714
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 1715
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 1717
    :goto_0
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 1718
    iget-object v4, v4, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v5, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v4, v5, :cond_2

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 1724
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 1727
    :cond_4
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1728
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1729
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    const-string v3, "QUICK START GUIDE"

    invoke-static {p0, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1730
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    .line 1731
    const-string v3, "\u2713 1. Gmail account connected"

    goto :goto_2

    :cond_5
    const-string v3, "1. Sign in with your Gmail account"

    :goto_2
    if-eqz v0, :cond_6

    .line 1732
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    goto :goto_3

    :cond_6
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    :goto_3
    const/4 v5, 0x0

    if-eqz v0, :cond_7

    move-object v0, v5

    goto :goto_4

    .line 1733
    :cond_7
    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$51;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$51;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1730
    :goto_4
    invoke-direct {p0, v2, v3, v4, v0}, Lcom/mahaan/tokensupport/MainActivity;->addGuideStep(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1739
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->guidedCard:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_8

    .line 1740
    const-string v2, "\u2713 2. At least one clone patched"

    goto :goto_5

    :cond_8
    const-string v2, "2. Patch or clone a ShareChat APK"

    :goto_5
    if-eqz v1, :cond_9

    .line 1741
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v3

    goto :goto_6

    :cond_9
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    :goto_6
    if-eqz v1, :cond_a

    goto :goto_7

    .line 1742
    :cond_a
    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$52;

    invoke-direct {v5, p0}, Lcom/mahaan/tokensupport/MainActivity$52;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1739
    :goto_7
    invoke-direct {p0, v0, v2, v3, v5}, Lcom/mahaan/tokensupport/MainActivity;->addGuideStep(Landroid/widget/LinearLayout;Ljava/lang/String;ILjava/lang/Runnable;)V

    return-void
.end method

.method private refreshPatchTab()V
    .locals 23

    move-object/from16 v0, p0

    .line 2168
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchActiveContainer:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_26

    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->patchQueueContainer:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_26

    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->patchBuiltContainer:Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    goto/16 :goto_1b

    .line 2169
    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2170
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchUpdatesContainer:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2171
    :cond_1
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchQueueContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2172
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchBuiltContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v1, 0x0

    .line 2173
    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveBar:Landroid/widget/ProgressBar;

    .line 2174
    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveStatusTv:Landroid/widget/TextView;

    .line 2175
    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveTitleTv:Landroid/widget/TextView;

    .line 2177
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v6

    .line 2178
    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v8, 0x10

    const/4 v9, -0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v2, :cond_5

    .line 2179
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->patchActiveContainer:Landroid/widget/LinearLayout;

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2180
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2181
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2182
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2183
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2185
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastProgress()I

    move-result v4

    .line 2186
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v12, "ACTIVE BUILD ("

    invoke-direct {v5, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-lez v4, :cond_2

    .line 2187
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "% \u00b7 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_0

    :cond_2
    const-string v12, ""

    :goto_0
    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v6}, Ljava/util/Set;->size()I

    move-result v12

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " left)"

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2186
    invoke-static {v0, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveTitleTv:Landroid/widget/TextView;

    .line 2188
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v11, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2190
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v12

    const-string v13, "Open Live"

    invoke-static {v0, v3, v13, v5, v12}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v5

    new-instance v12, Lcom/mahaan/tokensupport/MainActivity$65;

    invoke-direct {v12, v0}, Lcom/mahaan/tokensupport/MainActivity$65;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2191
    invoke-virtual {v5, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2199
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v12

    const-string v13, "Cancel"

    invoke-static {v0, v3, v13, v5, v12}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$66;

    invoke-direct {v5, v0}, Lcom/mahaan/tokensupport/MainActivity$66;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2200
    invoke-virtual {v3, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2208
    new-instance v3, Landroid/widget/ProgressBar;

    const v5, 0x1010078

    invoke-direct {v3, v0, v1, v5}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    .line 2209
    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2210
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveBar:Landroid/widget/ProgressBar;

    if-gtz v4, :cond_3

    move v3, v10

    goto :goto_1

    :cond_3
    move v3, v11

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2211
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveBar:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2212
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2214
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLastStatusText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 2216
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_2

    :cond_4
    const-string v1, "Patching APK in background..."

    .line 2217
    :goto_2
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41380000    # 11.5f

    move-object/from16 v22, v2

    move-object v2, v1

    move-object/from16 v1, v22

    .line 2215
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchLiveStatusTv:Landroid/widget/TextView;

    .line 2221
    :cond_5
    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->findAvailableCloneUpdates()Ljava/util/List;

    move-result-object v1

    .line 2222
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/16 v12, 0xa

    const/4 v13, 0x6

    const-string v14, ")"

    const/16 v3, 0x24

    if-nez v2, :cond_6

    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->patchUpdatesContainer:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_6

    .line 2223
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2224
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "CLONE UPDATES AVAILABLE ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 2225
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;

    .line 2226
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2227
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2228
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2229
    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v13}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v4, v11, v5, v11, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 2230
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2232
    iget-object v5, v1, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->cloneApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v5, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v5, v3}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v5

    .line 2233
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v15

    invoke-direct {v8, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2234
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v13

    invoke-virtual {v8, v11, v11, v13, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2235
    invoke-virtual {v4, v5, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2237
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2238
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2239
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v11, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2240
    iget-object v8, v1, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->cloneApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v8, v8, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    move-object v13, v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    move-object v15, v1

    move-object v1, v5

    const/4 v5, 0x1

    move/from16 v18, v3

    const/high16 v3, 0x41580000    # 13.5f

    move-object v10, v8

    move-object v8, v2

    move-object v2, v10

    move/from16 v10, v18

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2241
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Clone v"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v15, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->cloneApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2192 Base v"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v15, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->baseApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ready"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2243
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    .line 2241
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2244
    invoke-virtual {v13, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2246
    const-string v1, "1-Tap Update"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v2

    const/4 v3, -0x1

    invoke-static {v0, v13, v1, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$67;

    invoke-direct {v2, v0, v15}, Lcom/mahaan/tokensupport/MainActivity$67;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;)V

    .line 2247
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v2, v8

    move v3, v10

    const/16 v8, 0x10

    const/4 v10, 0x1

    const/4 v13, 0x6

    goto/16 :goto_3

    :cond_6
    move v10, v3

    .line 2268
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 2269
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2270
    iget-object v3, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v4, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v3, v4, :cond_8

    .line 2271
    invoke-static {v2}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 2272
    :cond_8
    iget-boolean v3, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-nez v3, :cond_7

    .line 2273
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 2276
    :cond_9
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const-string v13, "  \u00b7  "

    if-nez v1, :cond_10

    .line 2277
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchQueueContainer:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 2278
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2279
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2280
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2281
    invoke-virtual {v15, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2282
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "APPS NEEDING GMAIL PATCH ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 2283
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2284
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_a

    invoke-interface {v6}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 2285
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 2286
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Fix All ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2287
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v5, -0x1

    .line 2286
    invoke-static {v0, v1, v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$68;

    invoke-direct {v3, v0, v2}, Lcom/mahaan/tokensupport/MainActivity$68;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 2288
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2295
    :cond_a
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v1, v11

    :goto_5
    if-ge v1, v6, :cond_10

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v16, v1, 0x1

    move-object v1, v2

    check-cast v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 2296
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2297
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 2298
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v3, 0x6

    .line 2299
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v11, v4, v11, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 2300
    invoke-virtual {v15, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2302
    iget-object v4, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v4, v10}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v4

    .line 2303
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v10}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v5, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2304
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v5, v11, v11, v3, v11}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2305
    invoke-virtual {v2, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2307
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 2308
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2309
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v11, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v4, v2

    .line 2310
    iget-object v2, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    move-object v5, v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    move-object v7, v5

    const/4 v5, 0x1

    move-object/from16 v20, v1

    move-object v1, v3

    const/high16 v3, 0x41580000    # 13.5f

    move-object v10, v7

    move-object/from16 v7, v20

    const/16 v20, 0x6

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2311
    iget-object v0, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v2, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v0, v2, :cond_b

    const/16 v21, 0x1

    goto :goto_6

    :cond_b
    move/from16 v21, v11

    .line 2312
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v21, :cond_c

    .line 2313
    const-string v2, "Update needed"

    goto :goto_7

    :cond_c
    const-string v2, "Unpatched"

    :goto_7
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v21, :cond_d

    .line 2314
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v0

    :goto_8
    move v4, v0

    goto :goto_9

    :cond_d
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v0

    goto :goto_8

    :goto_9
    const/4 v5, 0x0

    const/high16 v3, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    .line 2312
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2315
    invoke-virtual {v10, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v21, :cond_e

    .line 2317
    const-string v1, "Update"

    goto :goto_a

    :cond_e
    const-string v1, "Fix"

    :goto_a
    if-eqz v21, :cond_f

    .line 2318
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    :goto_b
    const/4 v3, -0x1

    goto :goto_c

    :cond_f
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    goto :goto_b

    .line 2317
    :goto_c
    invoke-static {v0, v10, v1, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$69;

    invoke-direct {v2, v0, v7}, Lcom/mahaan/tokensupport/MainActivity$69;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    .line 2319
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move/from16 v1, v16

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v10, 0x24

    goto/16 :goto_5

    .line 2329
    :cond_10
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->patchBuiltContainer:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->card(Landroid/content/Context;Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2330
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2331
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 2332
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2333
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2335
    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .line 2336
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 2337
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getBuildHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_11
    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/data/BuildRecord;

    .line 2338
    iget-object v7, v5, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    if-eqz v7, :cond_11

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_11

    .line 2339
    iget-object v7, v5, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 2342
    :cond_12
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "BUILT APKS & HISTORY ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v2, v4}, Lcom/mahaan/tokensupport/UiKit;->section(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 2343
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v11, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2344
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_13

    .line 2345
    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getBuiltApksTotalBytes(Landroid/content/Context;)J

    move-result-wide v4

    .line 2346
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Clear ("

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2347
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v7

    .line 2346
    invoke-static {v0, v2, v4, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Lcom/mahaan/tokensupport/MainActivity$70;

    invoke-direct {v4, v0}, Lcom/mahaan/tokensupport/MainActivity$70;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2348
    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2358
    :cond_13
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 2361
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    .line 2359
    const-string v2, "No built APKs cached yet. Pick an app, APK file, or folder above to patch or clone."

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2362
    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->updateNavBadges()V

    return-void

    :cond_14
    move-object v7, v1

    .line 2366
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Ljava/io/File;

    .line 2367
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/mahaan/tokensupport/data/BuildRecord;

    .line 2368
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 2369
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2370
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0xc

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2371
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v15, v2, v4, v5, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 2372
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x4

    .line 2374
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v2, v11, v4, v11, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2375
    invoke-virtual {v7, v15, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move/from16 v18, v1

    .line 2377
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2378
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2379
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2380
    invoke-virtual {v15, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v14, :cond_15

    .line 2382
    iget-object v4, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    if-eqz v4, :cond_15

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_15

    .line 2383
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_15
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 2384
    :goto_f
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v5

    move/from16 v17, v2

    move-object v2, v4

    move v4, v5

    const/4 v5, 0x1

    move/from16 v16, v3

    const/high16 v3, 0x41480000    # 12.5f

    move/from16 v12, v16

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2385
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v11, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v14, :cond_19

    .line 2389
    iget-boolean v2, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    if-eqz v2, :cond_16

    const-string v3, "v2+v3 OK"

    goto :goto_10

    :cond_16
    const-string v3, "Check"

    :goto_10
    if-eqz v2, :cond_17

    .line 2390
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v2

    goto :goto_11

    :cond_17
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v2

    .line 2391
    :goto_11
    iget-boolean v5, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    if-eqz v5, :cond_18

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v5

    goto :goto_12

    :cond_18
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    .line 2387
    :goto_12
    invoke-static {v0, v3, v2, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_19
    if-eqz v14, :cond_1a

    .line 2394
    iget-object v1, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 2395
    iget-object v1, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    goto :goto_13

    :cond_1a
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/BuiltApksDialog;->inferPackageFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2397
    :goto_13
    invoke-static {v0, v10, v1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    move-result-object v2

    if-eqz v2, :cond_1b

    .line 2398
    iget-object v3, v2, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1b

    .line 2399
    iget-object v3, v2, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    goto :goto_14

    :cond_1b
    move-object v3, v1

    .line 2400
    :goto_14
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1c

    .line 2401
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-static {v5, v1}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1c

    move/from16 v5, v18

    goto :goto_15

    :cond_1c
    move v5, v11

    :goto_15
    if-eqz v5, :cond_1d

    .line 2402
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_1d

    move/from16 v16, v18

    goto :goto_16

    :cond_1d
    move/from16 v16, v11

    .line 2404
    :goto_16
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v20

    invoke-static/range {v20 .. v21}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v14, :cond_1e

    .line 2405
    iget v9, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    if-lez v9, :cond_1e

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v14, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    const-string v12, " hooks"

    .line 0
    invoke-static {v9, v4, v12}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_1e
    if-eqz v2, :cond_1f

    .line 2407
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  \u00b7  Conflict: "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v2, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictLabel:Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_18

    :cond_1f
    if-eqz v5, :cond_21

    if-eqz v16, :cond_20

    .line 2409
    const-string v5, "  \u00b7  Mahaan key installed"

    goto :goto_17

    :cond_20
    const-string v5, "  \u00b7  Needs Uninstall & Install"

    :goto_17
    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_21
    :goto_18
    if-eqz v2, :cond_22

    .line 2412
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    goto :goto_19

    :cond_22
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v5

    :goto_19
    const/4 v9, 0x0

    move-object v12, v3

    const/high16 v3, 0x41300000    # 11.0f

    move/from16 v19, v9

    move-object v9, v1

    move-object v1, v15

    move-object v15, v12

    move-object v12, v2

    move-object v2, v4

    move v4, v5

    move/from16 v5, v19

    const/high16 v19, 0x3f800000    # 1.0f

    .line 2411
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2414
    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$71;

    invoke-direct {v2, v0, v10, v14}, Lcom/mahaan/tokensupport/MainActivity$71;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Lcom/mahaan/tokensupport/data/BuildRecord;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2421
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2422
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v3, 0x4

    .line 2423
    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v11, v3, v11, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 2424
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v12, :cond_23

    .line 2426
    invoke-virtual {v15}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23

    .line 2427
    const-string v1, "Uninstall & Install"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v3

    const/4 v5, -0x1

    invoke-static {v0, v2, v1, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$72;

    invoke-direct {v3, v0, v15, v10}, Lcom/mahaan/tokensupport/MainActivity$72;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;)V

    .line 2428
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1a

    :cond_23
    const/4 v5, -0x1

    .line 2435
    const-string v1, "Install"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0, v2, v1, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$73;

    invoke-direct {v3, v0, v10, v9}, Lcom/mahaan/tokensupport/MainActivity$73;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Ljava/lang/String;)V

    .line 2436
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2443
    :goto_1a
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Share"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$74;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$74;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    .line 2444
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2450
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Save"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$75;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$75;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    .line 2451
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2457
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, ".apks"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_24

    .line 2458
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Sys"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$76;

    invoke-direct {v3, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$76;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    .line 2459
    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2466
    :cond_24
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v3

    const-string v4, "\u2715"

    invoke-static {v0, v2, v4, v1, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$77;

    invoke-direct {v2, v0, v10}, Lcom/mahaan/tokensupport/MainActivity$77;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    .line 2467
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v9, -0x2

    const/16 v12, 0xa

    goto/16 :goto_e

    .line 2475
    :cond_25
    invoke-direct {v0}, Lcom/mahaan/tokensupport/MainActivity;->updateNavBadges()V

    :cond_26
    :goto_1b
    return-void
.end method

.method private refreshTargets()V
    .locals 3

    .line 2824
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    const-string v1, "scan_all_apps"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    .line 2825
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/MainActivity;->scanInProgress:Z

    .line 2826
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2827
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V

    :cond_0
    if-eqz v0, :cond_1

    .line 2829
    const-string v1, "Scanning all user apps..."

    goto :goto_0

    :cond_1
    const-string v1, "Scanning ShareChat & patched apps..."

    :goto_0
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 2830
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$84;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$84;-><init>(Lcom/mahaan/tokensupport/MainActivity;Z)V

    const-string p0, "mahaan-app-scan"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2866
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private refreshTokenUiAndAutoOpen()V
    .locals 5

    .line 1588
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiOnly()V

    .line 1589
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getLastCaptureSeq(Landroid/content/Context;)J

    move-result-wide v0

    .line 1590
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v2, :cond_3

    .line 1591
    iget-wide v3, p0, Lcom/mahaan/tokensupport/MainActivity;->lastHandledAutoOpenSeq:J

    cmp-long v3, v0, v3

    if-lez v3, :cond_3

    .line 1592
    iput-wide v0, p0, Lcom/mahaan/tokensupport/MainActivity;->lastHandledAutoOpenSeq:J

    .line 1593
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "last_auto_open_seq"

    invoke-interface {v3, v4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1594
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Token ready in ContentProvider for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 1595
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1596
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->advanceAfterCapture()Ljava/lang/String;

    move-result-object v0

    .line 1597
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->renderBatchRefreshBar()V

    if-eqz v0, :cond_0

    .line 1598
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1599
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$50;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$50;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    const-wide/16 v3, 0x2ee

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1608
    :cond_0
    const-string v0, "All expiring Gmail accounts refreshed \u2713"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 1612
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingLaunchAfterLoginPkg:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1613
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingLaunchAfterLoginPkg:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1614
    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingLaunchAfterLoginPkg:Ljava/lang/String;

    .line 1615
    const-string v1, "Resuming launch for "

    const-string v2, "..."

    .line 0
    invoke-static {v1, v0, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1615
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 1616
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackage(Ljava/lang/String;)V

    return-void

    .line 1617
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isAutoOpenEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1618
    const-string v0, "Auto-opening selected app..."

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 1619
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->openFirstSelectedDirect()V

    :cond_3
    return-void
.end method

.method private refreshTokenUiOnly()V
    .locals 1

    .line 1579
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateStatusCard()V

    .line 1580
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V

    .line 1581
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshGmailTab()V

    .line 1582
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshGuidedCard()V

    .line 1583
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateHeaderContext()V

    .line 1584
    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshClipboardBanner()V

    :cond_0
    return-void
.end method

.method private refreshToolsPulls()V
    .locals 17

    move-object/from16 v0, p0

    .line 2508
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsProviderStatusTv:Landroid/widget/TextView;

    if-eqz v1, :cond_f

    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsPullsContainer:Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    goto/16 :goto_b

    .line 2509
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Provider: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity;->queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2510
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsPullsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 2512
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getPullHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    .line 2513
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2514
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsPullsContainer:Landroid/widget/LinearLayout;

    .line 2516
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    .line 2514
    const-string v2, "No pulls recorded yet. Tap \'Test Now\' or open a patched ShareChat clone."

    const/high16 v3, 0x41380000    # 11.5f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    return-void

    .line 2519
    :cond_1
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v1

    const/16 v7, 0x8

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    if-ge v10, v8, :cond_f

    .line 2521
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    .line 2522
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2523
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 2524
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v1, 0x4

    .line 2525
    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v1

    invoke-virtual {v12, v9, v2, v9, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 2526
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->toolsPullsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2528
    iget-object v1, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    const/16 v2, 0x18

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 2529
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2530
    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v3, v9, v9, v2, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 2531
    invoke-virtual {v12, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2533
    iget-object v1, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2534
    const-string v2, "SERVED"

    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "SERVED_FALLBACK"

    const/4 v4, 0x1

    if-nez v2, :cond_3

    const-string v2, "SERVED_BOUND"

    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 2535
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 2536
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "SERVED_POOL"

    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 2537
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v2, v9

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v4

    .line 2538
    :goto_2
    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    if-eqz v5, :cond_4

    const-string v13, "AUD_MISMATCH"

    invoke-virtual {v5, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v13, v4

    goto :goto_3

    :cond_4
    move v13, v9

    :goto_3
    if-eqz v13, :cond_5

    .line 2539
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v5

    :goto_4
    move v14, v5

    goto :goto_5

    .line 2540
    :cond_5
    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v5

    goto :goto_4

    :cond_6
    if-eqz v2, :cond_7

    .line 2541
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v5

    goto :goto_4

    :cond_7
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v5

    goto :goto_4

    :goto_5
    if-eqz v13, :cond_8

    .line 2542
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    :goto_6
    move v15, v2

    goto :goto_7

    .line 2543
    :cond_8
    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    goto :goto_6

    :cond_9
    if-eqz v2, :cond_a

    .line 2544
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v2

    goto :goto_6

    :cond_a
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v2

    goto :goto_6

    .line 2546
    :goto_7
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2547
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2548
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v9, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2549
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, ""

    goto :goto_8

    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    invoke-static {v4}, Lcom/mahaan/tokensupport/MainActivity;->shortenEmail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_8
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2550
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/high16 v3, 0x41380000    # 11.5f

    move-object/from16 v16, v2

    move-object v2, v1

    move-object/from16 v1, v16

    .line 2549
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2551
    iget-wide v2, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v0

    .line 2552
    iget-object v2, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    if-eqz v2, :cond_c

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u00b7  "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_c
    move-object v2, v0

    if-eqz v13, :cond_d

    .line 2554
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v0

    :goto_9
    move v4, v0

    goto :goto_a

    :cond_d
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v0

    goto :goto_9

    :goto_a
    const/4 v5, 0x0

    const/high16 v3, 0x41200000    # 10.0f

    move-object/from16 v0, p0

    .line 2553
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 2555
    invoke-virtual {v12, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2557
    iget-object v1, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-static {v0, v1, v14, v15}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2558
    const-string v1, "BLOCKED_EXPIRED"

    iget-object v2, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, v11, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    .line 2559
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v2

    const-string v3, "\u21bb"

    invoke-static {v0, v12, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$78;

    invoke-direct {v2, v0, v11}, Lcom/mahaan/tokensupport/MainActivity$78;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/TokenVault$PullEvent;)V

    .line 2560
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_f
    :goto_b
    return-void
.end method

.method private refreshToolsStorageSummary()V
    .locals 7

    .line 2499
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsStorageSubTv:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2500
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 2501
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getBuiltApksTotalBytes(Landroid/content/Context;)J

    move-result-wide v1

    .line 2502
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->measurePatcherTempBytes()J

    move-result-wide v3

    .line 2503
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsStorageSubTv:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Built APKs: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")  \u00b7  Temp Cache: "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2504
    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2503
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private refreshToolsTab()V
    .locals 4

    .line 2479
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserSub:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserIcon:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 2480
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getDefaultBrowser(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 2481
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    .line 2485
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserSub:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 2482
    const-string v0, "System Default Browser (tap to choose)"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2483
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserIcon:Landroid/widget/ImageView;

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/UiKit;->bindAppIcon(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V

    goto :goto_0

    .line 2485
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2486
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsBrowserIcon:Landroid/widget/ImageView;

    invoke-static {p0, v1, v0}, Lcom/mahaan/tokensupport/UiKit;->bindAppIcon(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 2489
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsClientIdSub:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 2490
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 2491
    const-string v1, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 2492
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->toolsClientIdSub:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v1, :cond_2

    const-string v1, "[Default ShareChat] "

    goto :goto_1

    :cond_2
    const-string v1, "[Custom] "

    :goto_1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2494
    :cond_3
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsStorageSummary()V

    .line 2495
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsPulls()V

    return-void
.end method

.method private registerEventReceiver()V
    .locals 2

    .line 4136
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->receiverRegistered:Z

    if-eqz v0, :cond_0

    return-void

    .line 4137
    :cond_0
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 4138
    const-string v1, "com.mahaan.tokensupport.ACTION_TOKEN_CAPTURED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4139
    const-string v1, "com.mahaan.tokensupport.ACTION_PROVIDER_QUERIED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4140
    const-string v1, "com.mahaan.tokensupport.ACTION_SERVER_STATE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4141
    const-string v1, "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4142
    const-string v1, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 4143
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->eventReceiver:Landroid/content/BroadcastReceiver;

    invoke-static {p0, v1, v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->registerInternalReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    const/4 v0, 0x1

    .line 4144
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->receiverRegistered:Z

    return-void
.end method

.method private renderBatchRefreshBar()V
    .locals 10

    .line 3856
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailBatchBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 3857
    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 3858
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->isRunning()Z

    move-result v0

    .line 3862
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailBatchBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    if-nez v0, :cond_1

    .line 3859
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 3862
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 3863
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3864
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 3865
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 3866
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x1

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v7

    invoke-static {v1, v5, v6, v7}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3867
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v1, v3, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 3868
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v9, -0x2

    invoke-direct {v1, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3870
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v0, v2, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 3871
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailBatchBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3873
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->formatStatus()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    const/4 v8, 0x1

    const/high16 v6, 0x41380000    # 11.5f

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    .line 3874
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v0, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 3875
    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result p0

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v0

    const-string v1, "Skip"

    invoke-static {v3, v4, v1, p0, v0}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$114;

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity$114;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3876
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3885
    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result p0

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v0

    const-string v1, "Stop"

    invoke-static {v3, v4, v1, p0, v0}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$115;

    invoke-direct {v0, v3}, Lcom/mahaan/tokensupport/MainActivity$115;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3886
    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private requestNotificationPermIfNeeded()V
    .locals 5

    .line 2796
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 2797
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 2798
    const-string v2, "asked_notif_perm"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2799
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v4, 0x1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2801
    :try_start_0
    new-array v1, v4, [Ljava/lang/String;

    aput-object v0, v1, v3

    const/16 v0, 0x3e9

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private resolveApkPathForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 4010
    :cond_0
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    if-eqz v1, :cond_1

    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    return-object p0

    .line 4012
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->publicSourceDir:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    return-object v0
.end method

.method private resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_4

    .line 4157
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 4158
    :cond_0
    const-string v0, "self-test"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 4160
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 4161
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    .line 4160
    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 4162
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_2
    return-object p1

    .line 4158
    :cond_3
    :goto_0
    const-string p0, "Self-Test"

    return-object p0

    .line 4157
    :cond_4
    :goto_1
    const-string p0, "unknown"

    return-object p0
.end method

.method private runDeepDiagnosticsDialog()V
    .locals 4

    .line 4337
    const-string v0, ""

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 4338
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Studio Diagnostics & Support Report"

    .line 4339
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Checking IPC, listener, signer, hook DEX, installer permission..."

    .line 4340
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$126;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$126;-><init>(Lcom/mahaan/tokensupport/MainActivity;[Ljava/lang/String;)V

    .line 4341
    const-string v3, "Copy Report"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$125;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$125;-><init>(Lcom/mahaan/tokensupport/MainActivity;[Ljava/lang/String;)V

    .line 4350
    const-string v3, "Share"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Close"

    const/4 v3, 0x0

    .line 4365
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 4366
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 4367
    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 4369
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$127;

    invoke-direct {v3, p0, v0, v1}, Lcom/mahaan/tokensupport/MainActivity$127;-><init>(Lcom/mahaan/tokensupport/MainActivity;[Ljava/lang/String;Landroid/app/AlertDialog;)V

    const-string p0, "mahaan-deep-diag"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 4424
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private runProviderSelfTest()V
    .locals 2

    .line 4099
    const-string v0, "1"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4100
    const-string v1, "Self-test: "

    .line 0
    invoke-static {v1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4100
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 4101
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    .line 4102
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateStatusCard()V

    return-void
.end method

.method private saveBuiltApkPrompt(Ljava/io/File;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 3784
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 3788
    :cond_0
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingSaveBuiltApk:Ljava/io/File;

    .line 3789
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3790
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 3791
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".apks"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3792
    const-string v1, "*/*"

    goto :goto_0

    :cond_1
    const-string v1, "application/vnd.android.package-archive"

    .line 3791
    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3793
    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x3ec

    .line 3795
    :try_start_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3797
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File saver unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 3797
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 3785
    :cond_2
    :goto_1
    const-string p1, "APK file not found."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private saveBuiltApkToUri(Landroid/net/Uri;)V
    .locals 3

    .line 4028
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingSaveBuiltApk:Ljava/io/File;

    const/4 v1, 0x0

    .line 4029
    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->pendingSaveBuiltApk:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 4030
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 4031
    :cond_0
    const-string v1, "Saving APK..."

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    .line 4032
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$119;

    invoke-direct {v2, p0, v0, p1}, Lcom/mahaan/tokensupport/MainActivity$119;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Landroid/net/Uri;)V

    const-string p0, "mahaan-save-apk"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 4052
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private selectedPackages()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3502
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 3503
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 3504
    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "sel_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 3505
    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private setLegacySystemBarColors(II)V
    .locals 1

    .line 2734
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2735
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2736
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method private setNavBadge(III)V
    .locals 1

    .line 1498
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->navBadges:[Landroid/widget/TextView;

    aget-object p1, v0, p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-gtz p2, :cond_1

    const/16 p0, 0x8

    .line 1501
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1
    const/16 v0, 0x63

    if-le p2, v0, :cond_2

    .line 1504
    const-string p2, "99+"

    goto :goto_0

    :cond_2
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x9

    .line 1505
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result p2

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->navBg(Landroid/content/Context;)I

    move-result p0

    invoke-static {p3, p2, v0, p0}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    .line 1506
    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private shareBuiltApkFile(Ljava/io/File;)V
    .locals 5

    .line 3928
    const-string v0, "Share "

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 3929
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "content://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".fileprovider/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 3930
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3931
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".apks"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 3932
    const-string v3, "application/zip"

    goto :goto_0

    :cond_1
    const-string v3, "application/vnd.android.package-archive"

    .line 3931
    :goto_0
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 3933
    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 3934
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v1, 0x1

    .line 3935
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3937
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

    .line 3939
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Share error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 3939
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static shortenEmail(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    .line 4169
    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x40

    .line 4170
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 4171
    const-string v1, "\u2026"

    const/4 v2, 0x0

    const/16 v3, 0xa

    if-le v0, v3, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 4172
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x14

    if-le v0, v3, :cond_2

    const/16 v0, 0x12

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private showAppBindingSheet(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 3397
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showAppBindingSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method private showBrowserPickerForLogin(Ljava/lang/String;)V
    .locals 6

    .line 2591
    invoke-static {p0}, Lcom/mahaan/tokensupport/AppScanner;->findInstalledBrowsers(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 2592
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2593
    const-string p1, "No web browsers found."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 2600
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getDefaultBrowser(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$80;

    invoke-direct {v5, p0, p1}, Lcom/mahaan/tokensupport/MainActivity$80;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 2596
    const-string v1, "Login with Browser"

    const-string v2, "Saves as your default login browser & opens Google sign-in"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/BottomSheets;->showBrowserPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V

    return-void
.end method

.method private showClientIdDialog()V
    .locals 1

    .line 4056
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    return-void
.end method

.method private showCloneMatrixDialog()V
    .locals 0

    .line 4258
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showCloneMatrixDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V

    return-void
.end method

.method private showCrashFallback(Ljava/lang/Throwable;)V
    .locals 6

    .line 2655
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    .line 2656
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2657
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2658
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 2659
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2660
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/16 v4, 0x20

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x18

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 2661
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2663
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2664
    const-string v3, "Mahaan Token Studio \u2014 Error Report"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41900000    # 18.0f

    const/4 v4, 0x2

    .line 2665
    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2666
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2667
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2668
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2670
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    const/4 v3, -0x1

    const-string v5, "Copy Crash Log"

    invoke-static {p0, v1, v5, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$82;

    invoke-direct {v3, p0, p1}, Lcom/mahaan/tokensupport/MainActivity$82;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 2671
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2678
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v5, "Reset Cache & Retry"

    invoke-static {p0, v1, v5, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->button(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$83;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/MainActivity$83;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2679
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2687
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2688
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 2689
    invoke-virtual {v2, v4, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 2690
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2691
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0xc

    .line 2692
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result p1

    const/4 v3, 0x0

    invoke-virtual {v2, v3, p1, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2693
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2694
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method private showDefaultBrowserSetting()V
    .locals 6

    .line 2571
    invoke-static {p0}, Lcom/mahaan/tokensupport/AppScanner;->findInstalledBrowsers(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 2576
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getDefaultBrowser(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$79;

    invoke-direct {v5, p0}, Lcom/mahaan/tokensupport/MainActivity$79;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2572
    const-string v1, "Default Login Browser"

    const-string v2, "Used automatically whenever you tap Login with Gmail"

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/BottomSheets;->showBrowserPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V

    return-void
.end method

.method private showEditNicknameDialog(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 7

    .line 2100
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v0

    .line 2101
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2102
    const-string v2, "e.g. Main, Sticker 24, Alt 2"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 2103
    iget-object v2, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    .line 2104
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2105
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x12

    .line 2106
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x8

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 2107
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2110
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Nickname for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2111
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 2112
    invoke-virtual {p1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$64;

    invoke-direct {v2, p0, v0, v1}, Lcom/mahaan/tokensupport/MainActivity$64;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/widget/EditText;)V

    .line 2113
    const-string p0, "Save"

    invoke-virtual {p1, p0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 2120
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 2121
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showExtractClientIdFromAppDialog()V
    .locals 1

    .line 4060
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showExtractClientIdFromAppDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    return-void
.end method

.method private showJwtInspectorForAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 1

    .line 3692
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showJwtInspectorForAccount(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    return-void
.end method

.method private showPasteTokenDialog()V
    .locals 1

    .line 2808
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showPasteTokenDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    return-void
.end method

.method private showPreviousCrashIfAny()V
    .locals 6

    .line 2638
    const-string v0, "Previous crash log:\n"

    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "last_crash.txt"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2639
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 2640
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x4000

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    new-array v2, v2, [B

    .line 2641
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2644
    :try_start_1
    invoke-virtual {v3, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2646
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 2648
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    if-lez v4, :cond_1

    .line 2649
    new-instance v1, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v5, v4, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p0

    .line 2646
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 2647
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    :goto_0
    return-void
.end method

.method private showSwitchAndOpenSheet(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 3401
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showSwitchAndOpenSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method private static sortChipLabel(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 3311
    const-string p0, "\u21c5 Recent"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    .line 3312
    const-string p0, "\u21c5 A-Z"

    return-object p0

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    .line 3313
    const-string p0, "\u21c5 Fix"

    return-object p0

    .line 3314
    :cond_2
    const-string p0, "\u21c5 Smart"

    return-object p0
.end method

.method private startBatchRefreshExpiring()V
    .locals 2

    const-wide/16 v0, 0x258

    .line 3843
    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getExpiringAccounts(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v0

    .line 3844
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3845
    const-string v0, "All saved Gmail tokens are healthy (>10m left)!"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 3848
    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v1, v0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->start(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3849
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->renderBatchRefreshBar()V

    .line 3850
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchRefresh:Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->currentEmail()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 3851
    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->startLogin(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private startCaptureService(Z)V
    .locals 2

    .line 2752
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/TokenServerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2753
    const-string v1, "com.mahaan.tokensupport.SERVER_START"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 2754
    const-string v1, "keep_alive"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2755
    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 2757
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not start capture service: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 2757
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method private startLogin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 2762
    const-string v0, " (hint: "

    const-string v1, "Google sign-in opened"

    const-string v2, "https://accounts.google.com/o/oauth2/v2/auth?client_id="

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->requestNotificationPermIfNeeded()V

    .line 2764
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/MainActivity;->startCaptureService(Z)V

    .line 2765
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2766
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 2768
    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&redirect_uri="

    .line 2769
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "http://localhost:43213"

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&response_type="

    .line 2770
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "id_token token"

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&scope="

    .line 2771
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "openid email profile"

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&nonce=mahaan"

    .line 2772
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_0

    .line 2774
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2775
    const-string v2, "&login_hint="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_4

    .line 2777
    :cond_0
    const-string v2, "&prompt=select_account"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    if-eqz p2, :cond_1

    .line 2780
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 2781
    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getDefaultBrowser(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    .line 2782
    :goto_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isUseCustomTabsEnabled(Landroid/content/Context;)Z

    move-result v2

    .line 2784
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3, p2, v2}, Lcom/mahaan/tokensupport/ui/CustomTabHelper;->buildOAuthIntent(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p2

    .line 2785
    invoke-virtual {p0, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 2786
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v2, :cond_2

    .line 2787
    const-string v1, " (Custom Tab)"

    goto :goto_2

    :cond_2
    const-string v1, " (Browser)"

    :goto_2
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_3

    .line 2788
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_3
    const-string p1, ""

    :goto_3
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2786
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 2790
    :goto_4
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Could not start Google sign-in: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p2

    .line 2790
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    .line 2791
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Could not open browser: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 2791
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private switchTab(I)V
    .locals 6

    .line 1425
    iput p1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    const/4 v3, 0x1

    if-ge v1, v2, :cond_9

    if-ne v1, p1, :cond_0

    goto :goto_1

    :cond_0
    move v3, v0

    .line 1428
    :goto_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->tabScrolls:[Landroid/widget/ScrollView;

    aget-object v2, v2, v1

    if-eqz v2, :cond_2

    if-eqz v3, :cond_1

    move v4, v0

    goto :goto_2

    :cond_1
    const/16 v4, 0x8

    .line 1429
    :goto_2
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1431
    :cond_2
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navIcons:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    if-eqz v2, :cond_5

    if-eqz v3, :cond_3

    .line 1432
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    goto :goto_3

    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    :goto_3
    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1433
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navIcons:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    if-eqz v3, :cond_4

    .line 1434
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    invoke-static {v4, v5, v0, v0}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    .line 1433
    :goto_4
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1436
    :cond_5
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navLabels:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v2, :cond_8

    if-eqz v3, :cond_6

    .line 1437
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    goto :goto_5

    :cond_6
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    :goto_5
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1438
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->navLabels:[Landroid/widget/TextView;

    aget-object v2, v2, v1

    if-eqz v3, :cond_7

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_6

    :cond_7
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_6
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1441
    :cond_9
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateHeaderContext()V

    if-ne p1, v3, :cond_a

    .line 1443
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshGmailTab()V

    .line 1444
    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshClipboardBanner()V

    return-void

    :cond_a
    const/4 v0, 0x2

    if-ne p1, v0, :cond_b

    .line 1446
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V

    return-void

    :cond_b
    const/4 v0, 0x3

    if-ne p1, v0, :cond_c

    .line 1448
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsTab()V

    :cond_c
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 4205
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private unregisterEventReceiver()V
    .locals 1

    .line 4148
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->receiverRegistered:Z

    if-nez v0, :cond_0

    return-void

    .line 4150
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->eventReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 v0, 0x0

    .line 4153
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->receiverRegistered:Z

    return-void
.end method

.method private updateBatchActionBar()V
    .locals 5

    .line 3350
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 3351
    :cond_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->selectedPackages()Ljava/util/List;

    move-result-object v0

    .line 3352
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/MainActivity;->multiSelectMode:Z

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_0

    .line 3356
    :cond_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 3357
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3359
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Open ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const/4 v4, -0x1

    invoke-static {p0, v1, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$100;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/MainActivity$100;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3360
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3366
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Pin Gmail"

    invoke-static {p0, v1, v4, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$101;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$101;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 3367
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3373
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Fix Outdated"

    invoke-static {p0, v1, v4, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$102;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$102;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 3374
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3380
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    const-string v4, "Clear"

    invoke-static {p0, v1, v4, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$103;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$103;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 3381
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 3353
    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->batchActionBar:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private updateCountdownOnly()V
    .locals 23

    move-object/from16 v0, p0

    .line 1631
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 1632
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusTitleTv:Landroid/widget/TextView;

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusAvatarHost:Landroid/widget/FrameLayout;

    if-nez v2, :cond_0

    goto/16 :goto_f

    .line 1634
    :cond_0
    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 1635
    iget v2, v0, Lcom/mahaan/tokensupport/MainActivity;->cachedAccountCount:I

    .line 1636
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSwitchBtn:Landroid/widget/TextView;

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eqz v3, :cond_2

    if-lez v2, :cond_1

    move v6, v5

    goto :goto_0

    :cond_1
    move v6, v4

    .line 1637
    :goto_0
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 1639
    :cond_2
    iget-object v3, v0, Lcom/mahaan/tokensupport/MainActivity;->statusNextBtn:Landroid/widget/TextView;

    const/4 v6, 0x1

    if-eqz v3, :cond_4

    if-le v2, v6, :cond_3

    move v2, v5

    goto :goto_1

    :cond_3
    move v2, v4

    .line 1640
    :goto_1
    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    const/16 v2, 0x26

    const/4 v3, -0x1

    if-nez v1, :cond_5

    .line 1643
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusAvatarHost:Landroid/widget/FrameLayout;

    .line 1644
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v6

    .line 1643
    const-string v7, "?"

    invoke-static {v0, v7, v5, v6, v2}, Lcom/mahaan/tokensupport/UiKit;->circleAvatar(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1645
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusTitleTv:Landroid/widget/TextView;

    const-string v2, "No Gmail connected"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1646
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSubTv:Landroid/widget/TextView;

    const-string v2, "Tap here or Login to connect an account"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1647
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSubTv:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1648
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    const-string v2, "Login"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1649
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v5

    const v6, 0x33ffffff

    invoke-static {v2, v5, v6}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1650
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1651
    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1a

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 1655
    :cond_5
    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v7

    .line 1656
    iget-object v8, v0, Lcom/mahaan/tokensupport/MainActivity;->statusAvatarHost:Landroid/widget/FrameLayout;

    .line 1657
    invoke-static {v7}, Lcom/mahaan/tokensupport/UiKit;->avatarBgForKey(Ljava/lang/String;)I

    move-result v9

    invoke-static {v7}, Lcom/mahaan/tokensupport/UiKit;->avatarFgForKey(Ljava/lang/String;)I

    move-result v10

    .line 1656
    invoke-static {v0, v7, v9, v10, v2}, Lcom/mahaan/tokensupport/UiKit;->circleAvatar(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1658
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->statusTitleTv:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-wide/16 v7, 0x0

    .line 1660
    invoke-virtual {v1, v7, v8}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v2

    .line 1661
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v9

    .line 1662
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const-wide/16 v13, 0x3e8

    div-long/2addr v11, v13

    .line 1663
    iget-wide v13, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    cmp-long v15, v13, v7

    const-wide/16 v16, 0x12c

    if-lez v15, :cond_6

    add-long v11, v11, v16

    cmp-long v11, v13, v11

    if-lez v11, :cond_6

    move v11, v6

    goto :goto_2

    :cond_6
    move v11, v5

    .line 1664
    :goto_2
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v12

    .line 1665
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatExpiryClock()Ljava/lang/String;

    move-result-object v13

    .line 1666
    iget-object v14, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSubTv:Landroid/widget/TextView;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v18, ""

    if-eqz v11, :cond_7

    const-string v19, "CLOCK SKEW! "

    move-wide/from16 v21, v7

    move-object/from16 v7, v19

    move-wide/from16 v19, v21

    goto :goto_3

    :cond_7
    move-wide/from16 v19, v7

    move-object/from16 v7, v18

    :goto_3
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_8

    .line 1667
    const-string v7, "EXPIRED \u00b7 "

    .line 0
    invoke-static {v7, v12}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    .line 1667
    :cond_8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 ends "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_4
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1668
    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->isServerListening()Z

    move-result v7

    if-eqz v7, :cond_9

    const-string v18, " \u00b7 :43213 on"

    :cond_9
    move-object/from16 v7, v18

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1666
    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v2, :cond_a

    .line 1669
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v7

    goto :goto_6

    :cond_a
    if-nez v11, :cond_c

    cmp-long v7, v9, v19

    if-lez v7, :cond_b

    cmp-long v7, v9, v16

    if-gez v7, :cond_b

    goto :goto_5

    .line 1670
    :cond_b
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v7

    goto :goto_6

    :cond_c
    :goto_5
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v7

    .line 1671
    :goto_6
    iget-object v8, v0, Lcom/mahaan/tokensupport/MainActivity;->statusSubTv:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1673
    iget-object v8, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_d

    const-string v9, "\u21bb Refresh"

    goto :goto_7

    :cond_d
    const-string v9, "\u21bb"

    :goto_7
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1674
    iget-object v8, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_e

    .line 1675
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v9

    goto :goto_8

    :cond_e
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v9

    :goto_8
    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    const/16 v10, 0x22

    invoke-static {v0, v10}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v10

    .line 1674
    invoke-static {v9, v4, v10}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1676
    iget-object v4, v0, Lcom/mahaan/tokensupport/MainActivity;->statusActionBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_f

    move v8, v3

    goto :goto_9

    :cond_f
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v8

    :goto_9
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1678
    iget-object v4, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlTrack:Landroid/widget/LinearLayout;

    const/4 v8, 0x0

    const/4 v9, 0x3

    const v10, 0x3cf5c28f    # 0.03f

    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz v4, :cond_11

    iget-object v12, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlFill:Landroid/view/View;

    if-eqz v12, :cond_11

    iget-object v12, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlSpacer:Landroid/view/View;

    if-eqz v12, :cond_11

    .line 1679
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    if-eqz v2, :cond_10

    move v1, v11

    goto :goto_a

    .line 1680
    :cond_10
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->ttlFraction()F

    move-result v1

    invoke-static {v10, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 1681
    :goto_a
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlFill:Landroid/view/View;

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v4

    invoke-static {v7, v4, v5, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1682
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlFill:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1684
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity;->ttlSpacer:Landroid/view/View;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    sub-float v1, v11, v1

    .line 1685
    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-direct {v4, v5, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1684
    invoke-virtual {v2, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1688
    :cond_11
    iget v1, v0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    if-ne v1, v6, :cond_1a

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailCardTicks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 1689
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity;->gmailCardTicks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;

    .line 1690
    iget-object v4, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v4, :cond_12

    iget-object v6, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->subTv:Landroid/widget/TextView;

    if-nez v6, :cond_13

    goto :goto_b

    :cond_13
    move-wide/from16 v6, v19

    .line 1691
    invoke-virtual {v4, v6, v7}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v4

    .line 1694
    iget-object v6, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v4, :cond_14

    .line 1693
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v12, "Expired ("

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_c

    .line 1694
    :cond_14
    invoke-virtual {v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v6

    .line 1695
    :goto_c
    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-wide v12, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    const-wide/16 v19, 0x0

    cmp-long v7, v12, v19

    if-lez v7, :cond_15

    .line 1696
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 used "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-wide v12, v6, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    invoke-static {v12, v13}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1698
    :cond_15
    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->subTv:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v4, :cond_16

    .line 1699
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v6

    goto :goto_d

    .line 1700
    :cond_16
    iget-object v6, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v6

    cmp-long v6, v6, v16

    if-gez v6, :cond_17

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v6

    goto :goto_d

    :cond_17
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v6

    .line 1701
    :goto_d
    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->subTv:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1702
    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barFill:Landroid/view/View;

    if-eqz v7, :cond_19

    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barGap:Landroid/view/View;

    if-eqz v7, :cond_19

    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-wide v12, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v19, 0x0

    cmp-long v12, v12, v19

    if-lez v12, :cond_12

    if-eqz v4, :cond_18

    move v4, v11

    goto :goto_e

    .line 1703
    :cond_18
    invoke-virtual {v7}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->ttlFraction()F

    move-result v4

    invoke-static {v10, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1704
    :goto_e
    iget-object v7, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barFill:Landroid/view/View;

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/MainActivity;->dp(I)I

    move-result v12

    invoke-static {v6, v12, v5, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1705
    iget-object v6, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barFill:Landroid/view/View;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1706
    iget-object v2, v2, Lcom/mahaan/tokensupport/MainActivity$GmailCardTick;->barGap:Landroid/view/View;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    sub-float v4, v11, v4

    .line 1707
    invoke-static {v8, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-direct {v6, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1706
    invoke-virtual {v2, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_b

    :cond_19
    const-wide/16 v19, 0x0

    goto/16 :goto_b

    :cond_1a
    :goto_f
    return-void
.end method

.method private updateHeaderContext()V
    .locals 5

    .line 1453
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->headerSubView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1454
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 1456
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 1457
    iget-object v3, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v4, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v3, v4, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1459
    :cond_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->headerSubView:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "v"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getAppVersionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " apps \u00b7 "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " Gmail"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1460
    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    if-nez v0, :cond_3

    .line 1461
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    const-string v1, "\u21bb Scan"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 1463
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    const-string v1, "+ Login"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 1467
    :cond_4
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->headerActionBtn:Landroid/widget/TextView;

    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    .line 1465
    const-string v0, "Clean Builds"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 1467
    :cond_5
    const-string v0, "Self Test"

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1469
    :goto_1
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateNavBadges()V

    :cond_6
    :goto_2
    return-void
.end method

.method private updateNavBadges()V
    .locals 6

    .line 1473
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->navBadges:[Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-wide/16 v2, 0x258

    .line 1474
    invoke-static {p0, v2, v3}, Lcom/mahaan/tokensupport/TokenVault;->getExpiringAccounts(Landroid/content/Context;J)Ljava/util/List;

    move-result-object v0

    .line 1475
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 1477
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v4, 0x0

    .line 1478
    invoke-virtual {v3, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v3

    if-eqz v3, :cond_1

    move v0, v1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 1483
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v0

    goto :goto_1

    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v0

    :goto_1
    invoke-direct {p0, v1, v2, v0}, Lcom/mahaan/tokensupport/MainActivity;->setNavBadge(III)V

    .line 1485
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-nez v0, :cond_7

    .line 1487
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentApps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 1488
    iget-object v3, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v4, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v3, v4, :cond_5

    .line 1489
    invoke-static {v2}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1490
    :cond_5
    iget-boolean v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-nez v2, :cond_4

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1492
    :cond_6
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->findAvailableCloneUpdates()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    :cond_7
    const/4 v1, 0x2

    .line 1494
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    invoke-direct {p0, v1, v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->setNavBadge(III)V

    return-void
.end method

.method private updateStatusCard()V
    .locals 1

    .line 1625
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedActiveToken:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 1626
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/mahaan/tokensupport/MainActivity;->cachedAccountCount:I

    .line 1627
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->updateCountdownOnly()V

    return-void
.end method

.method private verifyTokenAndLaunch(Ljava/lang/String;Landroid/content/Intent;)V
    .locals 9

    .line 3589
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object v0

    .line 3590
    iget-object v1, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-string v2, "Cancel"

    const-string v3, "Open Anyway"

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    const-wide/16 v5, 0x0

    invoke-virtual {v1, v5, v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 3614
    :cond_0
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3615
    iget-object v5, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v5, v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 3616
    invoke-virtual {v5, v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 3617
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    const-string v6, "OAuth Client ID Mismatch"

    .line 3618
    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Saved token was minted for:\n"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v7, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3620
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " expects:\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n\nSign in with the matching Client ID for clean login?"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3619
    invoke-virtual {v5, v6}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v6, Lcom/mahaan/tokensupport/MainActivity$110;

    invoke-direct {v6, p0, v1, p1, v0}, Lcom/mahaan/tokensupport/MainActivity$110;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V

    .line 3622
    const-string v1, "Login Matching Client ID"

    invoke-virtual {v5, v1, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$109;

    invoke-direct {v5, p0, p1, p2, v0}, Lcom/mahaan/tokensupport/MainActivity$109;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V

    .line 3630
    invoke-virtual {v1, v3, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3636
    invoke-virtual {p0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3637
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3640
    :cond_1
    invoke-direct {p0, p1, p2, v0}, Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackageNow(Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V

    return-void

    .line 3591
    :cond_2
    :goto_0
    iget-object v1, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v1, :cond_3

    iget-object v5, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v5, v4

    :goto_1
    if-nez v1, :cond_4

    .line 3592
    const-string v1, "missing"

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "expired ("

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3593
    :goto_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 3594
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u2014 Token "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v8, :cond_5

    const-string v8, "Missing"

    goto :goto_3

    :cond_5
    const-string v8, "Expired"

    :goto_3
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Your Gmail token is "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".\n\nSign in with Gmail now and "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3596
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->resolveAppDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " will open automatically."

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3595
    invoke-virtual {v6, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v6, Lcom/mahaan/tokensupport/MainActivity$108;

    invoke-direct {v6, p0, p1, v5}, Lcom/mahaan/tokensupport/MainActivity$108;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 3597
    const-string v5, "Login & Auto-Open"

    invoke-virtual {v1, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v5, Lcom/mahaan/tokensupport/MainActivity$107;

    invoke-direct {v5, p0, p1, p2, v0}, Lcom/mahaan/tokensupport/MainActivity$107;-><init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V

    .line 3604
    invoke-virtual {v1, v3, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3610
    invoke-virtual {p0, v2, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3611
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private writeTokenExportToUri(Landroid/net/Uri;)V
    .locals 1

    .line 3696
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->writeTokenExportToUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V

    return-void
.end method

.method private writeVaultJsonToUri(Landroid/net/Uri;)V
    .locals 1

    .line 4091
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->vaultUi:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->writeVaultJsonToUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 460
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x3ef

    if-eq p1, v0, :cond_a

    const/16 v0, 0x3f0

    if-ne p1, v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, -0x1

    if-ne p2, v0, :cond_9

    if-eqz p3, :cond_9

    .line 465
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 468
    :cond_1
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/16 p3, 0x3ea

    if-ne p1, p3, :cond_2

    .line 470
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->writeTokenExportToUri(Landroid/net/Uri;)V

    return-void

    :cond_2
    const/16 p3, 0x3eb

    if-ne p1, p3, :cond_3

    .line 472
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->getPatchController()Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p0

    invoke-virtual {p0, p2}, Lcom/mahaan/tokensupport/PatchDialogController;->openFromDocumentUri(Landroid/net/Uri;)V

    return-void

    :cond_3
    const/16 p3, 0x3ec

    if-ne p1, p3, :cond_4

    .line 474
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->saveBuiltApkToUri(Landroid/net/Uri;)V

    return-void

    :cond_4
    const/16 p3, 0x3ed

    if-ne p1, p3, :cond_5

    .line 476
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->writeVaultJsonToUri(Landroid/net/Uri;)V

    return-void

    :cond_5
    const/16 p3, 0x3ee

    if-ne p1, p3, :cond_6

    .line 478
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->readVaultJsonFromUri(Landroid/net/Uri;)V

    return-void

    :cond_6
    const/16 p3, 0x3f1

    if-ne p1, p3, :cond_7

    .line 480
    new-instance p1, Lcom/mahaan/tokensupport/MainActivity$3;

    invoke-direct {p1, p0}, Lcom/mahaan/tokensupport/MainActivity$3;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-static {p0, p2, p1}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->show(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V

    return-void

    :cond_7
    const/16 p3, 0x3f2

    if-ne p1, p3, :cond_8

    .line 487
    new-instance p1, Lcom/mahaan/tokensupport/MainActivity$4;

    invoke-direct {p1, p0}, Lcom/mahaan/tokensupport/MainActivity$4;-><init>(Lcom/mahaan/tokensupport/MainActivity;)V

    invoke-static {p0, p2, p1}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->inspectExternalApkUri(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;)V

    return-void

    :cond_8
    const/16 p3, 0x3f3

    if-ne p1, p3, :cond_9

    .line 494
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->installPickedExternalUri(Landroid/net/Uri;)V

    :cond_9
    :goto_0
    return-void

    .line 462
    :cond_a
    :goto_1
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->handlePendingUninstallReturn()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 339
    const-string v0, ""

    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->applyActivityTheme(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 342
    :catchall_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    :try_start_nslogin
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->show(Landroid/app/Activity;)V
    :try_end_nslogin
    .catchall {:try_start_nslogin .. :try_end_nslogin} :catchall_nslogin

    :catchall_nslogin
    .line 343
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->installCrashRecorder()V

    .line 345
    :try_start_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 346
    const-string v1, "support"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    .line 347
    const-string v3, "apps_sort_mode"

    invoke-static {v1, v3, v2}, Lcom/mahaan/tokensupport/TokenVault;->safeGetInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/mahaan/tokensupport/MainActivity;->appSortMode:I

    .line 348
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    const-string v3, "compact_mode"

    invoke-static {v1, v3, v2}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/mahaan/tokensupport/MainActivity;->compactAppCards:Z

    .line 349
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->supportPrefs:Landroid/content/SharedPreferences;

    const-string v3, "last_auto_open_seq"

    .line 350
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getLastCaptureSeq(Landroid/content/Context;)J

    move-result-wide v4

    .line 349
    invoke-static {v1, v3, v4, v5}, Lcom/mahaan/tokensupport/TokenVault;->safeGetLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/mahaan/tokensupport/MainActivity;->lastHandledAutoOpenSeq:J

    if-eqz p1, :cond_0

    .line 354
    const-string v1, "tab"

    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 355
    const-string v3, "app_filter"

    invoke-virtual {p1, v3, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    .line 356
    const-string v3, "gmail_filter"

    invoke-virtual {p1, v3, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    .line 357
    const-string v2, "workspace_filter"

    invoke-virtual {p1, v2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    .line 358
    const-string v2, "app_query"

    invoke-virtual {p1, v2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    .line 359
    const-string v2, "gmail_query"

    invoke-virtual {p1, v2, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    move v2, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    .line 361
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->buildUi()V

    .line 362
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->configureSystemBars()V

    .line 363
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->showPreviousCrashIfAny()V

    .line 364
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->loadCachedTargetsAndScan()V

    .line 365
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiOnly()V

    .line 366
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/MainActivity;->switchTab(I)V

    .line 367
    invoke-static {p0}, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;->reschedule(Landroid/content/Context;)V

    .line 369
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->isServerListening()Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    .line 370
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->startCaptureService(Z)V

    .line 372
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->handleIncomingIntent(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 374
    :goto_1
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->recordCrashToDisk(Ljava/lang/Throwable;)V

    .line 375
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->showCrashFallback(Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 392
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 393
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setIntent(Landroid/content/Intent;)V

    .line 395
    :try_start_0
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->handleIncomingIntent(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 397
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Intent error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 397
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 446
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityPaused(Landroid/app/Activity;)V

    const/4 v0, 0x0

    .line 447
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->tickerActive:Z

    .line 448
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->ttlTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 449
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 413
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->onResume(Landroid/app/Activity;)V

    .line 414
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityResumed(Landroid/app/Activity;)V

    .line 415
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->logView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x1

    .line 417
    :try_start_0
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/MainActivity;->tickerActive:Z

    .line 418
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->ttlTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 419
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->ttlTicker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 420
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->handlePendingUninstallReturn()V

    .line 421
    invoke-static {}, Lcom/mahaan/tokensupport/TokenVault;->consumeAppsNeedRefresh()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 422
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTargets()V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    .line 424
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshTokenUiAndAutoOpen()V

    .line 425
    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 426
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V

    return-void

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 428
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshToolsTab()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    return-void

    .line 431
    :goto_2
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->recordCrashToDisk(Ljava/lang/Throwable;)V

    .line 432
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Resume error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 381
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 382
    const-string v0, "tab"

    iget v1, p0, Lcom/mahaan/tokensupport/MainActivity;->currentTab:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 383
    const-string v0, "app_filter"

    iget v1, p0, Lcom/mahaan/tokensupport/MainActivity;->activeAppFilter:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 384
    const-string v0, "gmail_filter"

    iget v1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailFilterMode:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 385
    const-string v0, "workspace_filter"

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->activeWorkspaceFilter:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    const-string v0, "app_query"

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity;->appSearchQuery:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    const-string v0, "gmail_query"

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailSearchQuery:Ljava/lang/String;

    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 3

    .line 403
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 405
    :try_start_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->registerEventReceiver()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 407
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Receiver error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {v0, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v0

    .line 407
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 454
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->unregisterEventReceiver()V

    .line 455
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 438
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 439
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity;->gmailClipboardContainer:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_0

    .line 440
    invoke-direct {p0}, Lcom/mahaan/tokensupport/MainActivity;->refreshClipboardBanner()V

    :cond_0
    return-void
.end method
