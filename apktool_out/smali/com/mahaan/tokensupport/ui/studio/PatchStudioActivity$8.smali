.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->beginInspectSource()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$targetFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 690
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->val$targetFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 694
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->val$targetFile:Ljava/io/File;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    .line 695
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v0

    .line 697
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    .line 699
    :try_start_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_1

    .line 704
    :try_start_2
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->val$targetFile:Ljava/io/File;

    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->extractLauncherBitmap(Ljava/io/File;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 706
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v1, v3, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_3

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    goto :goto_2

    .line 709
    :cond_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/high16 v2, 0x7f020000

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 710
    :goto_2
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    .line 721
    :goto_3
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$2;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8$2;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$8;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_4
    return-void
.end method
