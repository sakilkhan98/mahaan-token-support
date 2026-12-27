.class Lcom/mahaan/tokensupport/BuiltApksDialog$6;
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

.field final synthetic val$activity:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$f:Ljava/io/File;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    iput-object p3, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$activity:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p4, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$box:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$dlg:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 200
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$f:Ljava/io/File;

    invoke-static {p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteBuiltApk(Ljava/io/File;)Z

    .line 201
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;->onChanged()V

    .line 202
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$activity:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$box:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$dlg:Landroid/app/AlertDialog;

    iget-object p0, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    invoke-static {p1, v0, v1, p0}, Lcom/mahaan/tokensupport/BuiltApksDialog;->access$000(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V

    return-void
.end method
