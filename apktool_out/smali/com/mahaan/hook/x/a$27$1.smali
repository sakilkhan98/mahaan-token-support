.class Lcom/mahaan/hook/x/a$27$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$27;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/hook/x/a$27;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$27;Landroid/graphics/Bitmap;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1535
    iput-object p1, p0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$27$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1538
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mahaan/hook/x/a$27$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1539
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    const v1, 0x3ed70a3d    # 0.42f

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 1540
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    const/high16 v1, 0x66000000

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 1541
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1542
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27$1;->this$0:Lcom/mahaan/hook/x/a$27;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$27;->val$root:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1543
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/hook/x/a$27$1$1;

    invoke-direct {v1, p0}, Lcom/mahaan/hook/x/a$27$1$1;-><init>(Lcom/mahaan/hook/x/a$27$1;)V

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_37

    :catchall_37
    return-void
.end method
