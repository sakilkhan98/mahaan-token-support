.class Lcom/mahaan/tokensupport/ui/main/AppActionController$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showWorkspacePickerDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field final synthetic val$newIdx:I

.field final synthetic val$wsList:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 284
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput p4, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$newIdx:I

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$wsList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 5

    const/4 p1, 0x0

    if-nez p2, :cond_0

    .line 288
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p2, v0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setPackageWorkspace(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    return-void

    .line 290
    :cond_0
    iget v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$newIdx:I

    const/4 v1, 0x1

    if-ne p2, v0, :cond_1

    .line 291
    new-instance p2, Landroid/widget/EditText;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    invoke-direct {p2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 292
    const-string v0, "e.g. Gaming, Work, Main, Alt"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    .line 293
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 294
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 295
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    const/16 v2, 0x12

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    const/16 v4, 0x8

    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    invoke-static {v4, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 296
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 297
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "New Workspace Tag"

    .line 298
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 299
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;

    invoke-direct {v1, p0, p2}, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;-><init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$6;Landroid/widget/EditText;)V

    .line 300
    const-string p0, "Save"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p2, "Cancel"

    .line 307
    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 308
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 310
    :cond_1
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$wsList:Ljava/util/List;

    sub-int/2addr p2, v1

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, v0, p2}, Lcom/mahaan/tokensupport/TokenVault;->setPackageWorkspace(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    return-void
.end method
