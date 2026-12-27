.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildOptionsCard(Landroid/content/SharedPreferences;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$advBox:Landroid/widget/LinearLayout;

.field final synthetic val$advToggle:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1608
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;->val$advBox:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;->val$advToggle:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1611
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;->val$advBox:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    .line 1612
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;->val$advBox:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1613
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$30;->val$advToggle:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const-string p1, "Advanced Tweaks, Seed & Batch \u25b4"

    goto :goto_2

    :cond_2
    const-string p1, "Advanced Tweaks, Seed & Batch \u25be"

    :goto_2
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
