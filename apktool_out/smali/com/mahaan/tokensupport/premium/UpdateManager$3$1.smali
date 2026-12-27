.class Lcom/mahaan/tokensupport/premium/UpdateManager$3$1;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/UpdateManager$3;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 413
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3$1;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    .line 416
    const/4 p1, 0x0

    # setter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$402(Z)Z

    .line 417
    return-void
.end method
