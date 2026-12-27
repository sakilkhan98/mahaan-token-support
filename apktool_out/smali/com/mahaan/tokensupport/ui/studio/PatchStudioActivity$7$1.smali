.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;)V
    .locals 0

    .line 664
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 667
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 668
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    :cond_1
    :goto_0
    return-void
.end method
