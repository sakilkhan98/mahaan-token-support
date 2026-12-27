.class Lcom/mahaan/tokensupport/TokenServerService$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/TokenServerService;->handleRotateAccountAction()V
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

    .line 210
    iput-object p1, p0, Lcom/mahaan/tokensupport/TokenServerService$2;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 213
    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenServerService$2;->this$0:Lcom/mahaan/tokensupport/TokenServerService;

    const-string v0, "No other valid Gmail saved \u2014 tap Login"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
