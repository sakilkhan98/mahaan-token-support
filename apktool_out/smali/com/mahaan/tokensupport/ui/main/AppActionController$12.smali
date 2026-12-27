.class Lcom/mahaan/tokensupport/ui/main/AppActionController$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showWorkspaceRunnerSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$dlgRef:[Landroid/app/Dialog;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field final synthetic val$members:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;[Landroid/app/Dialog;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 507
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$members:Ljava/util/List;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 510
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$members:Ljava/util/List;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->autoAssignUnpinnedClones(Landroid/content/Context;Ljava/util/List;)I

    move-result p1

    .line 511
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$act:Landroid/app/Activity;

    if-nez p1, :cond_0

    const-string p1, "Clones already bound or Auto-Pool."

    goto :goto_0

    :cond_0
    const-string v1, "Assigned "

    const-string v2, " clone(s)!"

    .line 0
    invoke-static {v1, p1, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 511
    :goto_0
    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    .line 512
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 513
    :cond_1
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    .line 514
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshGmailUi()V

    return-void
.end method
