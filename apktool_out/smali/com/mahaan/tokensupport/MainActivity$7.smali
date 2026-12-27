.class Lcom/mahaan/tokensupport/MainActivity$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$basePadBottom:I

.field final synthetic val$basePadH:I

.field final synthetic val$basePadTop:I

.field final synthetic val$bottomNavWrap:Landroid/widget/LinearLayout;

.field final synthetic val$header:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;IIILandroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 633
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$7;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$header:Landroid/widget/LinearLayout;

    iput p3, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$basePadH:I

    iput p4, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$basePadTop:I

    iput p5, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$basePadBottom:I

    iput-object p6, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$bottomNavWrap:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 639
    :try_start_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    if-lt p1, v0, :cond_0

    .line 641
    invoke-static {}, Lcom/mahaan/tokensupport/MainActivity$0;->m()I

    move-result p1

    invoke-static {}, Lcom/mahaan/tokensupport/MainActivity$0;->m$1()I

    move-result v0

    or-int/2addr p1, v0

    .line 640
    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/MainActivity$0;->m(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    move-result-object p1

    .line 642
    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m(Landroid/graphics/Insets;)I

    move-result v0

    .line 643
    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m$1(Landroid/graphics/Insets;)I

    move-result p1

    goto :goto_0

    .line 645
    :cond_0
    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1700(Landroid/view/WindowInsets;)I

    move-result v0

    .line 646
    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1800(Landroid/view/WindowInsets;)I

    move-result p1

    .line 648
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$header:Landroid/widget/LinearLayout;

    iget v2, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$basePadH:I

    iget v3, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$basePadTop:I

    add-int/2addr v3, v0

    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$basePadBottom:I

    invoke-virtual {v1, v2, v3, v2, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 649
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$7;->val$bottomNavWrap:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v0, v0, p1}, Landroid/view/View;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p2
.end method
