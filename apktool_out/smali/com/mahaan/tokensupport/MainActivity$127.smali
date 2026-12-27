.class Lcom/mahaan/tokensupport/MainActivity$127;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->runDeepDiagnosticsDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$reportHolder:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;[Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4369
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$127;->val$reportHolder:[Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$127;->val$dlg:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v0, p0

    .line 4372
    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v2, "diag"

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/MainActivity;->access$10000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4373
    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->isServerListening()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_0

    .line 4376
    :try_start_0
    new-instance v4, Ljava/net/Socket;

    const-string v5, "127.0.0.1"

    const v6, 0xa8cd

    invoke-direct {v4, v5, v6}, Ljava/net/Socket;-><init>(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 4378
    :try_start_1
    invoke-virtual {v4}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move v4, v3

    goto :goto_0

    :catchall_1
    :cond_0
    move v4, v2

    .line 4381
    :goto_0
    iget-object v5, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v6, "mahaan_signer.p12"

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/MainActivity;->access$10400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Z

    move-result v5

    .line 4382
    iget-object v6, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v7, "mahaan_hook.dex"

    invoke-static {v6, v7}, Lcom/mahaan/tokensupport/MainActivity;->access$10400(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Z

    move-result v6

    .line 4383
    iget-object v7, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v7}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->hasInstallPermission(Landroid/content/Context;)Z

    move-result v7

    .line 4384
    iget-object v8, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v8}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v8

    .line 4385
    iget-object v9, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v9}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 4386
    iget-wide v11, v9, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    const-wide/16 v15, 0x3e8

    div-long/2addr v13, v15

    const-wide/16 v15, 0x12c

    add-long/2addr v13, v15

    cmp-long v9, v11, v13

    if-lez v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 4388
    :goto_1
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v11, 0x0

    :cond_2
    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v13, 0x0

    .line 4389
    invoke-virtual {v12, v13, v14}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v12

    if-nez v12, :cond_2

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 4391
    :cond_3
    iget-object v9, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v9}, Lcom/mahaan/tokensupport/TokenVault;->getPullHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v9

    const/4 v12, 0x5

    .line 4392
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    .line 4393
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v14, 0x0

    :goto_3
    if-ge v14, v12, :cond_5

    .line 4395
    invoke-interface {v9, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    const/16 v16, 0x0

    .line 4396
    const-string v10, "\n  \u2022 "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v15, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " -> "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v15, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4397
    iget-object v10, v15, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    if-eqz v10, :cond_4

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_4

    const-string v10, " ("

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v10, v15, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v10, 0x29

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_5
    const/16 v16, 0x0

    .line 4400
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Mahaan Token Studio v"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v10, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    .line 4401
    invoke-static {v10}, Lcom/mahaan/tokensupport/MainActivity;->access$10300(Lcom/mahaan/tokensupport/MainActivity;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " (Android "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " / SDK "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ")\n1. ContentProvider IPC: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n2. OAuth Listener (:43213): "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_6

    .line 4403
    const-string v1, "RUNNING"

    goto :goto_4

    :cond_6
    if-eqz v4, :cond_7

    const-string v1, "Port Active"

    goto :goto_4

    :cond_7
    const-string v1, "Idle (starts on Login)"

    :goto_4
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n3. Signing Key Asset: "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4404
    const-string v1, "MISSING"

    if-eqz v5, :cond_8

    const-string v2, "OK (mahaan_signer.p12)"

    goto :goto_5

    :cond_8
    move-object v2, v1

    :goto_5
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\n4. Hook Runtime Asset: "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_9

    .line 4405
    const-string v1, "OK (mahaan_hook.dex v12)"

    :cond_9
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n5. Install Unknown Apps: "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v7, :cond_a

    .line 4406
    const-string v1, "GRANTED"

    goto :goto_6

    :cond_a
    const-string v1, "NOT GRANTED (grant in Settings)"

    :goto_6
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n6. Device Clock vs JWT: "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_b

    .line 4407
    const-string v1, "SKEWED (>5m off \u2014 enable Auto Time)"

    goto :goto_7

    :cond_b
    const-string v1, "OK"

    :goto_7
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n7. Vault & Clones: "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4408
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " valid Gmail(s) \u00b7 "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " scanned apps\n\n8. Storage Cache: "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    .line 4409
    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " built APKs ("

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    .line 4410
    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getBuiltApksTotalBytes(Landroid/content/Context;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") \u00b7 Temp "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    .line 4411
    invoke-static {v1}, Lcom/mahaan/tokensupport/MainActivity;->access$10500(Lcom/mahaan/tokensupport/MainActivity;)J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v12, :cond_c

    .line 4412
    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n\n9. Recent IPC Pulls (JWTs redacted):"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    :cond_c
    const-string v1, ""

    :goto_8
    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 4414
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity$127;->val$reportHolder:[Ljava/lang/String;

    aput-object v1, v2, v16

    .line 4415
    iget-object v2, v0, Lcom/mahaan/tokensupport/MainActivity$127;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v2}, Lcom/mahaan/tokensupport/MainActivity;->access$200(Lcom/mahaan/tokensupport/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/MainActivity$127$1;

    invoke-direct {v3, v0, v1}, Lcom/mahaan/tokensupport/MainActivity$127$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$127;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
