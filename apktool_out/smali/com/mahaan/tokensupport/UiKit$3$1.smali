.class Lcom/mahaan/tokensupport/UiKit$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/UiKit$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/UiKit$3;

.field final synthetic val$finalIcon:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/UiKit$3;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 323
    iput-object p1, p0, Lcom/mahaan/tokensupport/UiKit$3$1;->this$0:Lcom/mahaan/tokensupport/UiKit$3;

    iput-object p2, p0, Lcom/mahaan/tokensupport/UiKit$3$1;->val$finalIcon:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 326
    iget-object v0, p0, Lcom/mahaan/tokensupport/UiKit$3$1;->this$0:Lcom/mahaan/tokensupport/UiKit$3;

    iget-object v1, v0, Lcom/mahaan/tokensupport/UiKit$3;->val$pkg:Ljava/lang/String;

    iget-object v0, v0, Lcom/mahaan/tokensupport/UiKit$3;->val$iv:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/UiKit$3$1;->this$0:Lcom/mahaan/tokensupport/UiKit$3;

    iget-object v0, v0, Lcom/mahaan/tokensupport/UiKit$3;->val$iv:Landroid/widget/ImageView;

    iget-object p0, p0, Lcom/mahaan/tokensupport/UiKit$3$1;->val$finalIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_0
    return-void
.end method
