.class Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

.field final synthetic val$cur:I

.field final synthetic val$item:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

.field final synthetic val$total:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;IILcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iput p2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$cur:I

    iput p3, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$total:I

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$item:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 186
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$cancelled:[Z

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    if-nez v1, :cond_2

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$bar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$cur:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 188
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$statusTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Inspected "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$cur:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$total:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " APKs"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$cur:I

    iget v1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$total:I

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 190
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$listBox:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$dlg:Landroid/app/AlertDialog;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;->val$item:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$listener:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;

    invoke-static {v1, v2, v3, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->access$400(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V

    :cond_2
    :goto_0
    return-void
.end method
