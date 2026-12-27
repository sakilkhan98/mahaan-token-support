.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->readVaultJsonFromUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$encRaw:Ljava/lang/String;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

.field final synthetic val$pw:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/app/Activity;Ljava/lang/String;Landroid/widget/EditText;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 479
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$encRaw:Ljava/lang/String;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$pw:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 483
    const-string p1, "Restored "

    :try_start_0
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$encRaw:Ljava/lang/String;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$pw:Landroid/widget/EditText;

    .line 484
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 483
    invoke-static {p2, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->importEncryptedVault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 485
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;->reschedule(Landroid/content/Context;)V

    .line 486
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onVaultChanged(Z)V

    .line 487
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " account(s) & settings"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 489
    :catchall_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;->val$act:Landroid/app/Activity;

    const-string p1, "Wrong password or corrupt file"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
