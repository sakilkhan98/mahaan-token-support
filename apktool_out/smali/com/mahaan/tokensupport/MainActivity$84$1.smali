.class Lcom/mahaan/tokensupport/MainActivity$84$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$84;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$84;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$84;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2837
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2840
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2841
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$6002(Lcom/mahaan/tokensupport/MainActivity;Z)Z

    .line 2842
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 2843
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "App scan error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$84$1;->val$t:Ljava/lang/Throwable;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
