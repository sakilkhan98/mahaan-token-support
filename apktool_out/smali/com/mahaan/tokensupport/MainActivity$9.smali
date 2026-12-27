.class Lcom/mahaan/tokensupport/MainActivity$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildAppsTab(Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 730
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$9;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 733
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$9;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->pickNextReadyAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1

    .line 738
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$9;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-nez p1, :cond_0

    .line 735
    const-string p0, "No other active Gmail ready."

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void

    .line 738
    :cond_0
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 739
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$9;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 740
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$9;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Active Gmail: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
