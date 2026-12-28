.class Lcom/mahaan/hook/x/a$34;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$attTv:Landroid/widget/TextView;

.field final synthetic val$cfgEmpty:Ljava/lang/String;

.field final synthetic val$cfgPos:Ljava/lang/String;

.field final synthetic val$cfgSuccessToast:Ljava/lang/String;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$inputRow:Landroid/widget/LinearLayout;

.field final synthetic val$lockSeconds:I

.field final synthetic val$maxAttempts:I

.field final synthetic val$spinner:Landroid/widget/ProgressBar;

.field final synthetic val$unlockBtn:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1927
    iput-object p1, p0, Lcom/mahaan/hook/x/a$34;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$34;->val$d:Landroid/app/Dialog;

    iput-object p3, p0, Lcom/mahaan/hook/x/a$34;->val$et:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/mahaan/hook/x/a$34;->val$errTv:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/mahaan/hook/x/a$34;->val$attTv:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/mahaan/hook/x/a$34;->val$unlockBtn:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/mahaan/hook/x/a$34;->val$spinner:Landroid/widget/ProgressBar;

    iput-object p8, p0, Lcom/mahaan/hook/x/a$34;->val$inputRow:Landroid/widget/LinearLayout;

    iput-object p9, p0, Lcom/mahaan/hook/x/a$34;->val$cfgEmpty:Ljava/lang/String;

    iput-object p10, p0, Lcom/mahaan/hook/x/a$34;->val$cfgPos:Ljava/lang/String;

    iput p11, p0, Lcom/mahaan/hook/x/a$34;->val$maxAttempts:I

    iput p12, p0, Lcom/mahaan/hook/x/a$34;->val$lockSeconds:I

    iput-object p13, p0, Lcom/mahaan/hook/x/a$34;->val$cfgSuccessToast:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 14

    .line 1929
    iget-object v0, p0, Lcom/mahaan/hook/x/a$34;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/hook/x/a$34;->val$d:Landroid/app/Dialog;

    iget-object v2, p0, Lcom/mahaan/hook/x/a$34;->val$et:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/mahaan/hook/x/a$34;->val$errTv:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/mahaan/hook/x/a$34;->val$attTv:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mahaan/hook/x/a$34;->val$unlockBtn:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/mahaan/hook/x/a$34;->val$spinner:Landroid/widget/ProgressBar;

    iget-object v7, p0, Lcom/mahaan/hook/x/a$34;->val$inputRow:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/mahaan/hook/x/a$34;->val$cfgEmpty:Ljava/lang/String;

    iget-object v9, p0, Lcom/mahaan/hook/x/a$34;->val$cfgPos:Ljava/lang/String;

    iget v10, p0, Lcom/mahaan/hook/x/a$34;->val$maxAttempts:I

    iget v11, p0, Lcom/mahaan/hook/x/a$34;->val$lockSeconds:I

    iget-object v12, p0, Lcom/mahaan/hook/x/a$34;->val$cfgSuccessToast:Ljava/lang/String;

    invoke-static/range {v0 .. v12}, Lcom/mahaan/hook/x/a;->tryUnlock(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    return-void
.end method
