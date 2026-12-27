.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->syncLiveBannerFromService()V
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

    .line 1867
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1870
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1871
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "Stopping..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1872
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string v0, "Cancelling active build queue..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1873
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$33;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelAll(Landroid/content/Context;)V

    return-void
.end method
