.class Lcom/mahaan/tokensupport/MainActivity$61;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2062
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$61;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$61;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2065
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$61;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$61;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v0, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    const-string v1, "Google ID Token"

    invoke-static {p1, v1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$5500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 2066
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$61;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Copied JWT for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$61;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
