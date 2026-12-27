.class Lcom/mahaan/tokensupport/MainActivity$106;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->launchTargetPackage(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$launch:Landroid/content/Intent;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3572
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$106;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$106;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$106;->val$launch:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPicked(Ljava/lang/String;)V
    .locals 2

    .line 3575
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3576
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$106;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$106;->val$pkg:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/TokenVault;->setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 3577
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$106;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 3578
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$106;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$106;->val$pkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$106;->val$launch:Landroid/content/Intent;

    invoke-static {p1, v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$9400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
