.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showRemoveClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$customIds:Ljava/util/List;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/app/Activity;Ljava/util/List;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$customIds:Ljava/util/List;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 302
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$customIds:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/TokenVault;->removeCustomClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 303
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onToolsMetaChanged()V

    .line 304
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;->val$act:Landroid/app/Activity;

    const-string p1, "Removed custom Client ID"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
