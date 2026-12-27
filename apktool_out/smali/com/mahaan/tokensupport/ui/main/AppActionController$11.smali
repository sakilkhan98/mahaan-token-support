.class Lcom/mahaan/tokensupport/ui/main/AppActionController$11;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showCloneMatrixDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 449
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;->val$text:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 452
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    const-string p2, "Clone Matrix"

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;->val$text:Ljava/lang/String;

    invoke-interface {p1, p2, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;->val$act:Landroid/app/Activity;

    const-string p1, "Matrix copied"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
