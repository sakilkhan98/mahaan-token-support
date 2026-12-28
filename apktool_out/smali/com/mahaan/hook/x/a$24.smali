.class Lcom/mahaan/hook/x/a$24;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->shake(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$idx:[I

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>([ILandroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1336
    iput-object p1, p0, Lcom/mahaan/hook/x/a$24;->val$idx:[I

    iput-object p2, p0, Lcom/mahaan/hook/x/a$24;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1338
    iget-object v0, p0, Lcom/mahaan/hook/x/a$24;->val$idx:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/16 v2, 0x8

    if-lt v0, v2, :cond_10

    .line 1339
    iget-object v0, p0, Lcom/mahaan/hook/x/a$24;->val$v:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    return-void

    .line 1342
    :cond_10
    rem-int/lit8 v2, v0, 0x2

    if-nez v2, :cond_17

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_19

    :cond_17
    const/high16 v2, -0x40800000    # -1.0f

    :goto_19
    if-nez v0, :cond_1e

    const/high16 v0, 0x41600000    # 14.0f

    goto :goto_20

    :cond_1e
    const/high16 v0, 0x41100000    # 9.0f

    :goto_20
    mul-float v2, v2, v0

    .line 1343
    iget-object v0, p0, Lcom/mahaan/hook/x/a$24;->val$v:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setTranslationX(F)V

    .line 1344
    iget-object v0, p0, Lcom/mahaan/hook/x/a$24;->val$idx:[I

    aget v2, v0, v1

    add-int/lit8 v2, v2, 0x1

    aput v2, v0, v1

    .line 1345
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    const-wide/16 v1, 0x2d

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
