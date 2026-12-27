.class Lcom/mahaan/tokensupport/MainActivity$124;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->getAppActionHost()Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 4302
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public activity()Landroid/app/Activity;
    .locals 0

    .line 4303
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    return-object p0
.end method

.method public copyText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 4325
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$5500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public currentApps()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation

    .line 4305
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public launchTargetPackage(Ljava/lang/String;)V
    .locals 0

    .line 4306
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$6300(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public launchUninstall(Ljava/lang/String;)V
    .locals 2

    .line 4321
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v0, 0x0

    const/16 v1, 0x3f0

    invoke-static {p0, p1, v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method

.method public openPatcherForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 4308
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7500(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public openQuickClonePlusOne(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 3

    .line 4312
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7300(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object v0

    .line 4317
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz v0, :cond_0

    .line 4314
    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    iget-object v2, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-boolean p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    invoke-virtual {p0, v1, v0, v2, p1}, Lcom/mahaan/tokensupport/PatchDialogController;->openQuickClonePlusOne(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 4317
    :cond_0
    const-string p1, "APK path not accessible."

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 4326
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$10000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public refreshGmailUi()V
    .locals 0

    .line 4323
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$3900(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method

.method public refreshTargetsUi()V
    .locals 1

    .line 4322
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    return-void
.end method

.method public refreshTokenUi()V
    .locals 0

    .line 4324
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method

.method public resolveApkPath(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;
    .locals 0

    .line 4327
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7300(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public shortcutOpenAction()Ljava/lang/String;
    .locals 0

    .line 4329
    const-string p0, "com.mahaan.tokensupport.ACTION_SHORTCUT_OPEN_PKG"

    return-object p0
.end method

.method public shortcutPkgExtra()Ljava/lang/String;
    .locals 0

    .line 4330
    const-string p0, "shortcut_pkg"

    return-object p0
.end method

.method public shortenText(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 4328
    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$10200(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public startLogin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 4307
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public uiHandler()Landroid/os/Handler;
    .locals 0

    .line 4304
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$124;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method
