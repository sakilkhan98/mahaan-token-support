.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendCompletedOutputCard(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$outFile:Ljava/io/File;

.field final synthetic val$uninstallPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2148
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->val$uninstallPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->val$outFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2151
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->val$uninstallPkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6702(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 2152
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->val$outFile:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6802(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;

    .line 2153
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v0, 0x1007

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$41;->val$uninstallPkg:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->requestUninstall(Landroid/app/Activity;ILjava/lang/String;)V

    return-void
.end method
