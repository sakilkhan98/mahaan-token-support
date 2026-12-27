.class Lcom/mahaan/tokensupport/MainActivity$11$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$11;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$11;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$11;)V
    .locals 0

    .line 768
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$11$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPicked(Ljava/lang/String;)V
    .locals 1

    .line 771
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 772
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$11$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$11;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$11;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 773
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$11$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$11;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$11;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    :cond_0
    return-void
.end method
