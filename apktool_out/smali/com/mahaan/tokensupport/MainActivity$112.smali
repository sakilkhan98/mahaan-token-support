.class Lcom/mahaan/tokensupport/MainActivity$112;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/PatchDialogController$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->getPatchController()Lcom/mahaan/tokensupport/PatchDialogController;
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

    .line 3701
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public launchInstallBuiltApk(Ljava/io/File;)V
    .locals 0

    .line 3730
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$9600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    return-void
.end method

.method public launchLoginWithClientId(Ljava/lang/String;)V
    .locals 1

    .line 3775
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 3776
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 p1, 0x0

    invoke-static {p0, p1, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public launchPickApkDocument()V
    .locals 0

    .line 3715
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$4000(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method

.method public launchPickFolderTree()V
    .locals 1

    .line 3720
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 v0, 0x3f1

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->launchTreePicker(Landroid/app/Activity;I)V

    return-void
.end method

.method public launchSaveBuiltApk(Ljava/io/File;)V
    .locals 0

    .line 3725
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7800(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    return-void
.end method

.method public launchShareBuiltApk(Ljava/io/File;)V
    .locals 0

    .line 3740
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7700(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    return-void
.end method

.method public launchUninstallAndInstall(Ljava/lang/String;Ljava/io/File;)V
    .locals 1

    .line 3735
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 v0, 0x3ef

    invoke-static {p0, p1, p2, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method

.method public onPatchInstalledOrSaved()V
    .locals 2

    .line 3709
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$800(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3710
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    :cond_0
    return-void
.end method

.method public onPatchLog(Ljava/lang/String;)V
    .locals 2

    .line 3704
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[Patcher] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public openBuiltApksDialog()V
    .locals 2

    .line 3745
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$112$1;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/MainActivity$112$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$112;)V

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/BuiltApksDialog;->show(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V

    return-void
.end method
