.class Lcom/mahaan/tokensupport/MainActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/MainActivity;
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

    .line 242
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7

    if-eqz p2, :cond_13

    .line 245
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 246
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 247
    const-string v0, "com.mahaan.tokensupport.ACTION_TOKEN_CAPTURED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "error"

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    .line 248
    const-string p1, "ok"

    invoke-virtual {p2, p1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 250
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$300(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void

    .line 252
    :cond_1
    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 253
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const-string p1, "unknown error"

    :goto_0
    const-string v0, "OAuth capture failed: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 254
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$500(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void

    .line 256
    :cond_3
    const-string v0, "com.mahaan.tokensupport.ACTION_PROVIDER_QUERIED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, ""

    const-string v4, ")"

    if-eqz v0, :cond_6

    .line 257
    const-string p1, "caller"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 258
    const-string v0, "outcome"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 259
    const-string v1, "email"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 260
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->access$500(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 261
    const-string v1, "self-test"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "internal"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    .line 262
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Provider IPC: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " -> "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_4

    .line 263
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, " ("

    .line 0
    invoke-static {p1, p2, v4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 263
    :cond_4
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 262
    invoke-static {v1, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    .line 265
    :cond_5
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result p1

    const/4 p2, 0x3

    if-ne p1, p2, :cond_13

    .line 266
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$700(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void

    .line 268
    :cond_6
    const-string v0, "com.mahaan.tokensupport.ACTION_SERVER_STATE"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 269
    const-string p1, "message"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 270
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$500(Lcom/mahaan/tokensupport/MainActivity;)V

    if-eqz p1, :cond_13

    .line 271
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_13

    .line 272
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void

    .line 274
    :cond_7
    const-string v0, "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x2

    if-eqz v0, :cond_b

    .line 275
    const-string p1, "install_status"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 276
    const-string v1, "install_session_id"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-ne p1, v0, :cond_8

    .line 278
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->tryLaunchPendingConfirm(Landroid/app/Activity;I)V

    .line 280
    :cond_8
    const-string v0, "install_pkg"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 281
    const-string v1, "install_msg"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 282
    const-string v3, "install_is_conflict"

    invoke-virtual {p2, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    .line 283
    const-string v3, "install_file_path"

    invoke-virtual {p2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz v1, :cond_9

    .line 284
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v4, "[Installer] "

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    :cond_9
    if-nez p1, :cond_a

    .line 286
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$800(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 287
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result p1

    if-ne p1, v5, :cond_13

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void

    :cond_a
    if-eqz v2, :cond_13

    if-eqz v0, :cond_13

    .line 288
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_13

    if-eqz p2, :cond_13

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_13

    .line 289
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 291
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "Signature Conflict"

    .line 292
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, " is installed with a different signing key. Uninstall existing app and install Mahaan build now?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 293
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v1, Lcom/mahaan/tokensupport/MainActivity$2$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/mahaan/tokensupport/MainActivity$2$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$2;Ljava/lang/String;Ljava/io/File;)V

    .line 294
    const-string p0, "Uninstall & Install"

    invoke-virtual {p2, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 300
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 301
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 303
    :cond_b
    const-string v0, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 304
    const-string p1, "event_type"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 305
    const-string v0, "log"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 306
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result p1

    if-ne p1, v5, :cond_c

    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$1100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-nez p1, :cond_c

    .line 307
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_c

    .line 308
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 310
    :cond_c
    const-string p1, "log_line"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 311
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p2

    if-eqz p2, :cond_13

    if-eqz p1, :cond_13

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 312
    :cond_d
    const-string v0, "progress"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 313
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result p1

    if-ne p1, v5, :cond_e

    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$1200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    if-nez p1, :cond_e

    .line 314
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_e

    .line 315
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    .line 317
    :cond_e
    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 318
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p2

    if-eqz p2, :cond_f

    .line 319
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 320
    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 322
    :cond_f
    invoke-static {}, Lcom/mahaan/tokensupport/service/PatchBuildService;->getLiveJobIdsSnapshot()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->size()I

    move-result p2

    .line 323
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1300(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 324
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1300(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Active Build ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez p2, :cond_10

    .line 325
    const-string p1, " \u00b7 "

    const-string v1, " left"

    .line 0
    invoke-static {p1, p2, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 325
    :cond_10
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 324
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 327
    :cond_11
    const-string p2, "done"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12

    .line 328
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_12

    const-string p2, "cancelled"

    .line 329
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 330
    :cond_12
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result p1

    if-ne p1, v5, :cond_13

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    :cond_13
    :goto_1
    return-void
.end method
