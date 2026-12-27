.class Lcom/mahaan/tokensupport/premium/PremiumUi$8;
.super Ljava/lang/Object;
.source "PremiumUi.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/PremiumUi;->attachTranslation(Landroid/app/Activity;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$root:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 555
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$8;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$8;->val$root:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 3

    .line 559
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$8;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$8;->val$root:Landroid/view/View;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->translateTree(Landroid/app/Activity;Landroid/view/View;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    .line 561
    goto :goto_9

    .line 560
    :catchall_8
    move-exception v0

    .line 562
    :goto_9
    return-void
.end method
