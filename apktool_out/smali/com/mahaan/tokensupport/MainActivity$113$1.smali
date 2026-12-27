.class Lcom/mahaan/tokensupport/MainActivity$113$1;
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

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$113;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3823
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$113$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$113;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$113$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 3826
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$113$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$113;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$113;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$113$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$113;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$113;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3827
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$113$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$113;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$113;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$113$1;->val$file:Ljava/io/File;

    const-string v1, ""

    invoke-static {v0, p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$7600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
