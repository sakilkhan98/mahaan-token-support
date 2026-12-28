.class Lcom/mahaan/hook/x/a$33;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$eyeBtn:Landroid/widget/TextView;

.field final synthetic val$visible:[Z


# direct methods
.method constructor <init>([ZLandroid/widget/EditText;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1877
    iput-object p1, p0, Lcom/mahaan/hook/x/a$33;->val$visible:[Z

    iput-object p2, p0, Lcom/mahaan/hook/x/a$33;->val$et:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/mahaan/hook/x/a$33;->val$eyeBtn:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 1879
    iget-object p1, p0, Lcom/mahaan/hook/x/a$33;->val$visible:[Z

    const/4 v0, 0x0

    aget-boolean v1, p1, v0

    xor-int/lit8 v1, v1, 0x1

    aput-boolean v1, p1, v0

    .line 1880
    iget-object p1, p0, Lcom/mahaan/hook/x/a$33;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    .line 1881
    iget-object v1, p0, Lcom/mahaan/hook/x/a$33;->val$visible:[Z

    aget-boolean v1, v1, v0

    .line 1885
    iget-object v2, p0, Lcom/mahaan/hook/x/a$33;->val$et:Landroid/widget/EditText;

    if-eqz v1, :cond_25

    const v1, 0x80001

    .line 1882
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1883
    iget-object v1, p0, Lcom/mahaan/hook/x/a$33;->val$eyeBtn:Landroid/widget/TextView;

    const-string v2, "HIDE"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_32

    :cond_25
    const v1, 0x80081

    .line 1885
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 1886
    iget-object v1, p0, Lcom/mahaan/hook/x/a$33;->val$eyeBtn:Landroid/widget/TextView;

    const-string v2, "SHOW"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1888
    :goto_32
    :try_start_32
    iget-object v1, p0, Lcom/mahaan/hook/x/a$33;->val$et:Landroid/widget/EditText;

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_3b
    .catchall {:try_start_32 .. :try_end_3b} :catchall_3b

    :catchall_3b
    return-void
.end method
