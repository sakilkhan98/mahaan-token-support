.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->handleBuildEvent(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 2032
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2035
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2036
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/ScrollView;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$36;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result p0

    sub-int/2addr v1, p0

    const/4 p0, 0x0

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, p0, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    :cond_0
    return-void
.end method
