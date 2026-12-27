.class final Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/TokenServerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HttpRequest"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field fullTarget:Ljava/lang/String;

.field method:Ljava/lang/String;

.field pathOnly:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 448
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 449
    const-string v0, "GET"

    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->method:Ljava/lang/String;

    .line 450
    const-string v0, "/"

    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->fullTarget:Ljava/lang/String;

    .line 451
    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->pathOnly:Ljava/lang/String;

    .line 452
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->body:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/TokenServerService$1;)V
    .locals 0

    .line 448
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;-><init>()V

    return-void
.end method
