.class Lcom/mahaan/tokensupport/ui/main/AppActionController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->openAppBottomSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAppInfo()V
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->openAppInfoSettings(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onCyclePoolMode()V
    .locals 4

    .line 102
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackagePoolMode(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 103
    rem-int/lit8 v0, v0, 0x3

    .line 104
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/mahaan/tokensupport/TokenVault;->setPackagePoolMode(Landroid/content/Context;Ljava/lang/String;I)V

    .line 105
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Gmail Routing: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->poolModeLabel(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 106
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    return-void
.end method

.method public onDiagnostics()V
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showAppDetailsDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onExportBaseApk()V
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->exportAndShareInstalledApk(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onOpen()V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->launchTargetPackage(Ljava/lang/String;)V

    return-void
.end method

.method public onPatchCustomize()V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-interface {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->openPatcherForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onPinAccount()V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showAppBindingSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onPinClientId()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showPackageClientIdPicker(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onPinShortcut()V
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->pinCloneShortcut(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onQuickClone()V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-interface {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->openQuickClonePlusOne(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onSetWorkspace()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showWorkspacePickerDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onSwitchAndOpen()V
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showSwitchAndOpenSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public onToggleAskOnLaunch()V
    .locals 4

    .line 95
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->isAskOnLaunch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 96
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v3, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v3, v1}, Lcom/mahaan/tokensupport/TokenVault;->setAskOnLaunch(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 97
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    if-nez v0, :cond_0

    const-string v0, "Will ask which Gmail on launch"

    goto :goto_0

    :cond_0
    const-string v0, "Ask-on-launch disabled"

    :goto_0
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public onToggleFavorite()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->toggleFavoritePackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 114
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$act:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const-string v0, "Pinned to top"

    goto :goto_0

    :cond_0
    const-string v0, "Removed from favorites"

    :goto_0
    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 115
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    return-void
.end method

.method public onUninstall()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->launchUninstall(Ljava/lang/String;)V

    return-void
.end method
