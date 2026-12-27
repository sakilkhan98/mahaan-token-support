.class Lcom/mahaan/tokensupport/MainActivity$79;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->showDefaultBrowserSetting()V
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

    .line 2578
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$79;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPicked(Ljava/lang/String;)V
    .locals 3

    .line 2581
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$79;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setDefaultBrowser(Landroid/content/Context;Ljava/lang/String;)V

    .line 2582
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$79;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$7900(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 2583
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$79;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2584
    const-string p0, "Using System Default browser"

    goto :goto_0

    .line 2585
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Saved browser: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$79;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$8000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2583
    :goto_0
    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
