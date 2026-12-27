.class Lcom/mahaan/tokensupport/MainActivity$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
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

    .line 480
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$3;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApkPicked(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 483
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$3;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/mahaan/tokensupport/PatchDialogController;->openFromDocumentUri(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method
