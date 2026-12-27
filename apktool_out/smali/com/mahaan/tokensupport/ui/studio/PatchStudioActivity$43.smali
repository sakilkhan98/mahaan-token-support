.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->triggerInstallForOutput(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$c:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

.field final synthetic val$outFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2198
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->val$c:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->val$outFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2201
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->val$c:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iget-object p2, p2, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6702(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2202
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->val$outFile:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6802(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;

    .line 2203
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$43;->val$c:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    const/16 p2, 0x1007

    invoke-static {p1, p2, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->requestUninstall(Landroid/app/Activity;ILjava/lang/String;)V

    return-void
.end method
