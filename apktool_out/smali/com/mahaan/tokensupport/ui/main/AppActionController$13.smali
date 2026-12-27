.class Lcom/mahaan/tokensupport/ui/main/AppActionController$13;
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
.field final synthetic val$dlgRef:[Landroid/app/Dialog;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field final synthetic val$members:Ljava/util/List;


# direct methods
.method public constructor <init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 518
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;->val$members:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 521
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 522
    :cond_0
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;->val$members:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {p1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->launchTargetPackage(Ljava/lang/String;)V

    return-void
.end method
