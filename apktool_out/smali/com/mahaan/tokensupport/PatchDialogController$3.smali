.class Lcom/mahaan/tokensupport/PatchDialogController$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/PatchDialogController;->showSourceChooser()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/PatchDialogController;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/PatchDialogController;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mahaan/tokensupport/PatchDialogController$3;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    if-nez p2, :cond_0

    .line 88
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController$3;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/PatchDialogController;->showInstalledAppsPicker()V

    return-void

    :cond_0
    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    .line 90
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController$3;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    invoke-static {p0}, Lcom/mahaan/tokensupport/PatchDialogController;->access$000(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/PatchDialogController$Host;

    move-result-object p0

    invoke-interface {p0}, Lcom/mahaan/tokensupport/PatchDialogController$Host;->launchPickApkDocument()V

    return-void

    .line 94
    :cond_1
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController$3;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    const/4 p1, 0x2

    if-ne p2, p1, :cond_2

    .line 92
    invoke-static {p0}, Lcom/mahaan/tokensupport/PatchDialogController;->access$000(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/PatchDialogController$Host;

    move-result-object p0

    invoke-interface {p0}, Lcom/mahaan/tokensupport/PatchDialogController$Host;->launchPickFolderTree()V

    return-void

    .line 94
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/PatchDialogController;->access$000(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/PatchDialogController$Host;

    move-result-object p0

    invoke-interface {p0}, Lcom/mahaan/tokensupport/PatchDialogController$Host;->openBuiltApksDialog()V

    return-void
.end method
