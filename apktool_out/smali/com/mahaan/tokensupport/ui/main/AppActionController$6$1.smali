.class Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$6;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$6;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 300
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$6;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 303
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$6;

    iget-object p2, p1, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$act:Landroid/app/Activity;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;->val$et:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->setPackageWorkspace(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 304
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$6;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    return-void
.end method
