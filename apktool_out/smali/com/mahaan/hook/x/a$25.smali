.class Lcom/mahaan/hook/x/a$25;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->loadIntoBanner(Landroid/widget/ImageView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$u:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/ImageView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1493
    iput-object p1, p0, Lcom/mahaan/hook/x/a$25;->val$u:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$25;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1495
    iget-object v0, p0, Lcom/mahaan/hook/x/a$25;->val$u:Ljava/lang/String;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->loadBitmapBlocking(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1497
    :cond_9
    sget-object v1, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/hook/x/a$25$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/hook/x/a$25$1;-><init>(Lcom/mahaan/hook/x/a$25;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
