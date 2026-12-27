.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

.field final synthetic val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 328
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 331
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 333
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$progress:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$progress:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 336
    :catchall_0
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 337
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No Client ID found in "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->access$000(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 340
    :cond_2
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 341
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Found Client IDs in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;->this$1:Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    iget-object v3, v3, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v3, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 342
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1$1;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;[Ljava/lang/String;)V

    .line 343
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Close"

    const/4 v1, 0x0

    .line 353
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 354
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_3
    :goto_0
    return-void
.end method
