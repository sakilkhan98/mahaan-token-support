.class Lcom/mahaan/tokensupport/MainActivity$127$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$127;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$127;

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$127;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4415
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$127;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 4418
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$127;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$127;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$127;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$127;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4419
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$127;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$127;->val$dlg:Landroid/app/AlertDialog;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$127$1;->val$report:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
