.class Lcom/mahaan/tokensupport/MainActivity$84$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$84;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$84;

.field final synthetic val$res:Lcom/mahaan/tokensupport/AppScanner$ScanResult;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$84;Lcom/mahaan/tokensupport/AppScanner$ScanResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2848
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->val$res:Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 2851
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 2852
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$6002(Lcom/mahaan/tokensupport/MainActivity;Z)Z

    .line 2853
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->val$res:Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->access$2402(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)Ljava/util/List;

    .line 2854
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->val$res:Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    .line 2855
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$8200(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2856
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$8300(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2857
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2858
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Scanned "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->val$res:Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    iget v3, v3, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->totalPackages:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " pkg(s) -> found "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->val$res:Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    iget-object v3, v3, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " app(s)."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 2859
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$6100(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2860
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$6102(Lcom/mahaan/tokensupport/MainActivity;Z)Z

    .line 2861
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$84$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$84;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$6200(Lcom/mahaan/tokensupport/MainActivity;)V

    :cond_2
    :goto_0
    return-void
.end method
