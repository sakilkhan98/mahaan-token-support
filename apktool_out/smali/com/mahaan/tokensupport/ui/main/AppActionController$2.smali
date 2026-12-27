.class Lcom/mahaan/tokensupport/ui/main/AppActionController$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showAppBindingSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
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

    .line 137
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPicked(Ljava/lang/String;)V
    .locals 3

    .line 140
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$act:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/TokenVault;->setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    .line 142
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshGmailUi()V

    return-void
.end method
