.class Lcom/mahaan/tokensupport/MainActivity$112$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$112;->openBuiltApksDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$112;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$112;)V
    .locals 0

    .line 3745
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 2

    .line 3768
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    :cond_0
    return-void
.end method

.method public onInstallApk(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 3748
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$9600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    return-void
.end method

.method public onSaveApk(Ljava/io/File;)V
    .locals 0

    .line 3763
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/MainActivity$112;->launchSaveBuiltApk(Ljava/io/File;)V

    return-void
.end method

.method public onShareApk(Ljava/io/File;)V
    .locals 0

    .line 3758
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7700(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    return-void
.end method

.method public onUninstallAndInstall(Ljava/lang/String;Ljava/io/File;)V
    .locals 1

    .line 3753
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$112;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$112;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 v0, 0x3ef

    invoke-static {p0, p1, p2, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method
