.class Lcom/mahaan/tokensupport/premium/SettingsActivity$9;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/SettingsActivity;->checkUpdates(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 710
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V
    .registers 10

    .line 713
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const/4 v1, 0x0

    # setter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateChecking:Z
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$802(Lcom/mahaan/tokensupport/premium/SettingsActivity;Z)Z

    .line 714
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_164

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_18

    goto/16 :goto_164

    .line 717
    :cond_18
    const-string v0, "update_error"

    if-nez p1, :cond_34

    .line 718
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_33

    .line 719
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    :cond_33
    return-void

    .line 723
    :cond_34
    iget-boolean v2, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->error:Z

    const-string v3, ""

    if-eqz v2, :cond_8a

    .line 724
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_89

    .line 725
    iget-object v1, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->errorMessage:Ljava/lang/String;

    if-nez v1, :cond_48

    move-object p1, v3

    goto :goto_4a

    :cond_48
    iget-object p1, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->errorMessage:Ljava/lang/String;

    .line 726
    :goto_4a
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v4, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7e

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "  ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ")"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_7e
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 728
    :cond_89
    return-void

    .line 730
    :cond_8a
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->noRelease:Z

    if-eqz v0, :cond_a8

    .line 731
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_a7

    .line 732
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v1, "update_no_release"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 734
    :cond_a7
    return-void

    .line 736
    :cond_a8
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->available:Z

    .line 747
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    .line 736
    const-string v4, "  \u00b7  v"

    if-eqz v0, :cond_12f

    .line 737
    # setter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;
    invoke-static {v2, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$502(Lcom/mahaan/tokensupport/premium/SettingsActivity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    .line 738
    iget-object v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->notes:Ljava/lang/String;

    const/16 v2, 0x12c

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/premium/UpdateManager;->shortNotes(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 739
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v2

    if-eqz v2, :cond_10c

    .line 740
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v7, "update_available_status"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v6, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object p1, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->stripV(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 741
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_101

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_101
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 740
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 743
    :cond_10c
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$700(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_162

    .line 744
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$700(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v2, "update_now"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 745
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$700(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_162

    .line 747
    :cond_12f
    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_162

    .line 748
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v2, "update_latest"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_163

    .line 747
    :cond_162
    :goto_162
    nop

    .line 750
    :goto_163
    return-void

    .line 715
    :cond_164
    :goto_164
    return-void
.end method
