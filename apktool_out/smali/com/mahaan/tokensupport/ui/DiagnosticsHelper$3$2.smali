.class Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 206
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 209
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$dlg:Landroid/app/AlertDialog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to inspect APK:\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;->val$t:Ljava/lang/Throwable;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
