.class Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->show(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$cancelled:[Z


# direct methods
.method public constructor <init>([Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;->val$cancelled:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 120
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;->val$cancelled:[Z

    const/4 p1, 0x0

    const/4 v0, 0x1

    aput-boolean v0, p0, p1

    return-void
.end method
