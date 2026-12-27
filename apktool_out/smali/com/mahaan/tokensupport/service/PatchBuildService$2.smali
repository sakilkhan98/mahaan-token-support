.class Lcom/mahaan/tokensupport/service/PatchBuildService$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/service/PatchBuildService;->executeJob(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

.field final synthetic val$countedHooks:[I

.field final synthetic val$label:Ljava/lang/String;

.field final synthetic val$lastNotifPct:[I

.field final synthetic val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/service/PatchBuildService;[ILcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;[ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 512
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$countedHooks:[I

    iput-object p3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    iput-object p4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$lastNotifPct:[I

    iput-object p5, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$label:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isCancelled()Z
    .locals 0

    .line 536
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$100(Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;)Z

    move-result p0

    return p0
.end method

.method public log(Ljava/lang/String;)V
    .locals 4

    if-eqz p1, :cond_1

    .line 516
    const-string v0, "token hooks"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 517
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$countedHooks:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    invoke-static {p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1100(Ljava/lang/String;)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    aput v2, v0, v1

    .line 519
    :cond_0
    invoke-static {p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1200(Ljava/lang/String;)V

    .line 520
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-static {v0, p0, p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1300(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public progress(I)V
    .locals 4

    .line 526
    invoke-static {p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1402(I)I

    .line 527
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$spec:Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    iget-object v1, v1, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1500(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;I)V

    .line 528
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$lastNotifPct:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    sub-int v2, p1, v2

    const/16 v3, 0x8

    if-ge v2, v3, :cond_1

    const/16 v2, 0x64

    if-lt p1, v2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 529
    :cond_1
    :goto_0
    aput p1, v0, v1

    .line 530
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->this$0:Lcom/mahaan/tokensupport/service/PatchBuildService;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Patching "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$2;->val$label:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%)"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1, v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$1600(Lcom/mahaan/tokensupport/service/PatchBuildService;Ljava/lang/String;IZ)V

    return-void
.end method
