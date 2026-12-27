.class Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;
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

.field final synthetic val$total:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iput p2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->val$total:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 139
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$cancelled:[Z

    const/4 v2, 0x0

    aget-boolean v1, v1, v2

    if-nez v1, :cond_1

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$bar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 141
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$bar:Landroid/widget/ProgressBar;

    const/4 v1, 0x1

    iget v2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->val$total:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 142
    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->val$total:I

    if-nez v0, :cond_1

    .line 143
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$bar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 144
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$statusTv:Landroid/widget/TextView;

    const-string v1, "No .apk files found in selected folder."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$listBox:Landroid/widget/LinearLayout;

    .line 147
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    .line 145
    const-string v2, "Choose a Downloads or backup folder containing .apk installers."

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    :cond_1
    :goto_0
    return-void
.end method
