.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->assignGmailAndOpen(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2297
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPicked(Ljava/lang/String;)V
    .locals 3

    .line 2300
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->val$pkg:Ljava/lang/String;

    .line 2301
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    .line 2300
    :cond_0
    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/TokenVault;->setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 2302
    invoke-static {}, Lcom/mahaan/tokensupport/TokenVault;->markAppsNeedRefresh()V

    .line 2303
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->val$pkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/AppScanner;->resolveLaunchIntent(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1

    const/high16 v0, 0x10000000

    .line 2305
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2306
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$44;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method
