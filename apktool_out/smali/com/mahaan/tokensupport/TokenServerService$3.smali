.class Lcom/mahaan/tokensupport/TokenServerService$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/TokenServerService;->startServer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/TokenServerService;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/TokenServerService;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/mahaan/tokensupport/TokenServerService$3;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 265
    :goto_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$3;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenServerService;->access$000(Lcom/mahaan/tokensupport/TokenServerService;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 267
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$3;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenServerService;->access$100(Lcom/mahaan/tokensupport/TokenServerService;)Ljava/net/ServerSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 268
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService$3;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenServerService;->access$200(Lcom/mahaan/tokensupport/TokenServerService;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 269
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v2

    if-nez v2, :cond_0

    .line 270
    new-instance v2, Lcom/mahaan/tokensupport/TokenServerService$3$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/TokenServerService$3$1;-><init>(Lcom/mahaan/tokensupport/TokenServerService$3;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 277
    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService$3;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/TokenServerService;->access$300(Lcom/mahaan/tokensupport/TokenServerService;Ljava/net/Socket;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    return-void
.end method
