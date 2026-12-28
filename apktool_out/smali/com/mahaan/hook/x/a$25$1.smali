.class Lcom/mahaan/hook/x/a$25$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$25;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/hook/x/a$25;

.field final synthetic val$b:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$25;Landroid/graphics/Bitmap;)V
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

    .line 1497
    iput-object p1, p0, Lcom/mahaan/hook/x/a$25$1;->this$0:Lcom/mahaan/hook/x/a$25;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$25$1;->val$b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1500
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/hook/x/a$25$1;->this$0:Lcom/mahaan/hook/x/a$25;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$25;->val$iv:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/mahaan/hook/x/a$25$1;->val$b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1501
    iget-object v0, p0, Lcom/mahaan/hook/x/a$25$1;->this$0:Lcom/mahaan/hook/x/a$25;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$25;->val$iv:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_11

    :catchall_11
    return-void
.end method
