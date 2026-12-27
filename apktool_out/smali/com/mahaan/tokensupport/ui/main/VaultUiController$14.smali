.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->promptExportVaultOptions(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 387
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    .line 390
    new-instance p1, Landroid/widget/EditText;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    invoke-direct {p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 391
    const-string p2, "Backup password (min 4 chars)"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/16 p2, 0x81

    .line 392
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setInputType(I)V

    .line 393
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 394
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    const/16 v1, 0x12

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v0

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    invoke-static {v3, v1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {p2, v0, v2, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 395
    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 396
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;->val$act:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Encrypt Vault Backup"

    .line 397
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 398
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;

    invoke-direct {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14$1;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;Landroid/widget/EditText;)V

    .line 399
    const-string p0, "Next"

    invoke-virtual {p2, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 411
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 412
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
