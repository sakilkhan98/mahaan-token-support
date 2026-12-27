.class Lcom/mahaan/tokensupport/ui/main/AppActionController$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showSwitchAndOpenSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 163
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPicked(Ljava/lang/String;)V
    .locals 2

    .line 166
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 167
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/TokenVault;->setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$act:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 169
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTokenUi()V

    .line 170
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {p1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->launchTargetPackage(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
