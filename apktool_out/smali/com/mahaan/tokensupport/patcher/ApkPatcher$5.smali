.class Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuildInternal(Ljava/io/File;[B[BLjava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$dName:Ljava/lang/String;

.field final synthetic val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

.field final synthetic val$zf:Ljava/util/zip/ZipFile;

.field final synthetic val$zipLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1151
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$zipLock:Ljava/lang/Object;

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$zf:Ljava/util/zip/ZipFile;

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$dName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1154
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1155
    :cond_0
    new-instance p0, Ljava/util/concurrent/CancellationException;

    const-string v0, "Build cancelled by user"

    invoke-direct {p0, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1158
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$zipLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1159
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$zf:Ljava/util/zip/ZipFile;

    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$dName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-nez v1, :cond_2

    const/4 p0, 0x0

    .line 1160
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 1161
    :cond_2
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->val$zf:Ljava/util/zip/ZipFile;

    invoke-virtual {p0, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$100(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 1162
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    .line 1163
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->discoverAuthTargetsLocal([BZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    move-result-object p0

    return-object p0

    .line 1162
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1151
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;->call()Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    move-result-object p0

    return-object p0
.end method
