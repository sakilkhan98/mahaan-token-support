.class Lcom/mahaan/tokensupport/service/PatchBuildService$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/service/PatchBuildService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

.field final synthetic val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/service/PatchBuildService;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 392
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 396
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$100(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 400
    iget-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    if-eqz v1, :cond_1

    .line 397
    :try_start_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$200(Lcom/mahaan/tokensupport/service/PatchBuildService;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V

    .line 398
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    iget-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    iget-object v3, v2, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    iget-object v2, v2, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    if-eqz v2, :cond_0

    :try_start_2
    iget-object v2, v4, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_0
    iget-object v2, v4, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    :goto_0
    invoke-static {v1, v3, v2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$300(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 400
    :cond_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$400(Lcom/mahaan/tokensupport/service/PatchBuildService;Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 403
    :goto_1
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$500()Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    iget-object v2, v2, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 404
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$600(Lcom/mahaan/tokensupport/service/PatchBuildService;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v1

    if-gtz v1, :cond_2

    .line 405
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$700(Lcom/mahaan/tokensupport/service/PatchBuildService;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 406
    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$802(Z)Z

    .line 407
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$900(Lcom/mahaan/tokensupport/service/PatchBuildService;)V

    .line 408
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1000(Lcom/mahaan/tokensupport/service/PatchBuildService;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopSelf(I)V

    :cond_2
    return-void

    .line 403
    :goto_2
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$500()Ljava/util/Set;

    move-result-object v2

    iget-object v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    iget-object v3, v3, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 404
    iget-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {v2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$600(Lcom/mahaan/tokensupport/service/PatchBuildService;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v2

    if-gtz v2, :cond_3

    .line 405
    iget-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {v2}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$700(Lcom/mahaan/tokensupport/service/PatchBuildService;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 406
    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$802(Z)Z

    .line 407
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$900(Lcom/mahaan/tokensupport/service/PatchBuildService;)V

    .line 408
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$1;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1000(Lcom/mahaan/tokensupport/service/PatchBuildService;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/app/Service;->stopSelf(I)V

    .line 410
    :cond_3
    throw v1
.end method
