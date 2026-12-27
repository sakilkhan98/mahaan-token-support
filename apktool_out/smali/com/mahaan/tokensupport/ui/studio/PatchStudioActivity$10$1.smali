.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

.field final synthetic val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 793
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 796
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 797
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 798
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 799
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->packageName:Ljava/lang/String;

    if-eqz v0, :cond_1

    :goto_0
    move-object v3, v0

    goto :goto_1

    :cond_1
    const-string v0, ""

    goto :goto_0

    .line 800
    :goto_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$402(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 801
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigVerified:Z

    if-eqz v1, :cond_2

    const-string v1, "Signed v2+v3"

    goto :goto_2

    :cond_2
    const-string v1, "Sig check"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 802
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    iget-boolean v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->manifestValid:Z

    if-eqz v2, :cond_3

    const-string v2, "Manifest OK"

    goto :goto_3

    :cond_3
    const-string v2, "Manifest warning"

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 803
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    iget-boolean v2, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->hasHookDex:Z

    if-eqz v2, :cond_4

    const-string v2, "MahaanHook OK"

    goto :goto_4

    :cond_4
    const-string v2, "No hook"

    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->val$outFile:Ljava/io/File;

    .line 804
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 805
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;

    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->val$outFile:Ljava/io/File;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;

    move-result-object v4

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;->val$rep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->isOk()Z

    move-result v5

    invoke-static/range {v1 .. v6}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    :cond_5
    :goto_5
    return-void
.end method
