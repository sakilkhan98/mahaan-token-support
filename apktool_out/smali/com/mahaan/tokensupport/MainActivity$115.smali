.class Lcom/mahaan/tokensupport/MainActivity$115;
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

    .line 3886
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$115;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 3889
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$115;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$6400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/ui/BatchRefreshManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->stop()V

    .line 3890
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$115;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$9700(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3891
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$115;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$3900(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method
