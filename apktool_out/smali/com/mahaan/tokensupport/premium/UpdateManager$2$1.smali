.class Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

.field final synthetic val$fd:J

.field final synthetic val$fp:I

.field final synthetic val$ft:J


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/UpdateManager$2;IJJ)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 311
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iput p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->val$fp:I

    iput-wide p3, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->val$fd:J

    iput-wide p5, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->val$ft:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 315
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v1, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    iget v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->val$fp:I

    iget-wide v3, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->val$fd:J

    iget-wide v5, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;->val$ft:J

    invoke-interface/range {v1 .. v6}, Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;->onProgress(IJJ)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 317
    goto :goto_f

    .line 316
    :catchall_e
    move-exception v0

    .line 318
    :goto_f
    return-void
.end method
