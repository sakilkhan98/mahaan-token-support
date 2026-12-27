.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showAddClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/widget/EditText;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 277
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 280
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 281
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "."

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 285
    :cond_0
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$act:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->addCustomClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 286
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$act:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 287
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onToolsMetaChanged()V

    .line 288
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$act:Landroid/app/Activity;

    const-string p1, "Client ID saved & active"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 282
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;->val$act:Landroid/app/Activity;

    const-string p1, "Enter a valid Google OAuth Client ID."

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
