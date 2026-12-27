.class Lcom/mahaan/tokensupport/premium/UpdateManager$4;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager;->startUpdate(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Landroid/widget/TextView;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actionButton:Landroid/widget/TextView;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$statusView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 494
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Ljava/io/File;Ljava/lang/String;)V
    .registers 8

    .line 504
    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x1

    if-eqz p2, :cond_6c

    .line 505
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    if-eqz v1, :cond_13

    .line 506
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 507
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 509
    :cond_13
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    const-string v1, ": "

    const-string v2, "update_failed"

    if-eqz p1, :cond_3b

    .line 510
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-static {v4, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 512
    :cond_3b
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    if-eqz p1, :cond_6b

    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_6b

    .line 513
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-static {v4, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 515
    :cond_6b
    return-void

    .line 517
    :cond_6c
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    const-string v1, "update_downloaded"

    if-eqz p2, :cond_7d

    .line 518
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 520
    :cond_7d
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    if-eqz p2, :cond_98

    .line 521
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 522
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 523
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$actionButton:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    const-string v2, "update_install_again"

    invoke-static {p2, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 525
    :cond_98
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    if-eqz p1, :cond_b3

    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_b3

    .line 526
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-static {p2, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 528
    :cond_b3
    return-void
.end method

.method public onProgress(IJJ)V
    .registers 6

    .line 497
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    if-eqz p2, :cond_30

    if-ltz p1, :cond_30

    .line 498
    iget-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$statusView:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$4;->val$activity:Landroid/app/Activity;

    const-string p5, "update_downloading"

    invoke-static {p4, p5}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, "  "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "%"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 500
    :cond_30
    return-void
.end method
