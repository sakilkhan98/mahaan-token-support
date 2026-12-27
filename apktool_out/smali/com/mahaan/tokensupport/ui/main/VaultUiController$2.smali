.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showPasteTokenDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 132
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 135
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;->val$input:Landroid/widget/EditText;

    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->importManualToken(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/lang/String;)V

    return-void
.end method
