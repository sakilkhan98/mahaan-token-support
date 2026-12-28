.class Lcom/mahaan/hook/x/a$42$1$2;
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

    .line 2188
    iput-object p1, p0, Lcom/mahaan/hook/x/a$42$1$2;->this$1:Lcom/mahaan/hook/x/a$42$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 2191
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1$2;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$spinner:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2192
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1$2;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    const v1, -0xff37ad

    const v2, -0xff405b

    filled-new-array {v1, v2}, [I

    move-result-object v1

    iget-object v2, p0, Lcom/mahaan/hook/x/a$42$1$2;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v2, v2, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v2, v2, Lcom/mahaan/hook/x/a$42;->val$a:Landroid/app/Activity;

    const/16 v3, 0xe

    invoke-static {v1, v3, v2}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2193
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1$2;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    const-string v1, "\u2713  ACCESS GRANTED"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_35
    .catchall {:try_start_0 .. :try_end_35} :catchall_35

    :catchall_35
    return-void
.end method
