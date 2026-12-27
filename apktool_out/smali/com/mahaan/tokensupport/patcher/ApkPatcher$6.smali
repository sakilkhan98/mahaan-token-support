.class Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;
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
        "Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$cfg:Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;

.field final synthetic val$dName:Ljava/lang/String;

.field final synthetic val$hookBytes:[B

.field final synthetic val$hookLatestMarker:[B

.field final synthetic val$hookMarker:[B

.field final synthetic val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

.field final synthetic val$zf:Ljava/util/zip/ZipFile;

.field final synthetic val$zipLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;[B[B[BLcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1187
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$zipLock:Ljava/lang/Object;

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$zf:Ljava/util/zip/ZipFile;

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$dName:Ljava/lang/String;

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookMarker:[B

    iput-object p6, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookBytes:[B

    iput-object p7, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookLatestMarker:[B

    iput-object p8, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$cfg:Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1190
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1191
    :cond_0
    new-instance p0, Ljava/util/concurrent/CancellationException;

    const-string v0, "Build cancelled by user"

    invoke-direct {p0, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1194
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$zipLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1195
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$zf:Ljava/util/zip/ZipFile;

    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$dName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-nez v0, :cond_2

    .line 1197
    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;-><init>(ZZ[BJIII)V

    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_3

    .line 1199
    :cond_2
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$zf:Ljava/util/zip/ZipFile;

    invoke-virtual {v2, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$100(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 1200
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1201
    array-length v1, v0

    const/high16 v2, 0x40000

    if-ge v1, v2, :cond_3

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookMarker:[B

    .line 1202
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1203
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookBytes:[B

    if-eqz v1, :cond_3

    array-length v2, v1

    if-lez v2, :cond_3

    .line 1204
    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$400([B)J

    move-result-wide v7

    .line 1205
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookBytes:[B

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$500([B)[B

    move-result-object v6

    .line 1206
    new-instance v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookBytes:[B

    array-length v9, p0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x1

    invoke-direct/range {v3 .. v11}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;-><init>(ZZ[BJIII)V

    return-object v3

    .line 1209
    :cond_3
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookMarker:[B

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$hookLatestMarker:[B

    .line 1210
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x1

    :goto_1
    move v3, v1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    goto :goto_1

    .line 1211
    :goto_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$cfg:Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->needsInspect([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 1212
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$cfg:Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->patchDex([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object v0

    .line 1214
    iget-boolean v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->modified:Z

    if-eqz v1, :cond_5

    .line 1215
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->val$dName:Ljava/lang/String;

    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->dexBytes:[B

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$600(Ljava/lang/String;[B)V

    .line 1216
    iget-object p0, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->dexBytes:[B

    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$400([B)J

    move-result-wide v6

    .line 1217
    iget-object p0, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->dexBytes:[B

    array-length v8, p0

    .line 1218
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$500([B)[B

    move-result-object v5

    .line 1219
    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    iget v9, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->tokenHooks:I

    iget v10, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->otherHooks:I

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v10}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;-><init>(ZZ[BJIII)V

    return-object v2

    .line 1222
    :cond_5
    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    iget v9, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->tokenHooks:I

    iget v10, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->otherHooks:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;-><init>(ZZ[BJIII)V

    return-object v2

    .line 1225
    :cond_6
    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v2 .. v10}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;-><init>(ZZ[BJIII)V

    return-object v2

    .line 1200
    :goto_3
    :try_start_1
    monitor-exit v1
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

    .line 1187
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;->call()Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    move-result-object p0

    return-object p0
.end method
