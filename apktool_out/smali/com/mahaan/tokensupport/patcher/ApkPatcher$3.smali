.class Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$entryName:Ljava/lang/String;

.field final synthetic val$previewOpts:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

.field final synthetic val$zf:Ljava/util/zip/ZipFile;

.field final synthetic val$zipLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 533
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$zipLock:Ljava/lang/Object;

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$zf:Ljava/util/zip/ZipFile;

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$entryName:Ljava/lang/String;

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$previewOpts:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Integer;
    .locals 4

    const/4 v0, 0x0

    .line 540
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 538
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$zipLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 539
    :try_start_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$zf:Ljava/util/zip/ZipFile;

    iget-object v3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$entryName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-nez v2, :cond_0

    .line 540
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 541
    :cond_0
    iget-object v3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$zf:Ljava/util/zip/ZipFile;

    invoke-virtual {v3, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$100(Ljava/io/InputStream;)[B

    move-result-object v2

    .line 542
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 543
    :try_start_2
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->val$previewOpts:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->countHookableTargetsPreview([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object p0

    .line 542
    :goto_0
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 533
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;->call()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
