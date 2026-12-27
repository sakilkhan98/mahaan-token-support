.class Lcom/mahaan/tokensupport/BuiltApksDialog$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/BuiltApksDialog;->renderList(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

.field final synthetic val$conflictPkg:Ljava/lang/String;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Ljava/lang/String;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$dlg:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    iput-object p3, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$conflictPkg:Ljava/lang/String;

    iput-object p4, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 166
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 167
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    iget-object v0, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$conflictPkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$2;->val$f:Ljava/io/File;

    invoke-interface {p1, v0, p0}, Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;->onUninstallAndInstall(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
