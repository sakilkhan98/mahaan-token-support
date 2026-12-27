.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->checkPendingUninstallRetry(ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$attemptsLeft:I

.field final synthetic val$warnIfStillInstalled:Z


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZI)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 419
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-boolean p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->val$warnIfStillInstalled:Z

    iput p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->val$attemptsLeft:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 422
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 423
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->val$warnIfStillInstalled:Z

    iget p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$2;->val$attemptsLeft:I

    add-int/lit8 p0, p0, -0x1

    invoke-static {v0, v1, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZI)V

    :cond_0
    return-void
.end method
