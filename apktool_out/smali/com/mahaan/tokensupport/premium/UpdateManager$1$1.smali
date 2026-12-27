.class Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$1;

.field final synthetic val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/UpdateManager$1;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V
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

    .line 241
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$1;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 245
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$1;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$1;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;

    if-eqz v0, :cond_f

    .line 246
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$1;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$1;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    invoke-interface {v0, v1}, Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;->onResult(Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 249
    :cond_f
    goto :goto_11

    .line 248
    :catchall_10
    move-exception v0

    .line 250
    :goto_11
    return-void
.end method
