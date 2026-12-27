.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->renderBatchChips(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$cnt:I

.field final synthetic val$parent:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ILandroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2417
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$parent:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 2420
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$7102(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    .line 2421
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$parent:Landroid/widget/LinearLayout;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$7200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/widget/LinearLayout;)V

    .line 2422
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$7300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Queue "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    const-string v3, " Clones"

    .line 0
    invoke-static {v0, v2, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 2422
    :cond_0
    const-string v0, "Build Patched APK"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2423
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$7400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2424
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$7400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    if-le v0, v1, :cond_1

    .line 2425
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Queued output estimate: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " clones (~"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    .line 2426
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v1

    iget-wide v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->fileSizeBytes:J

    iget v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->val$cnt:I

    int-to-long v3, v3

    mul-long/2addr v1, v3

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " total)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 2427
    :cond_1
    const-string v0, ""

    .line 2424
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2429
    :cond_2
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$47;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    return-void
.end method
