.class Lcom/mahaan/tokensupport/TokenServerService$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/TokenServerService$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/TokenServerService$3;

.field final synthetic val$client:Ljava/net/Socket;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/TokenServerService$3;Ljava/net/Socket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 270
    iput-object p1, p0, Lcom/mahaan/tokensupport/TokenServerService$3$1;->this$1:Lcom/mahaan/tokensupport/TokenServerService$3;

    iput-object p2, p0, Lcom/mahaan/tokensupport/TokenServerService$3$1;->val$client:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$3$1;->this$1:Lcom/mahaan/tokensupport/TokenServerService$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/TokenServerService$3;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenServerService$3$1;->val$client:Ljava/net/Socket;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/TokenServerService;->access$300(Lcom/mahaan/tokensupport/TokenServerService;Ljava/net/Socket;)V

    return-void
.end method
