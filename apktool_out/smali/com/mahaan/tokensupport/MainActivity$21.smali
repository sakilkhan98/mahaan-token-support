.class Lcom/mahaan/tokensupport/MainActivity$21;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildGmailTab(Landroid/widget/FrameLayout;)V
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

    .line 995
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$21;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 998
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$21;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->removeExpiredAccounts(Landroid/content/Context;)I

    move-result p1

    .line 999
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$21;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-nez p1, :cond_0

    const-string p1, "No expired accounts"

    goto :goto_0

    :cond_0
    const-string v1, "Removed "

    const-string v2, " expired"

    .line 0
    invoke-static {v1, p1, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 999
    :goto_0
    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 1000
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$21;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method
