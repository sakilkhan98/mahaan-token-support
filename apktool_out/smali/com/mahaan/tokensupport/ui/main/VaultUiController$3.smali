.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 129
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->readClipboardText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->importManualToken(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/lang/String;)V

    return-void
.end method
