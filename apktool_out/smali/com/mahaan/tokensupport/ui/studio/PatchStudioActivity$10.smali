.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->inspectReadyOutputAndShow(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$outFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 789
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->val$outFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 792
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->val$outFile:Ljava/io/File;

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->verifyBuiltApk(Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    move-result-object v0

    .line 793
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$10;Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
