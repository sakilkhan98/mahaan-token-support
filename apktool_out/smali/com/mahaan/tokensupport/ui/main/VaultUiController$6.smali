.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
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

    .line 243
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 246
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-virtual {p1, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showExtractClientIdFromAppDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    return-void
.end method
