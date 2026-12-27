.class Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager$3;->onResult(Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$3;

.field final synthetic val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/UpdateManager$3;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 414
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$3;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 417
    const/4 p1, 0x0

    # setter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$402(Z)Z

    .line 418
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$3;

    iget-object p1, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0, v0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->startUpdate(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 419
    return-void
.end method
