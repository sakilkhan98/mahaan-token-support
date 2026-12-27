.class Lcom/mahaan/tokensupport/MainActivity$114;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->renderBatchRefreshBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 3876
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$114;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 3879
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$114;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$6400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->skipCurrent()Ljava/lang/String;

    move-result-object p1

    .line 3880
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$114;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$9700(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3882
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$114;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 3881
    invoke-static {p0, p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 3882
    :cond_0
    const-string p1, "Batch refresh finished!"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
