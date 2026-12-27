.class Lcom/mahaan/tokensupport/PatchDialogController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/PatchDialogController;->showInstalledAppsPicker()V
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

    .line 51
    iput-object p1, p0, Lcom/mahaan/tokensupport/PatchDialogController$1;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController$1;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    invoke-static {p0}, Lcom/mahaan/tokensupport/PatchDialogController;->access$000(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/PatchDialogController$Host;

    move-result-object p0

    invoke-interface {p0}, Lcom/mahaan/tokensupport/PatchDialogController$Host;->openBuiltApksDialog()V

    return-void
.end method
