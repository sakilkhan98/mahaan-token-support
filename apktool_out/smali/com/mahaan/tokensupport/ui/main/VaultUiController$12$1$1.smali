.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

.field final synthetic val$found:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 343
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->this$2:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->val$found:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 346
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->val$found:[Ljava/lang/String;

    aget-object p1, p1, p2

    .line 347
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->this$2:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->addCustomClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 348
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->this$2:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 349
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->this$2:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onToolsMetaChanged()V

    .line 350
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;->this$2:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    const-string p1, "Active Client ID updated"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
