.class Lcom/mahaan/tokensupport/MainActivity$84;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshTargets()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$scanAll:Z


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2830
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-boolean p2, p0, Lcom/mahaan/tokensupport/MainActivity$84;->val$scanAll:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2835
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/MainActivity$84;->val$scanAll:Z

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/AppScanner;->scanInstalledApps(Landroid/content/Context;Z)Lcom/mahaan/tokensupport/AppScanner$ScanResult;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2848
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$84$2;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$84$2;-><init>(Lcom/mahaan/tokensupport/MainActivity$84;Lcom/mahaan/tokensupport/AppScanner$ScanResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception v0

    .line 2837
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$84;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$84$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$84$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$84;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
