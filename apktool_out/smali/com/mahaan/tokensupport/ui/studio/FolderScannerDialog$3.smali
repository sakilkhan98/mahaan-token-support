.class Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->appendScannedCard(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$item:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

.field final synthetic val$listener:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;


# direct methods
.method public constructor <init>(Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 268
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;->val$dlg:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;->val$listener:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;->val$item:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 271
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 272
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;->val$listener:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;

    if-eqz p1, :cond_0

    .line 273
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;->val$item:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->uri:Landroid/net/Uri;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->name:Ljava/lang/String;

    invoke-interface {p1, v0, p0}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;->onApkPicked(Landroid/net/Uri;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
