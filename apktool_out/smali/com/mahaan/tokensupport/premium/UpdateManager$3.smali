.class Lcom/mahaan/tokensupport/premium/UpdateManager$3;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPrompt(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V
    .registers 6

    .line 389
    if-eqz p1, :cond_c1

    iget-boolean v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->error:Z

    if-nez v0, :cond_c1

    iget-boolean v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->available:Z

    if-eqz v0, :cond_c1

    iget-object v0, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_c1

    .line 392
    :cond_14
    # getter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z
    invoke-static {}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$400()Z

    move-result v0

    if-nez v0, :cond_c0

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_c0

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_2c

    goto/16 :goto_c0

    .line 395
    :cond_2c
    const/4 v0, 0x1

    # setter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z
    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$402(Z)Z

    .line 397
    :try_start_30
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    const-string v3, "update_available_title"

    .line 398
    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "  v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    invoke-static {v2}, Lcom/mahaan/tokensupport/premium/UpdateManager;->stripV(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    const-string v3, "update_available_msg"

    .line 399
    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->notes:Ljava/lang/String;

    const/16 v3, 0x1a4

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/premium/UpdateManager;->shortNotes(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    const-string v2, "update_now"

    .line 400
    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;

    invoke-direct {v2, p0, p1}, Lcom/mahaan/tokensupport/premium/UpdateManager$3$3;-><init>(Lcom/mahaan/tokensupport/premium/UpdateManager$3;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$3;->val$act:Landroid/app/Activity;

    const-string v1, "later"

    .line 407
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/premium/UpdateManager$3$2;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/premium/UpdateManager$3$2;-><init>(Lcom/mahaan/tokensupport/premium/UpdateManager$3;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/mahaan/tokensupport/premium/UpdateManager$3$1;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/premium/UpdateManager$3$1;-><init>(Lcom/mahaan/tokensupport/premium/UpdateManager$3;)V

    .line 413
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 419
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_b9
    .catchall {:try_start_30 .. :try_end_b9} :catchall_ba

    .line 422
    goto :goto_bf

    .line 420
    :catchall_ba
    move-exception p1

    .line 421
    const/4 p1, 0x0

    # setter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPromptShowing:Z
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$402(Z)Z

    .line 423
    :goto_bf
    return-void

    .line 393
    :cond_c0
    :goto_c0
    return-void

    .line 390
    :cond_c1
    :goto_c1
    return-void
.end method
