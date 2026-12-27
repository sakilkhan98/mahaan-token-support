.class Lcom/mahaan/tokensupport/UiKit$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/UiKit;->bindAppIcon(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$iv:Landroid/widget/ImageView;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 312
    iput-object p1, p0, Lcom/mahaan/tokensupport/UiKit$3;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lcom/mahaan/tokensupport/UiKit$3;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/UiKit$3;->val$iv:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 317
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/UiKit$3;->val$appCtx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/UiKit$3;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_0

    return-void

    .line 321
    :cond_0
    invoke-static {}, Lcom/mahaan/tokensupport/UiKit;->access$000()Landroid/util/LruCache;

    move-result-object v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/UiKit$3;->val$pkg:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    invoke-static {}, Lcom/mahaan/tokensupport/UiKit;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/UiKit$3$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/UiKit$3$1;-><init>(Lcom/mahaan/tokensupport/UiKit$3;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
