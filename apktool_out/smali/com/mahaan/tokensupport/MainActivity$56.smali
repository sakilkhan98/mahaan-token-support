.class Lcom/mahaan/tokensupport/MainActivity$56;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshGmailTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1962
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$56;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$56;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$56;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1965
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$56;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$56;->val$key:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 1966
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$56;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 1967
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$56;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Active: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$56;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
