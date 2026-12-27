.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$allIds:Ljava/util/List;

.field final synthetic val$customIds:Ljava/util/List;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

.field final synthetic val$removeIndex:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;ILcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;Ljava/util/List;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$removeIndex:I

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$customIds:Ljava/util/List;

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$allIds:Ljava/util/List;

    iput-object p6, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 227
    iget p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$removeIndex:I

    if-ne p2, p1, :cond_0

    .line 228
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$customIds:Ljava/util/List;

    invoke-static {p1, p2, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$200(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;)V

    return-void

    .line 231
    :cond_0
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$allIds:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 232
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$act:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 233
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onToolsMetaChanged()V

    .line 234
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;->val$act:Landroid/app/Activity;

    const-string p1, "Active Client ID updated"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
