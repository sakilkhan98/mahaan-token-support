.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showJwtInspectorForAccount(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$active:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->val$active:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 178
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->val$active:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object p2, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    const-string v0, "Google ID Token"

    invoke-interface {p1, v0, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;->val$act:Landroid/app/Activity;

    const-string p1, "ID Token copied"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
