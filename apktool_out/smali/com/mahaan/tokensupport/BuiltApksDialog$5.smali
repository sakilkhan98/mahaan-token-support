.class Lcom/mahaan/tokensupport/BuiltApksDialog$5;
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

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 189
    iput-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$5;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$5;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 192
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$5;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    iget-object p0, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$5;->val$f:Ljava/io/File;

    invoke-interface {p1, p0}, Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;->onSaveApk(Ljava/io/File;)V

    return-void
.end method
