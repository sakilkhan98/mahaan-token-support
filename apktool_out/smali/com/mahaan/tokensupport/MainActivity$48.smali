.class Lcom/mahaan/tokensupport/MainActivity$48;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->handleIncomingIntent(Landroid/content/Intent;)V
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

    .line 1550
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1553
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$5900(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$6000(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1554
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$6102(Lcom/mahaan/tokensupport/MainActivity;Z)Z

    .line 1555
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v0, "Loading apps..."

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void

    .line 1557
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$48;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$6200(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method
