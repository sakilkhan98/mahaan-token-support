.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildPreviewAndXrayCard(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 1067
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1070
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 1071
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1072
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$11;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p0

    if-eqz p1, :cond_2

    const-string p1, "APK X-Ray & Breakdown \u25b4"

    goto :goto_2

    :cond_2
    const-string p1, "APK X-Ray & Breakdown \u25be"

    :goto_2
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
