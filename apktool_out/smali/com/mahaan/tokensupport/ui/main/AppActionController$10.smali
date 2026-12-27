.class Lcom/mahaan/tokensupport/ui/main/AppActionController$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showAppDetailsDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$apkPath:Ljava/lang/String;

.field final synthetic val$baseMsg:Ljava/lang/String;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field final synthetic val$reportHolder:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Landroid/app/AlertDialog;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 384
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$apkPath:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$act:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$dlg:Landroid/app/AlertDialog;

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$baseMsg:Ljava/lang/String;

    iput-object p6, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$reportHolder:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 388
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$apkPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$act:Landroid/app/Activity;

    .line 389
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 388
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v0

    .line 390
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    invoke-interface {v1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->uiHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$10$1;-><init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$10;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
