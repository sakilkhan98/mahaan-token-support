.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;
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

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 418
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$402(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Ljava/lang/String;)Ljava/lang/String;

    .line 419
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    const-string p1, "mahaan_token_vault.json"

    invoke-interface {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->startDocumentExportVault(Ljava/lang/String;)V

    return-void
.end method
