.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

.field final synthetic val$finalIcon:Landroid/graphics/drawable/Drawable;

.field final synthetic val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 710
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->val$finalIcon:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 713
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 714
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1602(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    .line 715
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->val$finalIcon:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1702(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    .line 716
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 717
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;

    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->val$targetFile:Ljava/io/File;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;->val$res:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-static {v1, v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    :cond_1
    :goto_0
    return-void
.end method
