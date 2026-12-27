.class Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;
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
        "Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$countHooks:Z

.field final synthetic val$entryName:Ljava/lang/String;

.field final synthetic val$hookMarker:[B

.field final synthetic val$hookV10Marker:[B

.field final synthetic val$hookV11Marker:[B

.field final synthetic val$hookV12Marker:[B

.field final synthetic val$hookV8Marker:[B

.field final synthetic val$hookV9Marker:[B

.field final synthetic val$mahaanMarker:[B

.field final synthetic val$msHookMarker:[B

.field final synthetic val$needClientIdDexScan:Z

.field final synthetic val$provMarker:[B

.field final synthetic val$zf:Ljava/util/zip/ZipFile;

.field final synthetic val$zipLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;[B[B[B[B[B[B[B[B[BZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 446
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$zipLock:Ljava/lang/Object;

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$zf:Ljava/util/zip/ZipFile;

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$entryName:Ljava/lang/String;

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$mahaanMarker:[B

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookMarker:[B

    iput-object p6, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$msHookMarker:[B

    iput-object p7, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV12Marker:[B

    iput-object p8, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV11Marker:[B

    iput-object p9, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV10Marker:[B

    iput-object p10, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV9Marker:[B

    iput-object p11, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV8Marker:[B

    iput-object p12, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$provMarker:[B

    iput-boolean p13, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$needClientIdDexScan:Z

    iput-boolean p14, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$countHooks:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;
    .locals 5

    .line 449
    new-instance v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V

    .line 452
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$zipLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 453
    :try_start_1
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$zf:Ljava/util/zip/ZipFile;

    iget-object v3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$entryName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-nez v2, :cond_0

    .line 454
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p0

    goto/16 :goto_3

    .line 455
    :cond_0
    iget-object v3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$zf:Ljava/util/zip/ZipFile;

    invoke-virtual {v3, v2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$100(Ljava/io/InputStream;)[B

    move-result-object v2

    .line 456
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 457
    :try_start_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$mahaanMarker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$200([B[B)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasMahaanHelper:Z

    .line 458
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookMarker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    const/4 v3, 0x1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$msHookMarker:[B

    .line 459
    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    move v1, v3

    :goto_1
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasMahaanHook:Z

    .line 460
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV12Marker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 461
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV12:Z

    .line 462
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV11:Z

    .line 463
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV10:Z

    .line 464
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV9:Z

    .line 465
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV8:Z

    goto :goto_2

    .line 466
    :cond_3
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV11Marker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 467
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV11:Z

    .line 468
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV10:Z

    .line 469
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV9:Z

    .line 470
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV8:Z

    goto :goto_2

    .line 471
    :cond_4
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV10Marker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 472
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV10:Z

    .line 473
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV9:Z

    .line 474
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV8:Z

    goto :goto_2

    .line 475
    :cond_5
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV9Marker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 476
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV9:Z

    .line 477
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV8:Z

    goto :goto_2

    .line 478
    :cond_6
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$hookV8Marker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 479
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV8:Z

    .line 481
    :cond_7
    :goto_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$provMarker:[B

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$200([B[B)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasProvider:Z

    .line 482
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$needClientIdDexScan:Z

    if-eqz v1, :cond_8

    .line 483
    array-length v1, v2

    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->clientIds:Ljava/util/Set;

    invoke-static {v2, v1, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$300([BILjava/util/Set;)V

    .line 485
    :cond_8
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->val$countHooks:Z

    if-eqz p0, :cond_9

    .line 486
    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->discoverAuthTargetsLocal([BZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    move-result-object p0

    iput-object p0, v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->discovery:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 456
    :goto_3
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_9
    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 446
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;->call()Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;

    move-result-object p0

    return-object p0
.end method
