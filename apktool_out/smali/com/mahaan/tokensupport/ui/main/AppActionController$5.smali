.class Lcom/mahaan/tokensupport/ui/main/AppActionController$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showPackageClientIdPicker(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$allIds:Ljava/util/List;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Ljava/util/List;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 260
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$allIds:Ljava/util/List;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 263
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$act:Landroid/app/Activity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$allIds:Ljava/util/List;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    :goto_0
    invoke-static {p1, v0, p2}, Lcom/mahaan/tokensupport/TokenVault;->setPackageClientId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->refreshTargetsUi()V

    return-void
.end method
