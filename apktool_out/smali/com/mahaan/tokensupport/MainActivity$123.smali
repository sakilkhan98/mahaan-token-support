.class Lcom/mahaan/tokensupport/MainActivity$123;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->getVaultHost()Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;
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

    .line 4263
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public activity()Landroid/app/Activity;
    .locals 0

    .line 4264
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    return-object p0
.end method

.method public copyText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 4267
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$5500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public log(Ljava/lang/String;)V
    .locals 0

    .line 4266
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onToolsMetaChanged()V
    .locals 0

    .line 4278
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$7900(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method

.method public onVaultChanged(Z)V
    .locals 0

    .line 4275
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz p1, :cond_0

    .line 4274
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    return-void

    .line 4275
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method

.method public queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 4269
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$10000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readClipboardText()Ljava/lang/String;
    .locals 0

    .line 4268
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$9900(Lcom/mahaan/tokensupport/MainActivity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public resolveApkPath(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;
    .locals 0

    .line 4270
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$7300(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public startDocumentExportToken()V
    .locals 3

    .line 4282
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4283
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 4284
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 4285
    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "web_google_token.txt"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 4287
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 v2, 0x3ea

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4289
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "File picker unavailable: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public startDocumentExportVault(Ljava/lang/String;)V
    .locals 0

    .line 4293
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$10100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public startDocumentImportVault()V
    .locals 0

    .line 4294
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$5200(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method

.method public uiHandler()Landroid/os/Handler;
    .locals 0

    .line 4265
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$123;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method
