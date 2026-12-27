.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->applyWindowInsets()V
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

    .line 2799
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 7

    .line 2804
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 2806
    invoke-static {}, Lcom/mahaan/tokensupport/MainActivity$0;->m()I

    move-result v0

    invoke-static {}, Lcom/mahaan/tokensupport/MainActivity$0;->m$1()I

    move-result v1

    or-int/2addr v0, v1

    .line 2805
    invoke-static {p2, v0}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object v0

    .line 2807
    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m(Landroid/graphics/Insets;)I

    move-result v1

    .line 2808
    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m$1(Landroid/graphics/Insets;)I

    move-result v0

    goto :goto_0

    .line 2810
    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 2811
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    .line 2813
    :goto_0
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$7600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v4, 0xc

    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result v3

    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v6, 0xa

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result v5

    add-int/2addr v5, v1

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v6, 0xe

    invoke-static {v1, v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result v1

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$53;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result p0

    invoke-virtual {v2, v3, v5, v1, p0}, Landroid/view/View;->setPadding(IIII)V

    const/4 p0, 0x0

    .line 2814
    invoke-virtual {p1, p0, p0, p0, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p2
.end method
