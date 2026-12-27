.class Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

.field final synthetic val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$10;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 390
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 393
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 394
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$baseMsg:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 395
    const-string v1, "\nDEX Files: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " | SDK "

    .line 396
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->minSdkVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->targetSdkVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 397
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 398
    const-string v1, "\nAPK Client ID:\n  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    const-string v2, "\n  "

    invoke-static {v2, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    :cond_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 401
    const-string v1, "\nAuth Stack: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 403
    :cond_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    .line 404
    :cond_3
    const-string v1, "\nManifest Isolation: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " providers, "

    .line 405
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " perms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    :cond_4
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 408
    const-string v1, "\nSigner SHA-256: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 410
    :cond_5
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    if-eqz v1, :cond_6

    .line 411
    const-string v1, "\nShield Detected: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->val$info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 414
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;->this$0:Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$reportHolder:[Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    .line 415
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setMessage(Ljava/lang/CharSequence;)V

    :cond_7
    :goto_0
    return-void
.end method
