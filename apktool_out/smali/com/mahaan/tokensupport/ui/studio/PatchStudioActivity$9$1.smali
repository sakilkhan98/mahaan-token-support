.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

.field final synthetic val$deep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 743
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->val$deep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 746
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    if-eq v0, v1, :cond_0

    goto/16 :goto_2

    .line 747
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->val$deep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v2, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    .line 748
    iget-object v2, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    iput-object v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    .line 749
    iget-boolean v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasPreDiscoveredAuth:Z

    iput-boolean v0, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasPreDiscoveredAuth:Z

    .line 750
    iget-object v0, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 751
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredZbnClasses:Ljava/util/Set;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->val$deep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 752
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 753
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInClasses:Ljava/util/Set;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->val$deep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 754
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 755
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInContractClasses:Ljava/util/Set;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->val$deep:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 756
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 757
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2100(Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 759
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 760
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 761
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v0, "Standard OAuth"

    .line 762
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Auth Stack: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 763
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    if-lez v0, :cond_3

    .line 764
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 ~"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    const-string v3, " hook sites"

    .line 0
    invoke-static {v0, p0, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 764
    :cond_3
    const-string p0, ""

    :goto_1
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 762
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_2
    return-void
.end method
