.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;

.field final synthetic val$pw:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 399
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;->val$pw:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 402
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;->val$pw:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 403
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    .line 407
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;

    const/4 v1, 0x4

    if-ge p2, v1, :cond_0

    .line 404
    iget-object p0, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    const-string p1, "Enter at least 4 characters."

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 407
    :cond_0
    iget-object p2, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$402(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Ljava/lang/String;)Ljava/lang/String;

    .line 408
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    const-string p1, "mahaan_vault.mahaan"

    invoke-interface {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->startDocumentExportVault(Ljava/lang/String;)V

    return-void
.end method
