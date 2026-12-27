.class Lcom/mahaan/tokensupport/AppPickerDialog$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/AppPickerDialog$1;

.field final synthetic val$apps:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/AppPickerDialog$1;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->this$0:Lcom/mahaan/tokensupport/AppPickerDialog$1;

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->val$apps:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->this$0:Lcom/mahaan/tokensupport/AppPickerDialog$1;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$loading:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->this$0:Lcom/mahaan/tokensupport/AppPickerDialog$1;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$loading:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    :catchall_0
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->this$0:Lcom/mahaan/tokensupport/AppPickerDialog$1;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ctx:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_2

    .line 75
    check-cast v0, Landroid/app/Activity;

    .line 76
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    return-void

    .line 78
    :cond_2
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->val$apps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    .line 82
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->this$0:Lcom/mahaan/tokensupport/AppPickerDialog$1;

    if-eqz v0, :cond_3

    .line 79
    iget-object p0, v1, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ctx:Landroid/content/Context;

    const-string v0, "No user apps found."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 82
    :cond_3
    iget-object v0, v1, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ctx:Landroid/content/Context;

    iget-object v2, v1, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$title:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;->val$apps:Ljava/util/List;

    iget-object v3, v1, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$onOpenBuiltApks:Ljava/lang/Runnable;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$callback:Lcom/mahaan/tokensupport/AppPickerDialog$Callback;

    invoke-static {v0, v2, p0, v3, v1}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$000(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V

    return-void
.end method
