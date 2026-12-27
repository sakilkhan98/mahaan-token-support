.class Lcom/mahaan/tokensupport/MainActivity$54;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshClipboardBanner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$rawClip:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1801
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$54;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$54;->val$rawClip:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1804
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$54;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$54;->val$rawClip:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$6500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 1805
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$54;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$54;->val$rawClip:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$6602(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1806
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$54;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$6700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    return-void
.end method
