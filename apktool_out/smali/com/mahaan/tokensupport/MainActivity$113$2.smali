.class Lcom/mahaan/tokensupport/MainActivity$113$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$113;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$113;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$113;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3831
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$113$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$113;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$113$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 3834
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$113$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$113;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$113;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Install prepare error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$113$2;->val$t:Ljava/lang/Throwable;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
