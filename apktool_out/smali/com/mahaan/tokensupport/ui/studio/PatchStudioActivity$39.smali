.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2134
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;->val$outFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2137
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$39;->val$outFile:Ljava/io/File;

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->fallbackViewApk(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method
