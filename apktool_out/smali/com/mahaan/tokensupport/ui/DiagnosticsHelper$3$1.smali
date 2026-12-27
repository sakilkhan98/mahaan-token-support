.class Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;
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

.field final synthetic val$report:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 195
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->val$report:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 198
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$dlg:Landroid/app/AlertDialog;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->val$report:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 200
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$studioBtn:Landroid/widget/Button;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$openListener:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 201
    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
