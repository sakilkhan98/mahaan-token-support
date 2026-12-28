.class Lcom/mahaan/hook/x/a$42$1$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$42$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/hook/x/a$42$1;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$42$1;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2199
    iput-object p1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const/4 v0, 0x0

    .line 2202
    :try_start_1
    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$d:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V

    .line 2203
    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$successToast:Ljava/lang/String;

    if-eqz v1, :cond_2f

    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$successToast:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2f

    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$successToast:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    .line 2204
    :cond_2f
    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V
    :try_end_38
    .catchall {:try_start_1 .. :try_end_38} :catchall_39

    return-void

    .line 2206
    :catchall_39
    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$3;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void
.end method
