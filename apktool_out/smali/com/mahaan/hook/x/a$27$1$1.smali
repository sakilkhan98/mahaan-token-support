.class Lcom/mahaan/hook/x/a$27$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$27$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/hook/x/a$27$1;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$27$1;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1543
    iput-object p1, p0, Lcom/mahaan/hook/x/a$27$1$1;->this$1:Lcom/mahaan/hook/x/a$27$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1546
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27$1$1;->this$1:Lcom/mahaan/hook/x/a$27$1;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 1547
    iget-object v1, p0, Lcom/mahaan/hook/x/a$27$1$1;->this$1:Lcom/mahaan/hook/x/a$27$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$27;->val$frame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-lez v1, :cond_2d

    .line 1548
    iget-object v1, p0, Lcom/mahaan/hook/x/a$27$1$1;->this$1:Lcom/mahaan/hook/x/a$27$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$27;->val$frame:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1549
    iget-object v1, p0, Lcom/mahaan/hook/x/a$27$1$1;->this$1:Lcom/mahaan/hook/x/a$27$1;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2d

    :catchall_2d
    :cond_2d
    return-void
.end method
