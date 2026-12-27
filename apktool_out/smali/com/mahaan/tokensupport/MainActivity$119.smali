.class Lcom/mahaan/tokensupport/MainActivity$119;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->saveBuiltApkToUri(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$dstUri:Landroid/net/Uri;

.field final synthetic val$src:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4032
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$119;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$119;->val$src:Ljava/io/File;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$119;->val$dstUri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 4036
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$119;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$119;->val$src:Ljava/io/File;

    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity$119;->val$dstUri:Landroid/net/Uri;

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/PatchDialogController;->copyFileToUri(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Landroid/net/Uri;)V

    .line 4037
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$119;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$119$1;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/MainActivity$119$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$119;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4044
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$119;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/MainActivity$119$2;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity$119$2;-><init>(Lcom/mahaan/tokensupport/MainActivity$119;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
