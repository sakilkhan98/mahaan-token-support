.class Lcom/mahaan/tokensupport/MainActivity$8;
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

    .line 700
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$8;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 703
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$8;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 704
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result p1

    .line 708
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$8;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    .line 705
    invoke-static {v0, p0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 713
    :cond_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/mahaan/tokensupport/MainActivity$8$1;

    invoke-direct {v6, p0}, Lcom/mahaan/tokensupport/MainActivity$8$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$8;)V

    .line 708
    const-string v1, "Switch Active Gmail"

    const-string v2, "Pick which saved Gmail is active globally"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    return-void
.end method
