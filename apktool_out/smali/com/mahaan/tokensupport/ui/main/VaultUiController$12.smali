.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->extractClientIdsFromEntry(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$progress:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Ljava/lang/String;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/app/Activity;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 323
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$path:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$act:Landroid/app/Activity;

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$progress:Landroid/app/AlertDialog;

    iput-object p6, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 327
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v0

    .line 328
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {v1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->uiHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$1;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 358
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;->val$host:Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;

    invoke-interface {v1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->uiHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$2;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12$2;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
