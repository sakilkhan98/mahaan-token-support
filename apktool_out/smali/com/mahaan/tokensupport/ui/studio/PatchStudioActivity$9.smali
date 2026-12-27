.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->startBackgroundDeepXray(Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

.field final synthetic val$targetFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 737
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$targetFile:Ljava/io/File;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$boundRes:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 741
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->val$targetFile:Ljava/io/File;

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 742
    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v0

    .line 743
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$9;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
