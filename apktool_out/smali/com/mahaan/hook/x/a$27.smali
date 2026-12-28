.class Lcom/mahaan/hook/x/a$27;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->loadIntoDialogBg(Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$frame:Landroid/widget/FrameLayout;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$root:Landroid/widget/LinearLayout;

.field final synthetic val$u:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1531
    iput-object p1, p0, Lcom/mahaan/hook/x/a$27;->val$u:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$27;->val$iv:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/mahaan/hook/x/a$27;->val$root:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/mahaan/hook/x/a$27;->val$frame:Landroid/widget/FrameLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1533
    iget-object v0, p0, Lcom/mahaan/hook/x/a$27;->val$u:Ljava/lang/String;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->loadBitmapBlocking(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 1535
    :cond_9
    sget-object v1, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/hook/x/a$27$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/hook/x/a$27$1;-><init>(Lcom/mahaan/hook/x/a$27;Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
