.class public final Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;,
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;
    }
.end annotation


# static fields
.field private static final CLIENT_ID_SUFFIX:[B

.field private static final DEX_NAME:Ljava/util/regex/Pattern;

.field private static final MAX_KEPT_OUTPUTS:I = 0x6

.field private static volatile cachedMahaanCertSha256:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 64
    const-string v0, "^classes(\\d*)\\.dex$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->DEX_NAME:Ljava/util/regex/Pattern;

    .line 65
    const-string v0, ".apps.googleusercontent.com"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->CLIENT_ID_SUFFIX:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$100(Ljava/io/InputStream;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$200([B[B)Z
    .locals 0

    .line 63
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->contains([B[B)Z

    move-result p0

    return p0
.end method

.method public static synthetic access$300([BILjava/util/Set;)V
    .locals 0

    .line 63
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->scanBufferForClientIds([BILjava/util/Set;)V

    return-void
.end method

.method public static synthetic access$400([B)J
    .locals 2

    .line 63
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->crc32([B)J

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic access$500([B)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deflateBestSpeed([B)[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic access$600(Ljava/lang/String;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->assertValidPatchedDex(Ljava/lang/String;[B)V

    return-void
.end method

.method private static applyPatchedDexEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p4, :cond_0

    .line 1448
    iget-object v2, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->deflatedPayload:[B

    if-eqz v2, :cond_0

    iget-boolean v0, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->isStandaloneHook:Z

    if-nez v0, :cond_1

    iget-boolean v0, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->modified:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p0

    move-object v0, p3

    goto :goto_1

    .line 1449
    :cond_1
    :goto_0
    iget-wide v3, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->crc:J

    iget v5, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->uncompSize:I

    move-object v1, p0

    move-object v0, p3

    invoke-virtual/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writePreCompressedEntry(Ljava/lang/String;[BJI)V

    return-void

    .line 1451
    :goto_1
    invoke-virtual {v0, v1, p1, p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V

    return-void
.end method

.method private static assertValidPatchedDex(Ljava/lang/String;[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 2025
    array-length v0, p1

    const/16 v1, 0x70

    if-lt v0, v1, :cond_2

    const/4 v0, 0x0

    aget-byte v0, p1, v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    aget-byte v0, p1, v0

    const/16 v1, 0x65

    if-ne v0, v1, :cond_2

    const/4 v0, 0x2

    aget-byte v0, p1, v0

    const/16 v1, 0x78

    if-ne v0, v1, :cond_2

    const/4 v0, 0x3

    aget-byte v0, p1, v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_2

    .line 2029
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, 0x20

    .line 2030
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1

    .line 2031
    array-length v2, p1

    if-ne v1, v2, :cond_1

    const/16 v1, 0x8

    .line 2034
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    .line 2035
    new-instance v1, Ljava/util/zip/Adler32;

    invoke-direct {v1}, Ljava/util/zip/Adler32;-><init>()V

    .line 2036
    array-length v2, p1

    const/16 v3, 0xc

    sub-int/2addr v2, v3

    invoke-virtual {v1, p1, v3, v2}, Ljava/util/zip/Adler32;->update([BII)V

    .line 2037
    invoke-virtual {v1}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v1

    long-to-int p1, v1

    if-ne p1, v0, :cond_0

    return-void

    .line 2038
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Adler32 verification failed in "

    .line 0
    invoke-static {v0, p0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2038
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2032
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Mismatched DEX size in "

    .line 0
    invoke-static {v0, p0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2032
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 2027
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Corrupt rewritten DEX header in "

    .line 0
    invoke-static {v0, p0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2027
    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static bytesToHex([B)Ljava/lang/String;
    .locals 6

    .line 2016
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 2017
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    shr-int/lit8 v4, v3, 0x4

    and-int/lit8 v4, v4, 0xf

    const/16 v5, 0x10

    .line 2018
    invoke-static {v4, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v3, v3, 0xf

    .line 2019
    invoke-static {v3, v5}, Ljava/lang/Character;->forDigit(II)C

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2021
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static canMergeSplitBundleToSingleApk(Ljava/util/List;Ljava/lang/String;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    .line 799
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    .line 801
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    if-eqz v2, :cond_1

    .line 802
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    .line 803
    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->shouldSkipSplitForAbi(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 805
    :try_start_0
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 806
    :try_start_1
    const-string v2, "resources.arsc"

    invoke-virtual {v3, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-nez v2, :cond_5

    const-string v2, "classes.dex"

    invoke-virtual {v3, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_4

    goto :goto_1

    .line 809
    :cond_4
    :try_start_2
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_5
    :goto_1
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v0

    .line 805
    :goto_2
    :try_start_3
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return v0

    :cond_6
    if-lez v1, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_4
    return v0
.end method

.method public static cleanupOldOutputs(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 297
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->trimOldOutputs(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method public static clearBuiltApks(Landroid/content/Context;)I
    .locals 2

    .line 272
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 273
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static contains([B[B)Z
    .locals 8

    .line 1851
    array-length v0, p0

    array-length v1, p1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 1853
    :cond_0
    aget-byte v2, p1, v1

    move v3, v1

    :goto_0
    if-gt v3, v0, :cond_4

    .line 1855
    aget-byte v4, p0, v3

    if-eq v4, v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v4, 0x1

    move v5, v4

    .line 1857
    :goto_1
    array-length v6, p1

    if-ge v5, v6, :cond_3

    add-int v6, v3, v5

    .line 1858
    aget-byte v6, p0, v6

    aget-byte v7, p1, v5

    if-eq v6, v7, :cond_2

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    return v4

    :cond_4
    return v1
.end method

.method private static copyDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1470
    :cond_0
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1471
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1472
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1473
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1474
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1475
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1476
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 1477
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    const/4 p0, 0x1

    .line 1478
    iput-boolean p0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->skipDiscoveryScan:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private static crc32([B)J
    .locals 2

    .line 1826
    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    .line 1827
    invoke-virtual {v0, p0}, Ljava/util/zip/CRC32;->update([B)V

    .line 1828
    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method private static deflateBestSpeed([B)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1456
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x40

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 1457
    new-instance v1, Ljava/util/zip/Deflater;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    .line 1459
    :try_start_0
    new-instance v2, Ljava/util/zip/DeflaterOutputStream;

    const v3, 0x8000

    invoke-direct {v2, v0, v1, v3}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;Ljava/util/zip/Deflater;I)V

    .line 1460
    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 1461
    invoke-virtual {v2}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1463
    invoke-virtual {v1}, Ljava/util/zip/Deflater;->end()V

    .line 1465
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 1463
    invoke-virtual {v1}, Ljava/util/zip/Deflater;->end()V

    .line 1464
    throw p0
.end method

.method public static deleteBuiltApk(Ljava/io/File;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 267
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 2043
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 2044
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2045
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2047
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2050
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method private static detectInstalledAuthorityConflicts(Landroid/content/pm/PackageManager;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V
    .locals 12

    const/16 v0, 0x1008

    .line 592
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getInstalledPackages(I)Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_0

    goto/16 :goto_6

    .line 594
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 595
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 596
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/PackageInfo;

    if-eqz v2, :cond_1

    .line 597
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object v5, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 598
    :cond_2
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->providers:[Landroid/content/pm/ProviderInfo;

    if-eqz v4, :cond_4

    .line 599
    array-length v5, v4

    move v6, v3

    :goto_1
    if-ge v6, v5, :cond_4

    aget-object v7, v4, v6

    if-eqz v7, :cond_3

    .line 600
    iget-object v7, v7, Landroid/content/pm/ProviderInfo;->authority:Ljava/lang/String;

    if-eqz v7, :cond_3

    .line 601
    const-string v8, ";"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    array-length v8, v7

    move v9, v3

    :goto_2
    if-ge v9, v8, :cond_3

    aget-object v10, v7, v9

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 605
    :cond_4
    iget-object v4, v2, Landroid/content/pm/PackageInfo;->permissions:[Landroid/content/pm/PermissionInfo;

    if-eqz v4, :cond_1

    .line 606
    array-length v5, v4

    :goto_3
    if-ge v3, v5, :cond_1

    aget-object v6, v4, v3

    if-eqz v6, :cond_5

    .line 607
    iget-object v6, v6, Landroid/content/pm/PermissionInfo;->name:Ljava/lang/String;

    if-eqz v6, :cond_5

    iget-object v7, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 611
    :cond_6
    iget-object p0, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v4, 0x2e

    const-string v5, "\' conflicts with "

    if-eqz v2, :cond_8

    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 612
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_7

    .line 614
    iget-object v7, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Authority \'"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 615
    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    if-lez v4, :cond_7

    .line 616
    iget-object v5, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->collisionPrefixes:Ljava/util/Set;

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 619
    :cond_8
    iget-object p0, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 620
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_9

    .line 622
    iget-object v6, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Permission \'"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 623
    invoke-virtual {v0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_9

    .line 624
    iget-object v6, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->collisionPrefixes:Ljava/util/Set;

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :catchall_0
    :cond_a
    :goto_6
    return-void
.end method

.method private static extractPrimaryCertSha256Short(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    .line 1870
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->extractPrimarySignerDer(Ljava/io/File;)[B

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1871
    array-length v0, p0

    if-lez v0, :cond_0

    .line 1872
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 1873
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->bytesToHex([B)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    const/16 v1, 0x10

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1877
    :catchall_0
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private static extractPrimarySignerDer(Ljava/io/File;)[B
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 1896
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_7

    .line 1898
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readSignerCertFromSigningBlock(Ljava/io/File;)[B

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1899
    array-length v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez v2, :cond_1

    return-object v1

    .line 1903
    :catchall_0
    :cond_1
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 1904
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 1905
    const-string v3, "X.509"

    invoke-static {v3}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v3

    .line 1906
    :catchall_1
    :cond_2
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_7

    .line 1907
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 1908
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 1909
    const-string v6, "META-INF/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, ".RSA"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, ".DSA"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, ".EC"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v5, :cond_2

    goto :goto_1

    :catchall_2
    move-exception v2

    goto :goto_4

    .line 1910
    :cond_3
    :goto_1
    :try_start_3
    invoke-virtual {v1, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1911
    :try_start_4
    invoke-virtual {v3, v4}, Ljava/security/cert/CertificateFactory;->generateCertificates(Ljava/io/InputStream;)Ljava/util/Collection;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 1912
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    .line 1913
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/security/cert/Certificate;

    invoke-virtual {v5}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v4, :cond_4

    .line 1915
    :try_start_5
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 1919
    :cond_4
    :try_start_6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    return-object v5

    :catchall_3
    move-exception v5

    goto :goto_2

    :cond_5
    if-eqz v4, :cond_2

    .line 1915
    :try_start_7
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_0

    :goto_2
    if-eqz v4, :cond_6

    .line 1910
    :try_start_8
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v4

    :try_start_9
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 1919
    :cond_7
    :try_start_a
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_6

    .line 1903
    :goto_4
    :try_start_b
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v1

    :try_start_c
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 1923
    :catchall_6
    :goto_6
    :try_start_d
    new-instance v1, Lcom/android/apksig/ApkVerifier$Builder;

    invoke-direct {v1, p0}, Lcom/android/apksig/ApkVerifier$Builder;-><init>(Ljava/io/File;)V

    const/16 p0, 0x18

    invoke-virtual {v1, p0}, Lcom/android/apksig/ApkVerifier$Builder;->setMinCheckedPlatformVersion(I)Lcom/android/apksig/ApkVerifier$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier$Builder;->build()Lcom/android/apksig/ApkVerifier;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier;->verify()Lcom/android/apksig/ApkVerifier$Result;

    move-result-object p0

    .line 1924
    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier$Result;->getSignerCertificates()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_8

    .line 1925
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    const/4 v1, 0x0

    .line 1926
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    return-object p0

    :catchall_7
    :cond_8
    :goto_7
    return-object v0
.end method

.method private static extractPrimarySignerDerHex(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    .line 1882
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->extractPrimarySignerDer(Ljava/io/File;)[B

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1883
    array-length v0, p0

    if-lez v0, :cond_0

    .line 1884
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->bytesToHex([B)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1888
    :catchall_0
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static getBuiltApksTotalBytes(Landroid/content/Context;)J
    .locals 4

    .line 260
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 261
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private static getMahaanCertSha256(Landroid/content/Context;)[B
    .locals 1

    .line 339
    sget-object v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->cachedMahaanCertSha256:[B

    if-eqz v0, :cond_0

    .line 340
    sget-object p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->cachedMahaanCertSha256:[B

    return-object p0

    .line 343
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "mahaan_signer.p12"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 344
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->loadDefaultSignerCreds([B)Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 345
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->certs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 346
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->certs:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object p0

    .line 347
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    sput-object p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->cachedMahaanCertSha256:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 351
    :catchall_0
    :cond_1
    sget-object p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->cachedMahaanCertSha256:[B

    return-object p0
.end method

.method public static getOutputDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 230
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "built_apks"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 231
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 232
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method private static getPackageSignaturesCompat(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_1

    const/high16 v0, 0x8000000

    .line 328
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 329
    invoke-static {v0}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/PackageInfo;)Landroid/content/pm/SigningInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 331
    invoke-static {v0}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/SigningInfo;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {v0}, Lcom/mahaan/tokensupport/AppScanner$0;->m(Landroid/content/pm/SigningInfo;)[Landroid/content/pm/Signature;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/AppScanner$0;->m$1(Landroid/content/pm/SigningInfo;)[Landroid/content/pm/Signature;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v0, 0x40

    .line 334
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 335
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    return-object p0
.end method

.method public static inspect(Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 355
    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object p0

    return-object p0
.end method

.method public static inspect(Ljava/io/File;Landroid/content/pm/PackageManager;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 359
    invoke-static {p0, p1, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object p0

    return-object p0
.end method

.method public static inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
    .locals 29
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 364
    const-string v1, "resources.arsc"

    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    invoke-direct {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;-><init>()V

    .line 365
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->fileSizeBytes:J

    .line 366
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p2, :cond_0

    .line 367
    new-instance v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-direct {v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;-><init>()V

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 369
    :goto_0
    new-instance v8, Ljava/util/zip/ZipFile;

    move-object/from16 v6, p0

    invoke-direct {v8, v6}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 371
    :try_start_0
    const-string v7, "AndroidManifest.xml"

    invoke-virtual {v8, v7}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 373
    invoke-virtual {v8, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v7

    .line 374
    invoke-static {v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->inspect([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;

    move-result-object v7

    .line 375
    iget-object v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->packageName:Ljava/lang/String;

    iput-object v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    .line 376
    iget-object v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->versionName:Ljava/lang/String;

    iput-object v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    .line 377
    iget v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->versionCode:I

    iput v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionCode:I

    .line 378
    iget v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->minSdkVersion:I

    iput v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->minSdkVersion:I

    .line 379
    iget v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->targetSdkVersion:I

    iput v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->targetSdkVersion:I

    .line 380
    iget-boolean v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->hasQueryAllPackages:Z

    iput-boolean v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasQueryAllPackages:Z

    .line 381
    iget-object v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    iget-object v10, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->authorities:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 382
    iget-object v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    iget-object v10, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->customPermissions:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 383
    iget-object v9, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->deepLinkHosts:Ljava/util/List;

    iget-object v7, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->deepLinkHosts:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_15

    .line 386
    :cond_1
    :goto_1
    invoke-virtual {v8, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 388
    invoke-static {v8, v7, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->scanEntryForClientIds(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/util/Set;)V

    .line 391
    :cond_2
    const-string v7, "MahaanTokenHelper"

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    .line 392
    const-string v7, "Lcom/mahaan/hook/MahaanHook;"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v11

    .line 393
    const-string v7, "MAHAAN_HOOK_V8"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v17

    .line 394
    const-string v7, "MAHAAN_HOOK_V9"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v16

    .line 395
    const-string v7, "MAHAAN_HOOK_V10"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v15

    .line 396
    const-string v7, "MAHAAN_HOOK_V11"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v14

    .line 397
    const-string v7, "MAHAAN_HOOK_V12"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v13

    .line 398
    const-string v7, "Lcom/msmods/hook/MsTokenHook;"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    .line 399
    const-string v7, "com.mahaan.tokensupport.provider"

    invoke-virtual {v7, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v18

    .line 400
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v19

    .line 402
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v7

    .line 403
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 404
    :goto_2
    invoke-interface {v7}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v20

    if-eqz v20, :cond_f

    .line 405
    invoke-interface {v7}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Ljava/util/zip/ZipEntry;

    const/16 v23, 0x1

    .line 406
    invoke-virtual/range {v20 .. v20}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    .line 407
    invoke-virtual/range {v20 .. v20}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v24

    move-object/from16 v26, v7

    const-wide/16 v6, 0x0

    cmp-long v24, v24, v6

    if-ltz v24, :cond_3

    invoke-virtual/range {v20 .. v20}, Ljava/util/zip/ZipEntry;->getCompressedSize()J

    move-result-wide v24

    :goto_3
    move-object/from16 v20, v10

    move-object/from16 v27, v11

    move-wide/from16 v10, v24

    goto :goto_4

    :cond_3
    invoke-virtual/range {v20 .. v20}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v24

    goto :goto_3

    :goto_4
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    .line 408
    const-string v6, "lib/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 409
    iget-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    add-long/2addr v6, v10

    iput-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    .line 410
    const-string v6, ".so"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 411
    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 412
    array-length v7, v6

    move-object/from16 v28, v6

    const/4 v6, 0x2

    if-lt v7, v6, :cond_a

    .line 413
    iget-object v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abis:Ljava/util/Set;

    aget-object v7, v28, v23

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 414
    iget-object v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    aget-object v7, v28, v23

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    .line 415
    iget-object v7, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    move-object/from16 v22, v6

    aget-object v6, v28, v23

    if-eqz v22, :cond_4

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Long;->longValue()J

    move-result-wide v24

    goto :goto_5

    :cond_4
    const-wide/16 v24, 0x0

    :goto_5
    add-long v24, v24, v10

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-interface {v7, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 418
    :cond_5
    const-string v6, "res/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_9

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_6

    .line 420
    :cond_6
    const-string v6, "assets/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 421
    iget-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->assetsBytes:J

    add-long/2addr v6, v10

    iput-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->assetsBytes:J

    goto :goto_7

    .line 422
    :cond_7
    sget-object v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->DEX_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-eqz v6, :cond_8

    .line 423
    iget-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexBytes:J

    add-long/2addr v6, v10

    iput-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexBytes:J

    .line 424
    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 426
    :cond_8
    iget-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->otherBytes:J

    add-long/2addr v6, v10

    iput-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->otherBytes:J

    goto :goto_7

    .line 419
    :cond_9
    :goto_6
    iget-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->resBytes:J

    add-long/2addr v6, v10

    iput-wide v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->resBytes:J

    .line 429
    :cond_a
    :goto_7
    const-string v6, "/libbadboy.so"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_d

    const-string v6, "assets/Fuck_you"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    move/from16 v4, v23

    goto :goto_8

    .line 432
    :cond_b
    const-string v6, "/libnsmods_guard.so"

    invoke-virtual {v4, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    const-string v6, "assets/nsmods/cfg"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    :cond_c
    move/from16 v4, v23

    .line 433
    iput-boolean v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    .line 434
    const-string v4, "NSMods Shield detected"

    iput-object v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    goto :goto_9

    :cond_d
    const/4 v4, 0x1

    .line 430
    :goto_8
    iput-boolean v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    .line 431
    const-string v4, "VMPPBridge / libbadboy.so detected"

    iput-object v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    :cond_e
    :goto_9
    move-object/from16 v6, p0

    move-object/from16 v10, v20

    move-object/from16 v7, v26

    move-object/from16 v11, v27

    goto/16 :goto_2

    :cond_f
    move-object/from16 v20, v10

    move-object/from16 v27, v11

    .line 437
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v1

    iput v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexCount:I

    .line 439
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_25

    .line 440
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    const/4 v6, 0x2

    div-int/2addr v1, v6

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v4, 0x4

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 441
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x1

    if-le v4, v6, :cond_10

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    goto :goto_a

    :cond_10
    const/4 v4, 0x0

    .line 442
    :goto_a
    new-instance v7, Ljava/lang/Object;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 444
    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v1, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 445
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v21, 0x0

    move/from16 v10, v21

    :goto_b
    if-ge v10, v6, :cond_12

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v22, v10, 0x1

    check-cast v11, Ljava/lang/String;

    move v10, v6

    .line 446
    new-instance v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;

    move-object/from16 v24, v9

    move/from16 v25, v10

    move-object v9, v11

    move-object/from16 v10, v20

    move-object/from16 v11, v27

    move/from16 v20, p2

    invoke-direct/range {v6 .. v20}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$2;-><init>(Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;[B[B[B[B[B[B[B[B[BZZ)V

    move-object/from16 v20, v10

    if-eqz v4, :cond_11

    .line 494
    invoke-interface {v4, v6}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_c

    :catchall_1
    move-exception v0

    goto/16 :goto_13

    .line 497
    :cond_11
    :try_start_2
    new-instance v9, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;

    invoke-interface {v6}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;

    invoke-direct {v9, v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catch_0
    :goto_c
    move-object/from16 v27, v11

    move/from16 v10, v22

    move-object/from16 v9, v24

    move/from16 v6, v25

    goto :goto_b

    :cond_12
    move-object/from16 v24, v9

    .line 503
    :try_start_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v9, v21

    :catch_1
    :cond_13
    :goto_d
    if-ge v9, v6, :cond_1d

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/util/concurrent/Future;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 506
    :try_start_4
    invoke-interface {v10}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez v10, :cond_14

    goto :goto_d

    .line 511
    :cond_14
    :try_start_5
    iget-boolean v11, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasMahaanHelper:Z

    if-eqz v11, :cond_15

    const/4 v11, 0x1

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHelper:Z

    goto :goto_e

    :cond_15
    const/4 v11, 0x1

    .line 512
    :goto_e
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasMahaanHook:Z

    if-eqz v12, :cond_16

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHook:Z

    .line 513
    :cond_16
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV12:Z

    if-eqz v12, :cond_17

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV12:Z

    .line 514
    :cond_17
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV11:Z

    if-eqz v12, :cond_18

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV11:Z

    .line 515
    :cond_18
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV10:Z

    if-eqz v12, :cond_19

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV10:Z

    .line 516
    :cond_19
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV9:Z

    if-eqz v12, :cond_1a

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV9:Z

    .line 517
    :cond_1a
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasV8:Z

    if-eqz v12, :cond_1b

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV8:Z

    .line 518
    :cond_1b
    iget-boolean v12, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->hasProvider:Z

    if-eqz v12, :cond_1c

    iput-boolean v11, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasProviderMarker:Z

    .line 519
    :cond_1c
    iget-object v11, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->clientIds:Ljava/util/Set;

    invoke-interface {v3, v11}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    if-eqz v5, :cond_13

    .line 520
    iget-object v10, v10, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->discovery:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    if-eqz v10, :cond_13

    .line 521
    invoke-virtual {v5, v10}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->mergeDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;)V

    goto :goto_d

    :cond_1d
    if-eqz p2, :cond_23

    if-eqz v5, :cond_23

    .line 526
    invoke-virtual {v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->finalizeContracts()V

    const/4 v6, 0x1

    .line 527
    iput-boolean v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasPreDiscoveredAuth:Z

    .line 528
    iget-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredZbnClasses:Ljava/util/Set;

    iget-object v6, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v1, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 529
    iget-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInClasses:Ljava/util/Set;

    iget-object v6, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v1, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 530
    iget-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInContractClasses:Ljava/util/Set;

    iget-object v6, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v1, v6}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 531
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-direct {v1, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 532
    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v9, v21

    :goto_f
    if-ge v9, v6, :cond_1f

    move-object/from16 v10, v24

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v9, v9, 0x1

    check-cast v11, Ljava/lang/String;

    .line 533
    new-instance v12, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;

    invoke-direct {v12, v7, v8, v11, v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$3;-><init>(Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)V

    if-eqz v4, :cond_1e

    .line 550
    invoke-interface {v4, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_10

    .line 553
    :cond_1e
    :try_start_6
    new-instance v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;

    invoke-interface {v12}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Integer;

    invoke-direct {v11, v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catch_2
    :goto_10
    move-object/from16 v24, v10

    goto :goto_f

    .line 559
    :cond_1f
    :try_start_7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    move/from16 v7, v21

    move v9, v7

    :catch_3
    :goto_11
    if-ge v9, v6, :cond_20

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljava/util/concurrent/Future;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 561
    :try_start_8
    invoke-interface {v10}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_3
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    add-int/2addr v7, v10

    goto :goto_11

    .line 565
    :cond_20
    :try_start_9
    iput v7, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    .line 566
    iget-object v1, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_23

    .line 567
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 568
    iget-object v5, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_12
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_22

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 569
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_21

    const-string v7, " \u00b7 "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 570
    :cond_21
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_12

    .line 572
    :cond_22
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :cond_23
    if-eqz v4, :cond_25

    .line 576
    :try_start_a
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_14

    :goto_13
    if-eqz v4, :cond_24

    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 577
    :cond_24
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 580
    :cond_25
    :goto_14
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V

    .line 582
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->extractPrimaryCertSha256Short(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    .line 583
    iget-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    if-eqz v0, :cond_26

    .line 585
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->detectInstalledAuthorityConflicts(Landroid/content/pm/PackageManager;Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;)V

    :cond_26
    return-object v2

    .line 580
    :goto_15
    invoke-virtual {v8}, Ljava/util/zip/ZipFile;->close()V

    .line 581
    throw v0
.end method

.method private static isHashChar(B)Z
    .locals 1

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v0, 0x39

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-le p0, v0, :cond_2

    :cond_1
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_3

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public static isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    .line 301
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 305
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getMahaanCertSha256(Landroid/content/Context;)[B

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    .line 309
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    .line 310
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getPackageSignaturesCompat(Landroid/content/pm/PackageManager;Ljava/lang/String;)[Landroid/content/pm/Signature;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 311
    array-length p1, p0

    if-nez p1, :cond_2

    goto :goto_1

    .line 314
    :cond_2
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    .line 315
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, p0, v3

    if-eqz v4, :cond_3

    .line 316
    invoke-virtual {v4}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v4

    invoke-static {v1, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    :cond_4
    :goto_1
    return v0
.end method

.method private static isSignatureEntry(Ljava/lang/String;)Z
    .locals 2

    .line 1832
    const-string v0, "META-INF/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1833
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1834
    const-string v0, "META-INF/MANIFEST.MF"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".SF"

    .line 1835
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".RSA"

    .line 1836
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".DSA"

    .line 1837
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".EC"

    .line 1838
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isSplitBundleFile(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 640
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 641
    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 642
    :try_start_1
    const-string p0, "AndroidManifest.xml"

    invoke-virtual {v1, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    .line 650
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v0

    .line 643
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    .line 644
    :cond_2
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 645
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/zip/ZipEntry;

    .line 646
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    .line 650
    :try_start_4
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    .line 641
    :goto_0
    :try_start_5
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    :cond_4
    :goto_2
    return v0
.end method

.method public static listBuiltApks(Landroid/content/Context;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 238
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getOutputDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    .line 239
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 240
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_2

    .line 242
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 243
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 244
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, ".apks"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 245
    :cond_0
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 249
    :cond_2
    new-instance p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;-><init>()V

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static loadDefaultSignerCreds([B)Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1624
    const-string v0, "PKCS12"

    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v0

    const/4 v1, 0x7

    .line 1625
    new-array v1, v1, [C

    fill-array-data v1, :array_0

    .line 1627
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1629
    :try_start_0
    invoke-virtual {v0, v2, v1}, Ljava/security/KeyStore;->load(Ljava/io/InputStream;[C)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1631
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 1633
    new-instance p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;

    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V

    .line 1634
    const-string v2, "iosglass"

    invoke-virtual {v0, v2, v1}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v1

    check-cast v1, Ljava/security/PrivateKey;

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->key:Ljava/security/PrivateKey;

    .line 1635
    invoke-virtual {v0, v2}, Ljava/security/KeyStore;->getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    move-result-object v0

    .line 1636
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->certs:Ljava/util/List;

    .line 1637
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    iget-object v4, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->certs:Ljava/util/List;

    check-cast v3, Ljava/security/cert/X509Certificate;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object p0

    :catchall_0
    move-exception p0

    .line 1631
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 1632
    throw p0

    :array_0
    .array-data 2
        0x61s
        0x6es
        0x64s
        0x72s
        0x6fs
        0x69s
        0x64s
    .end array-data
.end method

.method private static matchesAt([BI[B)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 1539
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_1

    add-int v2, p1, v1

    .line 1540
    aget-byte v2, p0, v2

    aget-byte v3, p2, v1

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static parseFirstCertFromSigners([BII)[B
    .locals 3

    const/16 v0, 0x14

    const/4 v1, 0x0

    if-lt p2, v0, :cond_7

    add-int v0, p1, p2

    .line 1995
    array-length v2, p0

    if-le v0, v2, :cond_0

    goto/16 :goto_0

    .line 1996
    :cond_0
    invoke-static {p0, p1, p2}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object p1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 1997
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    const/16 p2, 0xc

    if-lt p1, p2, :cond_7

    .line 1998
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p2

    if-ge p2, p1, :cond_1

    goto :goto_0

    .line 1999
    :cond_1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    const/16 p2, 0x8

    if-lt p1, p2, :cond_7

    .line 2000
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    if-ge v0, p1, :cond_2

    goto :goto_0

    .line 2001
    :cond_2
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    if-lt p1, p2, :cond_7

    .line 2002
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p2

    if-ge p2, p1, :cond_3

    goto :goto_0

    .line 2003
    :cond_3
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    if-ltz p1, :cond_7

    .line 2004
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p2

    add-int/lit8 v0, p1, 0x8

    if-ge p2, v0, :cond_4

    goto :goto_0

    .line 2005
    :cond_4
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result p2

    add-int/2addr p2, p1

    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p1

    check-cast p1, Ljava/nio/ByteBuffer;

    .line 2006
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    const/4 p2, 0x4

    if-lt p1, p2, :cond_7

    .line 2007
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p2

    if-ge p2, p1, :cond_5

    goto :goto_0

    .line 2008
    :cond_5
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    if-lez p1, :cond_7

    .line 2009
    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p2

    if-ge p2, p1, :cond_6

    goto :goto_0

    .line 2010
    :cond_6
    new-array p1, p1, [B

    .line 2011
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p1

    :cond_7
    :goto_0
    return-object v1
.end method

.method public static patchAndBuild(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 997
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mahaan_signer.p12"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    .line 998
    iget-object v0, p3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 999
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mahaan_hook.dex"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v0

    :goto_0
    move-object v3, v0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 1000
    new-array v0, v0, [B

    goto :goto_0

    .line 1001
    :goto_1
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuild(Ljava/io/File;[B[BLjava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    return-void
.end method

.method public static patchAndBuild(Ljava/io/File;[B[BLjava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    .line 1007
    invoke-static/range {v0 .. v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuildInternal(Ljava/io/File;[B[BLjava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    return-void
.end method

.method public static patchAndBuildBundle(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p2

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    .line 826
    const-string v8, "base.apk"

    if-eqz v0, :cond_11

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v11, p3

    move-object v12, v7

    goto/16 :goto_e

    .line 830
    :cond_0
    iget-object v1, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepOnlyAbi:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 831
    iget-object v1, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepOnlyAbi:Ljava/lang/String;

    :goto_0
    move-object v9, v1

    goto :goto_1

    :cond_1
    iget-boolean v1, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepArm64Only:Z

    if-eqz v1, :cond_2

    const-string v1, "arm64-v8a"

    goto :goto_0

    :cond_2
    const-string v1, ""

    goto :goto_0

    .line 832
    :goto_1
    iget-boolean v1, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->mergeSplitsToUniversalApk:Z

    const-string v2, "mahaan_hook.dex"

    const-string v3, "mahaan_signer.p12"

    const/4 v10, 0x0

    if-eqz v1, :cond_6

    invoke-static {v0, v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->canMergeSplitBundleToSingleApk(Ljava/util/List;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 833
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 834
    iget-object v3, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 835
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    goto :goto_2

    .line 836
    :cond_3
    new-array v2, v10, [B

    .line 837
    :goto_2
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 838
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    if-eqz v3, :cond_4

    .line 839
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->shouldSkipSplitForAbi(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 840
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 843
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Merging "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ABI/lib split(s) into universal .apk..."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v7, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 844
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    move-object/from16 v3, p1

    move-object/from16 v5, p3

    invoke-static/range {v0 .. v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuildInternal(Ljava/io/File;[B[BLjava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    return-void

    :cond_6
    move-object/from16 v11, p3

    move-object v12, v7

    .line 847
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 848
    iget-object v3, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 849
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v2

    :goto_4
    move-object v3, v2

    goto :goto_5

    .line 850
    :cond_7
    new-array v2, v10, [B

    goto :goto_4

    .line 852
    :goto_5
    new-instance v13, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "bundle_work_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v13, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 853
    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v13}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_6

    .line 854
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not create bundle work dir"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 857
    :cond_9
    :goto_6
    :try_start_0
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v13, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 858
    new-instance v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;

    invoke-direct {v7, v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    move-object v2, v1

    .line 874
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    move-object/from16 v4, p1

    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuild(Ljava/io/File;[B[BLjava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    .line 876
    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->loadDefaultSignerCreds([B)Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;

    move-result-object v1

    .line 878
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 879
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    move v4, v10

    :goto_7
    if-ge v4, v3, :cond_f

    if-eqz v12, :cond_b

    .line 881
    invoke-interface {v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->isCancelled()Z

    move-result v14

    if-nez v14, :cond_a

    goto :goto_8

    .line 882
    :cond_a
    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "Build cancelled by user"

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    goto/16 :goto_d

    .line 884
    :cond_b
    :goto_8
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/io/File;

    if-eqz v14, :cond_e

    .line 885
    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v15

    if-nez v15, :cond_c

    goto :goto_9

    .line 886
    :cond_c
    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->shouldSkipSplitForAbi(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_d

    .line 887
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Skipping unused ABI split: "

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v12, v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    goto :goto_9

    .line 890
    :cond_d
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Signing split "

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v4, 0x1

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ": "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v12, v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 891
    new-instance v7, Ljava/io/File;

    invoke-virtual {v14}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->sanitizeBundleMemberName(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v7, v13, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 892
    invoke-static {v1, v14, v7, v13, v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->repackAndSignSplit(Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;)V

    .line 893
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    mul-int/lit8 v10, v10, 0x14

    const/4 v7, 0x1

    .line 894
    invoke-static {v7, v3}, Ljava/lang/Math;->max(II)I

    move-result v7

    div-int/2addr v10, v7

    add-int/lit8 v10, v10, 0x46

    invoke-interface {v12, v10}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    :cond_e
    :goto_9
    add-int/lit8 v4, v4, 0x1

    const/4 v10, 0x0

    goto/16 :goto_7

    .line 897
    :cond_f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Packaging signed bundle ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v7, 0x1

    add-int/2addr v1, v7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " APKs)..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 898
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v7, 0x1

    .line 899
    :try_start_1
    invoke-virtual {v1, v7}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    .line 900
    invoke-static {v1, v8, v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->writeFileIntoBundleZip(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V

    .line 901
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v10, 0x0

    :goto_a
    if-ge v10, v0, :cond_10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v10, v10, 0x1

    check-cast v3, Ljava/io/File;

    .line 902
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->writeFileIntoBundleZip(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object v2, v0

    goto :goto_b

    .line 904
    :cond_10
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V

    const/16 v0, 0x64

    .line 905
    invoke-interface {v12, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    .line 906
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bundle ready: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "%.1f"

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-float v2, v2

    const/high16 v3, 0x49800000    # 1048576.0f

    div-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " MB)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v12, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 908
    invoke-static {v13}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteRecursive(Ljava/io/File;)V

    return-void

    .line 898
    :goto_b
    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_c

    :catchall_2
    move-exception v0

    :try_start_4
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_c
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 908
    :goto_d
    invoke-static {v13}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteRecursive(Ljava/io/File;)V

    .line 909
    throw v0

    :cond_11
    move-object/from16 v11, p3

    move-object v12, v7

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    .line 827
    :goto_e
    invoke-static {v0, v3, v11, v6, v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuild(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V

    return-void
.end method

.method private static patchAndBuildInternal(Ljava/io/File;[B[BLjava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
    .locals 45
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "[B[B",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v9, p3

    move-object/from16 v8, p6

    move-object/from16 v1, p7

    .line 1013
    const-string v0, "res/mipmap-"

    const-string v10, "AndroidManifest.xml"

    const-string v2, "Opening source APK: "

    new-instance v11, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "patch_work_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p0

    invoke-direct {v11, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1014
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 1015
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Could not create temp dir"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1017
    :cond_1
    :goto_0
    new-instance v12, Ljava/io/File;

    const-string v3, "aligned.apk"

    invoke-direct {v12, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x5

    .line 1021
    :try_start_0
    invoke-interface {v1, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    .line 1022
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1024
    invoke-static/range {p1 .. p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->loadDefaultSignerCreds([B)Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;

    move-result-object v14

    .line 1029
    const-string v2, "Lcom/mahaan/hook/MahaanHook;"

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 1030
    const-string v2, "MAHAAN_HOOK_V12"

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    .line 1032
    new-instance v15, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v15, v9, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1033
    invoke-static {v15}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readRawZipDirectory(Ljava/io/RandomAccessFile;)Ljava/util/Map;

    move-result-object v16

    .line 1035
    iget-object v2, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepOnlyAbi:Ljava/lang/String;

    if-eqz v2, :cond_2

    .line 1036
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object/from16 v25, v11

    const/4 v13, 0x0

    goto/16 :goto_5a

    :cond_2
    :goto_1
    iget-boolean v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepArm64Only:Z

    if-eqz v3, :cond_3

    .line 1037
    const-string v2, "arm64-v8a"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1040
    :cond_3
    const-string v3, ".so"

    const-string v4, "/"

    const/16 p1, 0x1

    const-string v13, "lib/"

    if-eqz v2, :cond_5

    :try_start_1
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-nez v17, :cond_5

    .line 1041
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1042
    invoke-interface/range {v16 .. v16}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_2
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_5

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v5

    move-object/from16 v5, v19

    check-cast v5, Ljava/lang/String;

    .line 1043
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_4

    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_4

    if-eqz v2, :cond_6

    move/from16 v18, p1

    goto :goto_3

    :cond_4
    move-object/from16 v5, v20

    goto :goto_2

    :cond_5
    move-object/from16 v20, v5

    :cond_6
    const/16 v18, 0x0

    .line 1050
    :goto_3
    const-string v5, ""

    if-eqz v18, :cond_7

    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_7
    move-object v2, v5

    .line 1051
    :goto_4
    iget v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconTintColor:I

    if-nez v6, :cond_a

    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeText:Ljava/lang/String;

    if-eqz v6, :cond_8

    .line 1052
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_a

    :cond_8
    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->customIconPng:[B

    if-eqz v6, :cond_9

    array-length v6, v6

    if-lez v6, :cond_9

    goto :goto_5

    :cond_9
    const/16 v19, 0x0

    goto :goto_6

    :cond_a
    :goto_5
    move/from16 v19, p1

    :goto_6
    if-eqz v19, :cond_11

    .line 1057
    invoke-interface/range {v16 .. v16}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/16 v21, 0x0

    const/16 v22, 0x0

    :goto_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_10

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v24, v2

    move-object/from16 v2, v23

    check-cast v2, Ljava/lang/String;

    .line 1058
    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v23

    if-eqz v23, :cond_c

    move-object/from16 v23, v3

    const-string v3, "/ic_launcher.png"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, "/ic_launcher.webp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, "/ic_sharechat_logo.png"

    .line 1059
    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, "/ic_sharechat_logo.webp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    :cond_b
    move/from16 v21, p1

    goto :goto_8

    :cond_c
    move-object/from16 v23, v3

    .line 1062
    :cond_d
    :goto_8
    invoke-virtual {v2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    const-string v3, "/ic_launcher_round.png"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    const-string v3, "/ic_launcher_round.webp"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    :cond_e
    move/from16 v22, p1

    :cond_f
    move-object/from16 v3, v23

    move-object/from16 v2, v24

    goto :goto_7

    :cond_10
    :goto_9
    move-object/from16 v24, v2

    move-object/from16 v23, v3

    goto :goto_a

    :cond_11
    const/16 v21, 0x0

    const/16 v22, 0x0

    goto :goto_9

    :goto_a
    if-eqz v19, :cond_12

    .line 1067
    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->customIconPng:[B

    if-eqz v0, :cond_12

    array-length v2, v0

    if-lez v2, :cond_12

    .line 1068
    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v0, v3, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v17, v0

    :goto_b
    move v0, v3

    goto :goto_c

    :cond_12
    const/4 v3, 0x0

    const/16 v17, 0x0

    goto :goto_b

    .line 1072
    :goto_c
    :try_start_3
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, v9}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 1077
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 1080
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1d

    move-object/from16 v25, v11

    .line 1081
    :try_start_4
    new-instance v11, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;

    invoke-direct {v11, v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;-><init>(Ljava/io/FileOutputStream;)V

    .line 1082
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1c

    move-object/from16 v26, v4

    .line 1085
    :try_start_5
    invoke-virtual {v3, v10}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v4

    move-object/from16 v27, v12

    if-eqz v4, :cond_14

    .line 1087
    const-string v12, "Patching AndroidManifest.xml..."

    invoke-interface {v1, v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1088
    invoke-virtual {v3, v4}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v4

    invoke-static {v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v4

    .line 1089
    invoke-static {v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->inspect([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;

    move-result-object v12

    move-object/from16 v28, v5

    .line 1090
    iget-object v5, v12, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->packageName:Ljava/lang/String;

    .line 1091
    iget v12, v12, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->minSdkVersion:I

    if-lez v12, :cond_13

    :goto_d
    move-object/from16 v29, v5

    goto :goto_e

    :cond_13
    const/16 v12, 0x18

    goto :goto_d

    .line 1094
    :goto_e
    new-instance v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;

    invoke-direct {v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;-><init>()V

    move-object/from16 v30, v6

    .line 1095
    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newPackageName:Ljava/lang/String;

    iput-object v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newPackageName:Ljava/lang/String;

    .line 1096
    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newAppName:Ljava/lang/String;

    iput-object v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newAppName:Ljava/lang/String;

    .line 1097
    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newVersionName:Ljava/lang/String;

    iput-object v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionName:Ljava/lang/String;

    .line 1098
    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newVersionCode:Ljava/lang/Integer;

    iput-object v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionCode:Ljava/lang/Integer;

    .line 1099
    iget-boolean v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->injectQueryAll:Z

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->injectQueryAllPackages:Z

    .line 1100
    iget-boolean v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->forceLargeHeapAndAccel:Z

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceLargeHeapAndAccel:Z

    .line 1101
    iget-boolean v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->enableSplitScreen:Z

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->enableSplitScreen:Z

    .line 1102
    iget-boolean v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    xor-int/lit8 v6, v6, 0x1

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceExtractNativeLibs:Z

    .line 1103
    iget-boolean v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->stripDeepLinks:Z

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->stripDeepLinkVerify:Z

    .line 1104
    iget-boolean v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->rewriteOwnedAuthorities:Z

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->rewriteAllOwnedAuthorities:Z

    .line 1105
    iget-object v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->extraCollisionPrefixes:Ljava/util/Set;

    move-object/from16 v31, v7

    iget-object v7, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->extraCollisionPrefixes:Ljava/util/Set;

    invoke-interface {v6, v7}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1106
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->patch([BLcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;)[B

    move-result-object v4

    move v5, v12

    move-object v12, v4

    move v4, v5

    move-object/from16 v5, v29

    goto :goto_10

    :catchall_1
    move-exception v0

    move-object/from16 v40, v3

    move-object v9, v11

    :goto_f
    move-object/from16 v21, v17

    goto/16 :goto_58

    :cond_14
    move-object/from16 v28, v5

    move-object/from16 v30, v6

    move-object/from16 v31, v7

    const/16 v4, 0x18

    const/4 v12, 0x0

    .line 1109
    :goto_10
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1110
    invoke-interface/range {v16 .. v16}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object/from16 v29, v12

    move/from16 v12, p1

    :goto_11
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v32

    if-eqz v32, :cond_18

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v32

    move/from16 v33, v4

    move-object/from16 v4, v32

    check-cast v4, Ljava/lang/String;

    move-object/from16 v32, v5

    .line 1111
    sget-object v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->DEX_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 1112
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v34

    if-eqz v34, :cond_17

    .line 1113
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v4, p1

    .line 1114
    invoke-virtual {v5, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_16

    .line 1115
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_15

    goto :goto_12

    :cond_15
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_13

    :cond_16
    :goto_12
    const/4 v4, 0x1

    :goto_13
    if-le v4, v12, :cond_17

    move v12, v4

    :cond_17
    move-object/from16 v5, v32

    move/from16 v4, v33

    const/16 p1, 0x1

    goto :goto_11

    :cond_18
    move/from16 v33, v4

    move-object/from16 v32, v5

    .line 1120
    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const-string v5, " (MahaanHook v12)..."

    if-eqz v4, :cond_1a

    :try_start_6
    iget-object v7, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v4, v9, v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->matches(Ljava/io/File;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v4

    if-eqz v4, :cond_1a

    .line 1122
    const-string v4, "Using batch clone DEX cache (fast path)..."

    invoke-interface {v1, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1123
    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iget-object v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->origSigDerHex:Ljava/lang/String;

    if-eqz v6, :cond_19

    move-object/from16 v28, v6

    .line 1124
    :cond_19
    iget-object v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->discoveryTemplate:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-static {v4, v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->copyDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)V

    .line 1125
    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iget-object v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->dexEntries:Ljava/util/Map;

    invoke-interface {v2, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1126
    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iget-boolean v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->alreadyHasMahaanHook:Z

    .line 1127
    iget v7, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->totalTokenHooks:I

    .line 1128
    iget v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->totalOtherHooks:I

    const/16 v9, 0x37

    .line 1129
    invoke-interface {v1, v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    move-object/from16 v0, p2

    move/from16 v34, v9

    move/from16 v38, v12

    move-object/from16 v44, v23

    move-object/from16 v31, v24

    move-object/from16 v35, v30

    move/from16 v43, v33

    const/16 v36, 0xa

    move-object v12, v5

    move-object/from16 v30, v10

    move-object/from16 v33, v13

    move-object/from16 v23, v14

    move-object/from16 v24, v15

    move-object/from16 v13, v26

    move-object/from16 v15, v28

    move-object v14, v2

    move-object v2, v3

    move-object/from16 v28, v11

    move v11, v7

    :goto_14
    move v9, v4

    move v10, v6

    goto/16 :goto_32

    :cond_1a
    const/16 v34, 0x37

    .line 1131
    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v4, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    if-eqz v4, :cond_1c

    .line 1132
    invoke-static {v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->extractPrimarySignerDerHex(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 1133
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v28

    if-nez v28, :cond_1b

    const/16 v36, 0x2

    .line 1134
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v37, v2

    const-string v2, "Captured original signer certificate ("

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " bytes DER)."

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    goto :goto_15

    :cond_1b
    move-object/from16 v37, v2

    const/16 v36, 0x2

    :goto_15
    move-object/from16 v28, v4

    goto :goto_16

    :cond_1c
    move-object/from16 v37, v2

    const/16 v36, 0x2

    .line 1138
    :goto_16
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v38

    const-wide/32 v40, 0x100000

    div-long v38, v38, v40

    .line 1139
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    move/from16 v4, v36

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1140
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v4, 0x1

    if-gt v7, v4, :cond_1d

    const/4 v2, 0x1

    goto :goto_17

    :cond_1d
    const-wide/16 v40, 0x140

    cmp-long v4, v38, v40

    if-gtz v4, :cond_1e

    const/4 v2, 0x2

    goto :goto_17

    :cond_1e
    const/4 v4, 0x3

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1141
    :goto_17
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v7, 0x1

    if-le v4, v7, :cond_1f

    invoke-static {v2}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    goto :goto_18

    :cond_1f
    const/4 v4, 0x0

    .line 1142
    :goto_18
    new-instance v7, Ljava/lang/Object;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    move-object/from16 v36, v5

    .line 1144
    :try_start_7
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v9, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->skipDiscoveryScan:Z

    if-nez v9, :cond_23

    iget-boolean v5, v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v5, :cond_23

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_23

    .line 1145
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Scanning auth classes across "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " DEX files..."

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1146
    new-instance v5, Ljava/util/ArrayList;

    .line 1147
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-direct {v5, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 1148
    iget-object v9, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v9}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->resetDiscoveredDefaults()V

    .line 1149
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    move/from16 v38, v12

    move v12, v0

    :goto_19
    if-ge v12, v9, :cond_21

    invoke-virtual {v6, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v39

    add-int/lit8 v12, v12, 0x1

    move/from16 v40, v9

    move-object/from16 v9, v39

    check-cast v9, Ljava/lang/String;

    move/from16 v39, v12

    .line 1150
    new-instance v12, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;

    invoke-direct {v12, v1, v7, v3, v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$5;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;)V

    if-eqz v4, :cond_20

    .line 1167
    invoke-interface {v4, v12}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :catchall_2
    move-exception v0

    move-object/from16 v40, v3

    :goto_1a
    move-object/from16 v41, v4

    :goto_1b
    move-object v9, v11

    move-object/from16 v21, v17

    goto/16 :goto_57

    :catch_0
    move-exception v0

    move-object/from16 v40, v3

    :goto_1c
    move-object/from16 v41, v4

    :goto_1d
    move-object v9, v11

    move-object/from16 v21, v17

    goto/16 :goto_56

    .line 1169
    :cond_20
    new-instance v9, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;

    invoke-interface {v12}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    invoke-direct {v9, v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1e
    move/from16 v12, v39

    move/from16 v9, v40

    goto :goto_19

    .line 1172
    :cond_21
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v9

    move v12, v0

    :goto_1f
    if-ge v12, v9, :cond_22

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v39

    add-int/lit8 v12, v12, 0x1

    check-cast v39, Ljava/util/concurrent/Future;
    :try_end_7
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    move-object/from16 v40, v3

    .line 1173
    :try_start_8
    iget-object v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-interface/range {v39 .. v39}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v39
    :try_end_8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_8 .. :try_end_8} :catch_2
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    move-object/from16 v41, v4

    :try_start_9
    move-object/from16 v4, v39

    check-cast v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    invoke-virtual {v3, v4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->mergeDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;)V

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    goto :goto_1f

    :catchall_3
    move-exception v0

    goto :goto_1b

    :catch_1
    move-exception v0

    goto :goto_1d

    :catchall_4
    move-exception v0

    goto :goto_1a

    :catch_2
    move-exception v0

    goto :goto_1c

    :cond_22
    move-object/from16 v40, v3

    move-object/from16 v41, v4

    .line 1175
    iget-object v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->finalizeContracts()V

    .line 1176
    iget-object v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    const/4 v4, 0x1

    iput-boolean v4, v3, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->skipDiscoveryScan:Z

    goto :goto_20

    :cond_23
    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move/from16 v38, v12

    .line 1177
    iget-object v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v3, v3, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v3, :cond_24

    .line 1178
    const-string v3, "Using pre-scanned OAuth targets (fast path)..."

    invoke-interface {v1, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1181
    :cond_24
    :goto_20
    iget-object v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v3
    :try_end_9
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    if-eqz v3, :cond_2d

    :try_start_a
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2d

    .line 1182
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Patching "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " DEX file(s) ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_a .. :try_end_a} :catch_5
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    if-eqz v41, :cond_25

    :try_start_b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "x parallel"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_b
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_21

    :cond_25
    :try_start_c
    const-string v2, "single-core"

    :goto_21
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")..."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1183
    new-instance v9, Ljava/util/ArrayList;

    .line 1184
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v9, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1185
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v12

    move v2, v0

    :goto_22
    if-ge v2, v12, :cond_27

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v39, v2, 0x1

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    move v3, v0

    .line 1186
    new-instance v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;
    :try_end_c
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_c .. :try_end_c} :catch_5
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    move-object/from16 v2, v28

    move-object/from16 v28, v11

    move-object v11, v2

    move-object v2, v7

    move/from16 v42, v12

    move-object/from16 v5, v20

    move-object/from16 v44, v23

    move-object/from16 v35, v30

    move-object/from16 v7, v31

    move/from16 v43, v33

    move-object/from16 v12, v36

    move-object/from16 v3, v40

    move-object/from16 v30, v10

    move-object/from16 v33, v13

    move-object/from16 v23, v14

    move-object/from16 v31, v24

    move-object/from16 v13, v26

    move-object/from16 v14, v37

    move-object/from16 v10, v41

    move-object/from16 v26, v6

    move-object/from16 v24, v15

    const/16 v15, 0xa

    move-object/from16 v6, p2

    :try_start_d
    invoke-direct/range {v0 .. v8}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$6;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;Ljava/lang/Object;Ljava/util/zip/ZipFile;Ljava/lang/String;[B[B[BLcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;)V
    :try_end_d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_d .. :try_end_d} :catch_4
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    move-object v4, v3

    move-object v3, v2

    move-object v2, v4

    move-object v4, v0

    move-object v0, v6

    if-eqz v10, :cond_26

    .line 1230
    :try_start_e
    invoke-interface {v10, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :catchall_5
    move-exception v0

    :goto_23
    move-object/from16 v40, v2

    move-object/from16 v41, v10

    :goto_24
    move-object/from16 v21, v17

    move-object/from16 v15, v24

    :goto_25
    move-object/from16 v9, v28

    goto/16 :goto_57

    :catch_3
    move-exception v0

    :goto_26
    move-object/from16 v40, v2

    move-object/from16 v41, v10

    :goto_27
    move-object/from16 v21, v17

    move-object/from16 v15, v24

    :goto_28
    move-object/from16 v9, v28

    goto/16 :goto_56

    .line 1232
    :cond_26
    new-instance v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;

    invoke-interface {v4}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    invoke-direct {v6, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CompletedFuture;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_29
    move-object/from16 v0, v28

    move-object/from16 v28, v11

    move-object v11, v0

    move-object/from16 v40, v2

    move-object/from16 v20, v5

    move-object/from16 v41, v10

    move-object/from16 v36, v12

    move-object/from16 v37, v14

    move-object/from16 v14, v23

    move-object/from16 v15, v24

    move-object/from16 v6, v26

    move-object/from16 v10, v30

    move-object/from16 v24, v31

    move-object/from16 v30, v35

    move/from16 v2, v39

    move/from16 v12, v42

    move-object/from16 v23, v44

    const/4 v0, 0x0

    move-object/from16 v31, v7

    move-object/from16 v26, v13

    move-object/from16 v13, v33

    move/from16 v33, v43

    move-object v7, v3

    goto/16 :goto_22

    :catchall_6
    move-exception v0

    move-object v2, v3

    goto :goto_23

    :catch_4
    move-exception v0

    move-object v2, v3

    goto :goto_26

    :catchall_7
    move-exception v0

    move-object/from16 v28, v11

    move-object/from16 v24, v15

    move-object/from16 v2, v40

    move-object/from16 v10, v41

    move-object/from16 v21, v17

    goto :goto_25

    :catch_5
    move-exception v0

    move-object/from16 v28, v11

    move-object/from16 v24, v15

    move-object/from16 v2, v40

    move-object/from16 v10, v41

    move-object/from16 v21, v17

    goto :goto_28

    :cond_27
    move-object/from16 v0, v28

    move-object/from16 v28, v11

    move-object v11, v0

    move-object/from16 v0, p2

    move-object/from16 v44, v23

    move-object/from16 v31, v24

    move-object/from16 v35, v30

    move/from16 v43, v33

    move-object/from16 v12, v36

    move-object/from16 v2, v40

    move-object/from16 v30, v10

    move-object/from16 v33, v13

    move-object/from16 v23, v14

    move-object/from16 v24, v15

    move-object/from16 v13, v26

    move-object/from16 v14, v37

    move-object/from16 v10, v41

    const/16 v15, 0xa

    move-object/from16 v26, v6

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 1235
    :goto_2a
    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_2c

    move-object/from16 v7, v26

    .line 1236
    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    move/from16 v36, v15

    move-object/from16 v15, v26

    check-cast v15, Ljava/lang/String;

    .line 1237
    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v26

    check-cast v26, Ljava/util/concurrent/Future;

    invoke-interface/range {v26 .. v26}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v26

    move/from16 v37, v3

    move-object/from16 v3, v26

    check-cast v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    .line 1238
    invoke-interface {v14, v15, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v26, v4

    .line 1239
    iget-boolean v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->isStandaloneHook:Z

    if-eqz v4, :cond_29

    .line 1241
    iget-boolean v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->modified:Z

    if-eqz v4, :cond_28

    iget v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->tokenHooks:I

    if-nez v4, :cond_28

    iget v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->otherHooks:I

    if-nez v4, :cond_28

    .line 1242
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v39, v5

    const-string v5, "Updating "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    goto :goto_2b

    :cond_28
    move/from16 v39, v5

    :goto_2b
    const/16 v37, 0x1

    goto :goto_2c

    :cond_29
    move/from16 v39, v5

    .line 1245
    :goto_2c
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->tokenHooks:I

    add-int v5, v26, v4

    move/from16 v40, v4

    .line 1246
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->otherHooks:I

    add-int v26, v39, v4

    move/from16 v41, v4

    .line 1247
    iget-boolean v4, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->modified:Z

    if-eqz v4, :cond_2a

    if-gtz v40, :cond_2b

    if-lez v41, :cond_2a

    goto :goto_2d

    :cond_2a
    move/from16 v40, v5

    goto :goto_2e

    .line 1248
    :cond_2b
    :goto_2d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v40, v5

    const-string v5, "Patched "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " (token="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->tokenHooks:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", extra="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->otherHooks:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    :goto_2e
    add-int/lit8 v6, v6, 0x1

    mul-int/lit8 v3, v6, 0x2d

    .line 1250
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    div-int/2addr v3, v4

    add-int/lit8 v3, v3, 0xa

    invoke-interface {v1, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    move/from16 v5, v26

    move/from16 v15, v36

    move/from16 v3, v37

    move/from16 v4, v40

    move-object/from16 v26, v7

    goto/16 :goto_2a

    :cond_2c
    move/from16 v37, v3

    move/from16 v26, v4

    move/from16 v39, v5

    move/from16 v36, v15

    move/from16 v3, v26

    move/from16 v6, v37

    move/from16 v4, v39

    goto :goto_2f

    :cond_2d
    move-object/from16 v0, v28

    move-object/from16 v28, v11

    move-object v11, v0

    move-object/from16 v0, p2

    move-object/from16 v44, v23

    move-object/from16 v31, v24

    move-object/from16 v35, v30

    move/from16 v43, v33

    move-object/from16 v12, v36

    move-object/from16 v2, v40

    const/16 v36, 0xa

    move-object/from16 v30, v10

    move-object/from16 v33, v13

    move-object/from16 v23, v14

    move-object/from16 v24, v15

    move-object/from16 v13, v26

    move-object/from16 v14, v37

    move-object/from16 v10, v41

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    .line 1254
    :goto_2f
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;
    :try_end_e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_e} :catch_3
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    if-eqz v5, :cond_2e

    move-object/from16 v41, v10

    .line 1255
    :try_start_f
    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->length()J

    move-result-wide v9

    iput-wide v9, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->srcLength:J

    .line 1256
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    invoke-virtual/range {p3 .. p3}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    iput-wide v9, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->srcLastModified:J

    .line 1257
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iget-object v7, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-static {v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->buildOptionsKey(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->optionsKey:Ljava/lang/String;

    .line 1258
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iput-object v11, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->origSigDerHex:Ljava/lang/String;

    .line 1259
    new-instance v5, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-direct {v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;-><init>()V

    .line 1260
    iget-object v7, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-static {v7, v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->copyDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)V

    .line 1261
    iget-object v7, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iput-object v5, v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->discoveryTemplate:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    .line 1262
    iget-object v5, v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->dexEntries:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->clear()V

    .line 1263
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iget-object v5, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->dexEntries:Ljava/util/Map;

    invoke-interface {v5, v14}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1264
    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    iput-boolean v6, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->alreadyHasMahaanHook:Z

    .line 1265
    iput v3, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->totalTokenHooks:I

    .line 1266
    iput v4, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->totalOtherHooks:I
    :try_end_f
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_f .. :try_end_f} :catch_6
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    goto :goto_30

    :catchall_8
    move-exception v0

    move-object/from16 v40, v2

    goto/16 :goto_24

    :catch_6
    move-exception v0

    move-object/from16 v40, v2

    goto/16 :goto_27

    :cond_2e
    move-object/from16 v41, v10

    :goto_30
    if-eqz v41, :cond_2f

    .line 1273
    :try_start_10
    invoke-interface/range {v41 .. v41}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    goto :goto_31

    :catchall_9
    move-exception v0

    move-object/from16 v40, v2

    move-object/from16 v21, v17

    move-object/from16 v15, v24

    move-object/from16 v9, v28

    goto/16 :goto_58

    :cond_2f
    :goto_31
    move-object v15, v11

    move v11, v3

    goto/16 :goto_14

    .line 1277
    :goto_32
    invoke-interface/range {v16 .. v16}, Ljava/util/Map;->size()I

    move-result v26

    .line 1279
    invoke-interface/range {v16 .. v16}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move-object/from16 v4, v29

    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_33
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    const-string v7, "resources.arsc"

    move/from16 p3, v3

    const-string v3, "assets/mahaan_hook.cfg"

    move/from16 v29, v5

    const-string v5, "Build cancelled by user"

    if-eqz v29, :cond_42

    :try_start_11
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    move/from16 v37, v6

    move-object/from16 v6, v29

    check-cast v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;

    .line 1280
    invoke-interface {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->isCancelled()Z

    move-result v29

    if-nez v29, :cond_41

    const/16 v29, 0x1

    add-int/lit8 v37, v37, 0x1

    .line 1284
    iget-object v5, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->name:Ljava/lang/String;

    .line 1285
    invoke-virtual {v5, v13}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v29

    if-nez v29, :cond_40

    .line 1286
    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSignatureEntry(Ljava/lang/String;)Z

    move-result v29

    if-nez v29, :cond_40

    .line 1287
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_40

    move-object/from16 v3, v35

    .line 1288
    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v29
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_13

    if-nez v29, :cond_30

    move-object/from16 v1, v24

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v40, v2

    move/from16 v29, v10

    move-object/from16 v39, v14

    move-object/from16 v1, v17

    move-object/from16 v14, v30

    move-object/from16 v10, v33

    move/from16 v30, v9

    move/from16 v17, v11

    move-object/from16 v33, v13

    move-object/from16 v9, v28

    move-object/from16 v13, v31

    move-object v11, v3

    :goto_34
    move-object/from16 v31, v4

    :goto_35
    move-object/from16 v28, v12

    move-object/from16 v12, v44

    goto/16 :goto_44

    :cond_30
    if-eqz v18, :cond_32

    move/from16 v29, v10

    move-object/from16 v10, v33

    .line 1291
    :try_start_12
    invoke-virtual {v5, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v33

    if-eqz v33, :cond_31

    move-object/from16 v33, v13

    move-object/from16 v13, v31

    invoke-virtual {v5, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v31

    if-nez v31, :cond_33

    move-object/from16 v1, v24

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v40, v2

    move-object/from16 v31, v4

    move-object/from16 v39, v14

    move-object/from16 v1, v17

    move-object/from16 v14, v30

    move/from16 v30, v9

    move/from16 v17, v11

    move-object/from16 v9, v28

    move-object v11, v3

    goto :goto_35

    :cond_31
    :goto_36
    move-object/from16 v33, v13

    move-object/from16 v13, v31

    goto :goto_37

    :cond_32
    move/from16 v29, v10

    move-object/from16 v10, v33

    goto :goto_36

    :cond_33
    :goto_37
    if-eqz v19, :cond_36

    move-object/from16 v35, v3

    .line 1294
    const-string v3, "res/mipmap-anydpi"

    invoke-virtual {v5, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_37

    const-string v3, ".xml"

    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_37

    if-eqz v21, :cond_35

    .line 1295
    const-string v3, "/ic_launcher.xml"

    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_34

    goto :goto_39

    :cond_34
    :goto_38
    move-object/from16 v1, v24

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v40, v2

    move-object/from16 v31, v4

    move-object/from16 v39, v14

    move-object/from16 v1, v17

    move-object/from16 v14, v30

    move/from16 v30, v9

    move/from16 v17, v11

    move-object/from16 v9, v28

    move-object/from16 v11, v35

    goto :goto_35

    :cond_35
    :goto_39
    if-eqz v22, :cond_37

    const-string v3, "/ic_launcher_round.xml"

    .line 1296
    invoke-virtual {v5, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    if-eqz v3, :cond_37

    goto :goto_38

    :cond_36
    move-object/from16 v35, v3

    .line 1301
    :cond_37
    :try_start_13
    rem-int/lit8 v3, v37, 0x3c
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_13

    if-nez v3, :cond_38

    if-lez v26, :cond_38

    mul-int/lit8 v3, v37, 0x19

    .line 1302
    :try_start_14
    div-int v3, v3, v26

    add-int/lit8 v3, v3, 0x37

    invoke-interface {v1, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    :cond_38
    move-object/from16 v3, v30

    .line 1305
    :try_start_15
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v30
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_13

    if-eqz v30, :cond_39

    if-eqz v4, :cond_39

    move/from16 v30, v9

    move-object/from16 v9, v28

    const/4 v1, 0x0

    .line 1306
    :try_start_16
    invoke-virtual {v9, v5, v4, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    move-object/from16 v1, v24

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v40, v2

    move-object/from16 v28, v12

    move-object/from16 v39, v14

    move-object/from16 v1, v17

    move-object/from16 v12, v44

    const/4 v4, 0x0

    move-object v14, v3

    move/from16 v17, v11

    move-object/from16 v11, v35

    move/from16 v3, p3

    goto/16 :goto_42

    :catchall_a
    move-exception v0

    move-object/from16 v40, v2

    move-object/from16 v21, v17

    move-object/from16 v15, v24

    goto/16 :goto_58

    :cond_39
    move/from16 v30, v9

    move-object/from16 v9, v28

    .line 1308
    :try_start_17
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_12

    if-eqz v1, :cond_3b

    .line 1309
    :try_start_18
    iget v1, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->method:I
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_c

    if-nez v1, :cond_3a

    move-object/from16 v1, v24

    .line 1310
    :try_start_19
    invoke-virtual {v9, v5, v6, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V

    :goto_3a
    move-object/from16 v40, v2

    move-object/from16 v31, v4

    move-object/from16 v28, v12

    move-object/from16 v39, v14

    move-object/from16 v24, v15

    move-object/from16 v12, v44

    move-object v15, v1

    move-object v14, v3

    :goto_3b
    move-object/from16 v1, v17

    move/from16 v17, v11

    move-object/from16 v11, v35

    goto/16 :goto_41

    :catchall_b
    move-exception v0

    :goto_3c
    move-object v15, v1

    move-object/from16 v40, v2

    goto/16 :goto_f

    :cond_3a
    move-object/from16 v1, v24

    .line 1312
    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v6

    invoke-static {v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v6

    const/4 v7, 0x1

    .line 1313
    invoke-virtual {v9, v5, v6, v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    goto :goto_3a

    :catchall_c
    move-exception v0

    move-object/from16 v1, v24

    goto :goto_3c

    :cond_3b
    move-object/from16 v1, v24

    .line 1315
    :try_start_1a
    sget-object v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->DEX_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v7, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    if-eqz v7, :cond_3c

    .line 1316
    :try_start_1b
    invoke-virtual {v14, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;

    invoke-static {v5, v6, v1, v9, v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->applyPatchedDexEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;)V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_b

    goto :goto_3a

    :cond_3c
    move-object/from16 v7, v44

    .line 1317
    :try_start_1c
    invoke-virtual {v5, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v24
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_11

    if-eqz v24, :cond_3e

    move-object/from16 v24, v3

    .line 1318
    :try_start_1d
    iget-boolean v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    if-eqz v3, :cond_3d

    iget v3, v6, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->method:I

    if-eqz v3, :cond_3d

    .line 1319
    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3

    const/4 v6, 0x1

    .line 1320
    invoke-virtual {v9, v5, v3, v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V

    :goto_3d
    move-object/from16 v40, v2

    move-object/from16 v31, v4

    move-object/from16 v28, v12

    move-object/from16 v39, v14

    move-object/from16 v14, v24

    move-object v12, v7

    move-object/from16 v24, v15

    move-object v15, v1

    goto :goto_3b

    .line 1322
    :cond_3d
    invoke-virtual {v9, v5, v6, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_b

    goto :goto_3d

    :cond_3e
    move-object/from16 v24, v3

    if-eqz v19, :cond_3f

    .line 1324
    :try_start_1e
    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->isLauncherBitmapEntry(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3f

    .line 1325
    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v3
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    move-object/from16 v40, v2

    move-object v2, v3

    .line 1326
    :try_start_1f
    iget v3, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconTintColor:I

    move-object v6, v4

    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeText:Ljava/lang/String;
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_10

    move-object/from16 v28, v1

    move-object v1, v5

    :try_start_20
    iget v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeColor:I

    move-object/from16 v31, v6

    iget v6, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeShape:I
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_f

    move-object/from16 v39, v14

    move-object/from16 v14, v24

    move-object/from16 v24, v15

    move-object/from16 v15, v28

    move-object/from16 v28, v12

    move-object v12, v7

    move-object/from16 v7, v17

    move/from16 v17, v11

    move-object/from16 v11, v35

    :try_start_21
    invoke-static/range {v1 .. v7}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->restyleEntry(Ljava/lang/String;[BILjava/lang/String;IILandroid/graphics/Bitmap;)[B

    move-result-object v2
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_e

    move-object v3, v1

    move-object v1, v7

    const/4 v4, 0x0

    .line 1329
    :try_start_22
    invoke-virtual {v9, v3, v2, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V

    add-int/lit8 v3, p3, 0x1

    :goto_3e
    move-object/from16 v4, v31

    goto :goto_42

    :catchall_d
    move-exception v0

    :goto_3f
    move-object/from16 v21, v1

    goto/16 :goto_58

    :catchall_e
    move-exception v0

    move-object v1, v7

    goto :goto_3f

    :catchall_f
    move-exception v0

    move-object/from16 v1, v17

    move-object/from16 v15, v28

    goto :goto_3f

    :catchall_10
    move-exception v0

    move-object v15, v1

    :goto_40
    move-object/from16 v1, v17

    goto :goto_3f

    :catchall_11
    move-exception v0

    move-object v15, v1

    move-object/from16 v40, v2

    goto :goto_40

    :cond_3f
    move-object/from16 v40, v2

    move-object/from16 v31, v4

    move-object v3, v5

    move-object/from16 v28, v12

    move-object/from16 v39, v14

    move-object/from16 v14, v24

    move-object v12, v7

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v1, v17

    move/from16 v17, v11

    move-object/from16 v11, v35

    .line 1332
    invoke-virtual {v9, v3, v6, v15}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V

    :goto_41
    move/from16 v3, p3

    goto :goto_3e

    :goto_42
    move-object/from16 v2, v24

    move-object/from16 v24, v15

    move-object v15, v2

    move-object/from16 v35, v11

    move-object/from16 v44, v12

    move-object/from16 v31, v13

    move/from16 v11, v17

    move-object/from16 v12, v28

    move-object/from16 v13, v33

    move/from16 v6, v37

    move-object/from16 v2, v40

    move-object/from16 v17, v1

    move-object/from16 v28, v9

    move-object/from16 v33, v10

    move/from16 v10, v29

    move/from16 v9, v30

    move-object/from16 v1, p7

    move-object/from16 v30, v14

    :goto_43
    move-object/from16 v14, v39

    goto/16 :goto_33

    :catchall_12
    move-exception v0

    move-object/from16 v40, v2

    move-object/from16 v1, v17

    move-object/from16 v15, v24

    goto :goto_3f

    :catchall_13
    move-exception v0

    move-object/from16 v40, v2

    move-object/from16 v1, v17

    move-object/from16 v15, v24

    move-object/from16 v9, v28

    goto :goto_3f

    :cond_40
    move-object/from16 v1, v24

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v40, v2

    move/from16 v29, v10

    move-object/from16 v39, v14

    move-object/from16 v1, v17

    move-object/from16 v14, v30

    move-object/from16 v10, v33

    move/from16 v30, v9

    move/from16 v17, v11

    move-object/from16 v33, v13

    move-object/from16 v9, v28

    move-object/from16 v13, v31

    move-object/from16 v11, v35

    goto/16 :goto_34

    :goto_44
    move-object/from16 v2, v24

    move-object/from16 v24, v15

    move-object v15, v2

    move/from16 v3, p3

    move-object/from16 v35, v11

    move-object/from16 v44, v12

    move/from16 v11, v17

    move-object/from16 v12, v28

    move-object/from16 v4, v31

    move/from16 v6, v37

    move-object/from16 v2, v40

    move-object/from16 v17, v1

    move-object/from16 v28, v9

    move-object/from16 v31, v13

    move/from16 v9, v30

    move-object/from16 v13, v33

    move-object/from16 v1, p7

    move-object/from16 v33, v10

    move-object/from16 v30, v14

    move/from16 v10, v29

    goto :goto_43

    :cond_41
    move-object/from16 v40, v2

    move-object/from16 v1, v17

    move-object/from16 v15, v24

    move-object/from16 v9, v28

    .line 1281
    new-instance v0, Ljava/util/concurrent/CancellationException;

    invoke-direct {v0, v5}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_42
    move-object/from16 v1, v24

    move-object/from16 v24, v15

    move-object v15, v1

    move-object/from16 v40, v2

    move/from16 v29, v10

    move-object/from16 v1, v17

    move-object/from16 v14, v30

    move-object/from16 v13, v31

    move-object/from16 v10, v33

    move/from16 v30, v9

    move/from16 v17, v11

    move-object/from16 v9, v28

    move-object/from16 v11, v35

    move-object/from16 v28, v12

    move-object/from16 v12, v44

    if-eqz p4, :cond_4a

    .line 1336
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4a

    .line 1337
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_45
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 1338
    invoke-interface/range {p7 .. p7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->isCancelled()Z

    move-result v6

    if-nez v6, :cond_49

    .line 1341
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, v4}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_d

    .line 1342
    :try_start_23
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    .line 1343
    :goto_46
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v16

    if-eqz v16, :cond_48

    .line 1344
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v16
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_15

    move-object/from16 v21, v1

    :try_start_24
    move-object/from16 v1, v16

    check-cast v1, Ljava/util/zip/ZipEntry;

    move-object/from16 p0, v2

    .line 1345
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1346
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v16

    if-nez v16, :cond_47

    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSignatureEntry(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_47

    .line 1347
    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_47

    .line 1348
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-nez v16, :cond_47

    move-object/from16 p4, v4

    sget-object v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->DEX_NAME:Ljava/util/regex/Pattern;

    .line 1349
    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-eqz v4, :cond_43

    :goto_47
    move-object/from16 v2, p0

    move-object/from16 v4, p4

    :goto_48
    move-object/from16 v1, v21

    goto :goto_46

    :cond_43
    if-eqz v18, :cond_44

    .line 1352
    invoke-virtual {v2, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-virtual {v2, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_44

    goto :goto_47

    :catchall_14
    move-exception v0

    :goto_49
    move-object v1, v0

    goto :goto_4b

    .line 1355
    :cond_44
    invoke-interface {v11, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_45

    goto :goto_47

    .line 1356
    :cond_45
    invoke-virtual {v6, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 1357
    iget-boolean v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    if-eqz v4, :cond_46

    invoke-virtual {v2, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_46

    const/4 v4, 0x1

    goto :goto_4a

    :cond_46
    const/4 v4, 0x0

    .line 1358
    :goto_4a
    invoke-virtual {v9, v2, v1, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_14

    goto :goto_47

    :cond_47
    move-object/from16 v2, p0

    goto :goto_48

    :catchall_15
    move-exception v0

    move-object/from16 v21, v1

    goto :goto_49

    :cond_48
    move-object/from16 v21, v1

    move-object/from16 p0, v2

    .line 1360
    :try_start_25
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_16

    move-object/from16 v2, p0

    move-object/from16 v1, v21

    goto/16 :goto_45

    :catchall_16
    move-exception v0

    goto/16 :goto_58

    .line 1341
    :goto_4b
    :try_start_26
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->close()V
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_17

    goto :goto_4c

    :catchall_17
    move-exception v0

    :try_start_27
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4c
    throw v1

    :cond_49
    move-object/from16 v21, v1

    .line 1339
    new-instance v0, Ljava/util/concurrent/CancellationException;

    invoke-direct {v0, v5}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4a
    move-object/from16 v21, v1

    .line 1364
    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v1

    if-eqz v1, :cond_53

    if-nez v29, :cond_4b

    if-eqz v0, :cond_4b

    .line 1365
    array-length v1, v0

    if-lez v1, :cond_4b

    .line 1366
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "classes"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    add-int/lit8 v12, v38, 0x1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".dex"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1367
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Injecting "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v12, v28

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v5, p7

    invoke-interface {v5, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 1368
    invoke-virtual {v9, v1, v0, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V

    goto :goto_4d

    :cond_4b
    move-object/from16 v5, p7

    const/4 v4, 0x1

    .line 1371
    :goto_4d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1372
    const-string v1, "patch_token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_16

    const-string v2, "0\n"

    const-string v6, "1\n"

    if-eqz v1, :cond_4c

    move-object v1, v6

    goto :goto_4e

    :cond_4c
    move-object v1, v2

    :goto_4e
    :try_start_28
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1373
    const-string v1, "spoof_android_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    if-eqz v1, :cond_4d

    move-object v1, v6

    goto :goto_4f

    :cond_4d
    move-object v1, v2

    :goto_4f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1374
    const-string v1, "show_pull_toast="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->showPullToast:Z

    if-eqz v1, :cond_4e

    move-object v2, v6

    :cond_4e
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1375
    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->targetClientId:Ljava/lang/String;

    if-eqz v1, :cond_4f

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4f

    .line 1376
    const-string v1, "target_client_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->targetClientId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, v36

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1378
    :cond_4f
    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSeed:Ljava/lang/String;

    if-eqz v1, :cond_50

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_50

    .line 1379
    const-string v1, "spoof_seed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSeed:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1381
    :cond_50
    invoke-virtual/range {v32 .. v32}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_51

    .line 1382
    const-string v1, "orig_pkg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1384
    :cond_51
    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_52

    .line 1385
    const-string v1, "spoof_sig_hex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v11, v24

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1387
    :cond_52
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v9, v3, v0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V

    goto :goto_50

    :cond_53
    move-object/from16 v5, p7

    const/4 v1, 0x0

    const/4 v4, 0x1

    :goto_50
    if-eqz v19, :cond_54

    .line 1391
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Restyled "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " launcher icon asset(s)."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1394
    :cond_54
    invoke-virtual {v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->finish()V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_16

    .line 1396
    :try_start_29
    invoke-virtual {v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->close()V
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_18

    .line 1397
    :catchall_18
    :try_start_2a
    invoke-virtual/range {v40 .. v40}, Ljava/util/zip/ZipFile;->close()V

    .line 1398
    invoke-virtual {v15}, Ljava/io/RandomAccessFile;->close()V

    const/16 v0, 0x55

    .line 1401
    invoke-interface {v5, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    .line 1402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Token hooks: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, v17

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " | Extra hooks: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, v30

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    .line 1403
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->turboSignV2Only:Z

    move/from16 v12, v43

    if-eqz v0, :cond_55

    const/16 v2, 0x18

    if-lt v12, v2, :cond_55

    move v6, v4

    goto :goto_51

    :cond_55
    move v6, v1

    :goto_51
    if-eqz v0, :cond_56

    if-nez v6, :cond_56

    .line 1405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Source minSdk="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " (<24): keeping v1+v2+v3 signing for full compatibility."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    :goto_52
    move-object/from16 v0, p5

    move-object/from16 v2, v23

    move-object/from16 v1, v27

    goto :goto_55

    :catchall_19
    move-exception v0

    :goto_53
    move-object/from16 v13, v21

    goto/16 :goto_5a

    :cond_56
    if-eqz v6, :cond_57

    .line 1407
    const-string v0, "Turbo signing APK (v2 + v3)..."

    goto :goto_54

    :cond_57
    const-string v0, "Signing APK (v1 + v2 + v3)..."

    :goto_54
    invoke-interface {v5, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    goto :goto_52

    .line 1409
    :goto_55
    invoke-static {v2, v1, v0, v6, v12}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->signApk(Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;Ljava/io/File;Ljava/io/File;ZI)V

    const/16 v1, 0x64

    .line 1411
    invoke-interface {v5, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    .line 1412
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ready: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "%.1f"

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-float v0, v3

    const/high16 v3, 0x49800000    # 1048576.0f

    div-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " MB)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_19

    if-eqz v21, :cond_58

    .line 1414
    invoke-virtual/range {v21 .. v21}, Landroid/graphics/Bitmap;->recycle()V

    .line 1415
    :cond_58
    invoke-static/range {v25 .. v25}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteRecursive(Ljava/io/File;)V

    return-void

    .line 1269
    :goto_56
    :try_start_2b
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    .line 1270
    instance-of v1, v0, Ljava/lang/Exception;

    if-eqz v1, :cond_59

    check-cast v0, Ljava/lang/Exception;

    throw v0

    :catchall_1a
    move-exception v0

    goto :goto_57

    .line 1271
    :cond_59
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_1a

    :goto_57
    if-eqz v41, :cond_5a

    .line 1273
    :try_start_2c
    invoke-interface/range {v41 .. v41}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 1274
    :cond_5a
    throw v0
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_16

    .line 1396
    :goto_58
    :try_start_2d
    invoke-virtual {v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->close()V
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_1b

    .line 1397
    :catchall_1b
    :try_start_2e
    invoke-virtual/range {v40 .. v40}, Ljava/util/zip/ZipFile;->close()V

    .line 1398
    invoke-virtual {v15}, Ljava/io/RandomAccessFile;->close()V

    .line 1399
    throw v0
    :try_end_2e
    .catchall {:try_start_2e .. :try_end_2e} :catchall_19

    :catchall_1c
    move-exception v0

    :goto_59
    move-object/from16 v21, v17

    goto/16 :goto_53

    :catchall_1d
    move-exception v0

    move-object/from16 v25, v11

    goto :goto_59

    :goto_5a
    if-eqz v13, :cond_5b

    .line 1414
    invoke-virtual {v13}, Landroid/graphics/Bitmap;->recycle()V

    .line 1415
    :cond_5b
    invoke-static/range {v25 .. v25}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteRecursive(Ljava/io/File;)V

    .line 1416
    throw v0
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1842
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const v1, 0x8000

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/high16 v1, 0x10000

    .line 1843
    new-array v1, v1, [B

    .line 1845
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1846
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1847
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readRawZipDirectory(Ljava/io/RandomAccessFile;)Ljava/util/Map;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 1550
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10015

    sub-long v3, v1, v3

    const-wide/16 v5, 0x0

    .line 1551
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-int v1, v1

    .line 1553
    new-array v2, v1, [B

    .line 1554
    invoke-virtual {v0, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1555
    invoke-virtual {v0, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    add-int/lit8 v1, v1, -0x16

    move v3, v1

    :goto_0
    if-ltz v3, :cond_1

    .line 1559
    aget-byte v4, v2, v3

    const/16 v5, 0x50

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v3, 0x1

    aget-byte v4, v2, v4

    const/16 v5, 0x4b

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v3, 0x2

    aget-byte v4, v2, v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v3, 0x3

    aget-byte v4, v2, v4

    const/4 v5, 0x6

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v3, 0x14

    .line 1560
    aget-byte v4, v2, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v3, 0x15

    aget-byte v5, v2, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    sub-int v5, v1, v3

    if-ne v4, v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_1
    const/4 v3, -0x1

    :goto_1
    if-ltz v3, :cond_4

    .line 1569
    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    add-int/lit8 v3, v3, 0xa

    .line 1570
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v3

    check-cast v3, Ljava/nio/ByteBuffer;

    .line 1571
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    .line 1572
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 1573
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    int-to-long v6, v1

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    .line 1575
    new-array v1, v5, [B

    .line 1576
    invoke-virtual {v0, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1577
    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1578
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1580
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v2, 0x0

    :goto_2
    if-ge v2, v3, :cond_3

    .line 1581
    invoke-virtual {v0}, Ljava/nio/Buffer;->remaining()I

    move-result v5

    const/16 v6, 0x2e

    if-lt v5, v6, :cond_3

    .line 1582
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    const v6, 0x2014b50

    if-eq v5, v6, :cond_2

    goto/16 :goto_3

    .line 1584
    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1585
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1586
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1587
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    and-int/2addr v5, v4

    .line 1588
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1589
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1590
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    int-to-long v6, v6

    and-long/2addr v6, v8

    .line 1591
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v10

    int-to-long v10, v10

    and-long/2addr v10, v8

    .line 1592
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v12

    int-to-long v12, v12

    and-long/2addr v12, v8

    .line 1593
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v14

    and-int/2addr v14, v4

    .line 1594
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v15

    and-int/2addr v15, v4

    .line 1595
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v16

    and-int v16, v16, v4

    .line 1596
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1597
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1598
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 1599
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    move-wide/from16 v17, v8

    int-to-long v8, v4

    and-long v8, v8, v17

    .line 1601
    new-array v4, v14, [B

    .line 1602
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1603
    invoke-virtual {v0}, Ljava/nio/Buffer;->position()I

    move-result v14

    add-int/2addr v14, v15

    add-int v14, v14, v16

    invoke-virtual {v0, v14}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v14

    check-cast v14, Ljava/nio/ByteBuffer;

    .line 1605
    new-instance v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;

    const/4 v15, 0x0

    invoke-direct {v14, v15}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V

    .line 1606
    new-instance v15, Ljava/lang/String;

    move-object/from16 p0, v0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v15, v4, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v15, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->name:Ljava/lang/String;

    .line 1607
    iput v5, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->method:I

    .line 1608
    iput-wide v6, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->crc:J

    .line 1609
    iput-wide v10, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->compSize:J

    .line 1610
    iput-wide v12, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->uncompSize:J

    .line 1611
    iput-wide v8, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->lfhOffset:J

    const-wide/16 v4, -0x1

    .line 1612
    iput-wide v4, v14, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->dataOffset:J

    .line 1613
    invoke-interface {v1, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    const v4, 0xffff

    move-object/from16 v0, p0

    move-wide/from16 v8, v17

    goto/16 :goto_2

    :cond_3
    :goto_3
    return-object v1

    .line 1567
    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "EOCD not found in source APK"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readSignerCertFromSigningBlock(Ljava/io/File;)[B
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1934
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1935
    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10015

    sub-long v3, v1, v3

    const-wide/16 v5, 0x0

    .line 1936
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    sub-long/2addr v1, v3

    long-to-int p0, v1

    .line 1938
    new-array v1, p0, [B

    .line 1939
    invoke-virtual {v0, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1940
    invoke-virtual {v0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    add-int/lit8 p0, p0, -0x16

    move v2, p0

    :goto_0
    const/16 v3, 0x8

    if-ltz v2, :cond_1

    .line 1944
    aget-byte v4, v1, v2

    const/16 v5, 0x50

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v2, 0x1

    aget-byte v4, v1, v4

    const/16 v5, 0x4b

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v2, 0x2

    aget-byte v4, v1, v4

    const/4 v5, 0x5

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v2, 0x3

    aget-byte v4, v1, v4

    const/4 v5, 0x6

    if-ne v4, v5, :cond_0

    add-int/lit8 v4, v2, 0x14

    .line 1945
    aget-byte v4, v1, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v5, v2, 0x15

    aget-byte v5, v1, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v3

    or-int/2addr v4, v5

    sub-int v5, p0, v2

    if-ne v4, v5, :cond_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_5

    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_1
    const/4 p0, 0x0

    if-gez v2, :cond_2

    .line 1991
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    .line 1953
    :cond_2
    :try_start_1
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/16 v5, 0x10

    add-int/2addr v2, v5

    .line 1954
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long v1, v1

    const-wide v6, 0xffffffffL

    and-long/2addr v1, v6

    const-wide/16 v6, 0x20

    cmp-long v6, v1, v6

    if-gez v6, :cond_3

    .line 1991
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    :cond_3
    const/16 v6, 0x18

    .line 1957
    :try_start_2
    new-array v7, v6, [B

    const-wide/16 v8, 0x18

    sub-long v10, v1, v8

    .line 1958
    invoke-virtual {v0, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1959
    invoke-virtual {v0, v7}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1960
    new-instance v10, Ljava/lang/String;

    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v10, v7, v3, v5, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const-string v5, "APK Sig Block 42"

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v5, :cond_4

    .line 1991
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    .line 1963
    :cond_4
    :try_start_3
    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Ljava/nio/ByteBuffer;->getLong(I)J

    move-result-wide v10

    cmp-long v5, v10, v8

    if-ltz v5, :cond_b

    const-wide/16 v7, 0x8

    sub-long/2addr v1, v7

    cmp-long v5, v10, v1

    if-gtz v5, :cond_b

    const-wide/32 v12, 0x400000

    cmp-long v5, v10, v12

    if-lez v5, :cond_5

    goto :goto_4

    :cond_5
    sub-long/2addr v1, v10

    add-long/2addr v10, v7

    long-to-int v5, v10

    .line 1968
    new-array v7, v5, [B

    .line 1969
    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1970
    invoke-virtual {v0, v7}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1971
    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1972
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    sub-int/2addr v5, v6

    .line 1975
    :goto_2
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v2

    add-int/lit8 v2, v2, 0xc

    if-gt v2, v5, :cond_a

    .line 1976
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getLong()J

    move-result-wide v2

    const-wide/16 v8, 0x4

    cmp-long v4, v2, v8

    if-ltz v4, :cond_a

    .line 1977
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v4

    int-to-long v10, v4

    add-long/2addr v10, v2

    int-to-long v12, v5

    cmp-long v4, v10, v12

    if-lez v4, :cond_6

    goto :goto_3

    .line 1978
    :cond_6
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    sub-long/2addr v2, v8

    long-to-int v2, v2

    .line 1980
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v3

    const v6, 0x7109871a

    const v8, -0xfac9740

    if-eq v4, v6, :cond_7

    if-ne v4, v8, :cond_9

    .line 1982
    :cond_7
    invoke-static {v7, v3, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->parseFirstCertFromSigners([BII)[B

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_9

    if-ne v4, v8, :cond_8

    .line 1991
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object v6

    :cond_8
    move-object p0, v6

    :cond_9
    add-int/2addr v3, v2

    .line 1988
    :try_start_4
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 1991
    :cond_a
    :goto_3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    :cond_b
    :goto_4
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    .line 1934
    :goto_5
    :try_start_5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p0
.end method

.method private static repackAndSignSplit(Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 935
    const-string v0, "resources.arsc"

    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "aligned_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 937
    :try_start_0
    new-instance p3, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {p3, p1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 938
    invoke-static {p3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readRawZipDirectory(Ljava/io/RandomAccessFile;)Ljava/util/Map;

    move-result-object v2

    .line 939
    new-instance v3, Ljava/util/zip/ZipFile;

    invoke-direct {v3, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 940
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 942
    :try_start_1
    new-instance v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;

    invoke-direct {v4, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;-><init>(Ljava/io/FileOutputStream;)V

    .line 943
    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;

    .line 944
    iget-object v6, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->name:Ljava/lang/String;

    .line 945
    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    invoke-static {v6}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSignatureEntry(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    .line 946
    :cond_1
    const-string v7, "AndroidManifest.xml"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_2

    .line 947
    invoke-virtual {v3, v6}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v5

    .line 948
    new-instance v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;

    invoke-direct {v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;-><init>()V

    .line 949
    iget-object v9, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newPackageName:Ljava/lang/String;

    iput-object v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newPackageName:Ljava/lang/String;

    .line 950
    iget-object v9, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newVersionName:Ljava/lang/String;

    iput-object v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionName:Ljava/lang/String;

    .line 951
    iget-object v9, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->newVersionCode:Ljava/lang/Integer;

    iput-object v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionCode:Ljava/lang/Integer;

    const/4 v9, 0x0

    .line 952
    iput-boolean v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->injectQueryAllPackages:Z

    .line 953
    iput-boolean v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceLargeHeapAndAccel:Z

    .line 954
    iput-boolean v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->enableSplitScreen:Z

    .line 955
    iget-boolean v10, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    xor-int/2addr v8, v10

    iput-boolean v8, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceExtractNativeLibs:Z

    .line 956
    invoke-static {v5, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->patch([BLcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;)[B

    move-result-object v5

    .line 957
    invoke-virtual {v4, v6, v5, v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 958
    :cond_2
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    const-string v7, ".so"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_1

    .line 968
    :cond_3
    invoke-virtual {v4, v6, v5, p3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V

    goto :goto_0

    .line 959
    :cond_4
    :goto_1
    iget v7, v5, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->method:I

    if-nez v7, :cond_5

    .line 960
    invoke-virtual {v4, v6, v5, p3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V

    goto :goto_0

    .line 961
    :cond_5
    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    iget-boolean v7, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    if-eqz v7, :cond_6

    goto :goto_2

    .line 965
    :cond_6
    invoke-virtual {v4, v6, v5, p3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V

    goto/16 :goto_0

    .line 962
    :cond_7
    :goto_2
    invoke-virtual {v3, v6}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v5

    .line 963
    invoke-virtual {v4, v6, v5, v8}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeEntry(Ljava/lang/String;[BZ)V

    goto/16 :goto_0

    .line 971
    :cond_8
    invoke-virtual {v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->finish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 973
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 974
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    .line 975
    invoke-virtual {p3}, Ljava/io/RandomAccessFile;->close()V

    .line 977
    iget-boolean p1, p4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->turboSignV2Only:Z

    const/16 p3, 0x18

    invoke-static {p0, v1, p2, p1, p3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->signApk(Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;Ljava/io/File;Ljava/io/File;ZI)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 979
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_9

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_9
    return-void

    :catchall_1
    move-exception p0

    goto :goto_4

    .line 973
    :goto_3
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 974
    invoke-virtual {v3}, Ljava/util/zip/ZipFile;->close()V

    .line 975
    invoke-virtual {p3}, Ljava/io/RandomAccessFile;->close()V

    .line 976
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 979
    :goto_4
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 980
    :cond_a
    throw p0
.end method

.method private static sanitizeBundleMemberName(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 926
    const-string v0, "[^A-Za-z0-9._-]"

    const-string v1, "_"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 927
    const-string v0, "base.apk"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ".apk"

    if-eqz v0, :cond_0

    const-string p0, "split_"

    .line 0
    invoke-static {p0, p1, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 928
    :cond_0
    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static scanBufferForClientIds([BILjava/util/Set;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1507
    sget-object v0, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->CLIENT_ID_SUFFIX:[B

    array-length v0, v0

    sub-int/2addr p1, v0

    const/4 v1, 0x0

    :goto_0
    if-gt v1, p1, :cond_5

    .line 1510
    sget-object v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->CLIENT_ID_SUFFIX:[B

    invoke-static {p0, v1, v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->matchesAt([BI[B)Z

    move-result v2

    if-eqz v2, :cond_4

    add-int/lit8 v2, v1, -0x1

    move v3, v2

    :goto_1
    if-ltz v3, :cond_0

    .line 1512
    aget-byte v4, p0, v3

    invoke-static {v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isHashChar(B)Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_0
    if-ltz v3, :cond_3

    .line 1515
    aget-byte v4, p0, v3

    const/16 v5, 0x2d

    if-ne v4, v5, :cond_3

    sub-int/2addr v2, v3

    const/16 v4, 0xa

    if-lt v2, v4, :cond_3

    add-int/lit8 v2, v3, -0x1

    :goto_2
    if-ltz v2, :cond_1

    .line 1518
    aget-byte v5, p0, v2

    const/16 v6, 0x30

    if-lt v5, v6, :cond_1

    const/16 v6, 0x39

    if-gt v5, v6, :cond_1

    add-int/lit8 v2, v2, -0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v5, v2, 0x1

    sub-int v6, v3, v5

    add-int v7, v1, v0

    if-lt v6, v4, :cond_2

    add-int/lit8 v4, v2, 0x3

    if-gt v4, v3, :cond_2

    .line 1524
    aget-byte v3, p0, v5

    add-int/lit8 v2, v2, 0x2

    aget-byte v2, p0, v2

    if-ne v3, v2, :cond_2

    and-int/lit16 v2, v3, 0xff

    sub-int v3, v7, v4

    if-ne v2, v3, :cond_2

    add-int/lit8 v6, v6, -0x2

    move v5, v4

    :cond_2
    const/16 v2, 0x8

    if-lt v6, v2, :cond_3

    const/16 v2, 0x10

    if-gt v6, v2, :cond_3

    .line 1530
    new-instance v2, Ljava/lang/String;

    sub-int/2addr v7, v5

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v5, v7, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {p2, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v2, v0, -0x1

    add-int/2addr v1, v2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method private static scanEntryForClientIds(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/zip/ZipFile;",
            "Ljava/util/zip/ZipEntry;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const v0, 0x1008c

    .line 1482
    new-array v0, v0, [B

    .line 1485
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    move v1, p1

    :goto_0
    const/high16 v2, 0x10000

    .line 1488
    :try_start_1
    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-lez v2, :cond_0

    add-int/2addr v1, v2

    .line 1490
    invoke-static {v0, v1, p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->scanBufferForClientIds([BILjava/util/Set;)V

    const/16 v2, 0x8c

    .line 1491
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v1, v2

    .line 1492
    invoke-static {v0, v1, v0, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v1, v2

    goto :goto_0

    .line 1499
    :cond_0
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    const/4 p0, 0x0

    :catchall_1
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static shouldSkipSplitForAbi(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 913
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    if-nez p0, :cond_0

    goto :goto_1

    .line 914
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/16 v2, 0x2d

    const/16 v3, 0x5f

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 915
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 916
    const-string v1, "x86_64"

    const-string v2, "x86"

    const-string v3, "arm64_v8a"

    const-string v4, "armeabi_v7a"

    const-string v5, "armeabi"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    move v2, v0

    :goto_0
    const/4 v3, 0x5

    if-ge v2, v3, :cond_2

    .line 917
    aget-object v3, v1, v2

    .line 918
    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 919
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0
.end method

.method private static signApk(Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;Ljava/io/File;Ljava/io/File;ZI)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1644
    new-instance v0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->key:Ljava/security/PrivateKey;

    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;->certs:Ljava/util/List;

    const-string v2, "iosglass"

    invoke-direct {v0, v2, v1, p0}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;-><init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;)V

    .line 1645
    invoke-virtual {v0}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->build()Lcom/android/apksig/ApkSigner$SignerConfig;

    move-result-object p0

    const/16 v0, 0x18

    const/4 v1, 0x1

    if-eqz p3, :cond_1

    if-ge p4, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p3, v1

    :goto_1
    if-lez p4, :cond_2

    goto :goto_2

    :cond_2
    move p4, v0

    :goto_2
    const/16 v0, 0x15

    .line 1647
    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 1648
    new-instance v0, Lcom/android/apksig/ApkSigner$Builder;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/apksig/ApkSigner$Builder;-><init>(Ljava/util/List;)V

    .line 1649
    invoke-virtual {v0, p1}, Lcom/android/apksig/ApkSigner$Builder;->setInputApk(Ljava/io/File;)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p0

    .line 1650
    invoke-virtual {p0, p2}, Lcom/android/apksig/ApkSigner$Builder;->setOutputApk(Ljava/io/File;)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p0

    .line 1651
    invoke-virtual {p0, p3}, Lcom/android/apksig/ApkSigner$Builder;->setV1SigningEnabled(Z)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p0

    .line 1652
    invoke-virtual {p0, v1}, Lcom/android/apksig/ApkSigner$Builder;->setV2SigningEnabled(Z)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p0

    .line 1653
    invoke-virtual {p0, v1}, Lcom/android/apksig/ApkSigner$Builder;->setV3SigningEnabled(Z)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p0

    .line 1654
    invoke-virtual {p0, p4}, Lcom/android/apksig/ApkSigner$Builder;->setMinSdkVersion(I)Lcom/android/apksig/ApkSigner$Builder;

    move-result-object p0

    .line 1655
    invoke-virtual {p0}, Lcom/android/apksig/ApkSigner$Builder;->build()Lcom/android/apksig/ApkSigner;

    move-result-object p0

    .line 1656
    invoke-virtual {p0}, Lcom/android/apksig/ApkSigner;->sign()V

    return-void
.end method

.method public static trimOldOutputs(Landroid/content/Context;Ljava/io/File;)V
    .locals 4

    .line 281
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 283
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    if-eqz p1, :cond_0

    .line 284
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x6

    if-ge v0, v2, :cond_1

    goto :goto_1

    .line 291
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static unpackBundle(Ljava/io/File;Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 659
    const-string v0, "_"

    const-string v1, ".apk"

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 660
    :cond_0
    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;

    invoke-direct {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;-><init>()V

    .line 661
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 662
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 663
    :try_start_0
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const/4 v5, 0x0

    move v6, v5

    .line 665
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_7

    .line 666
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 667
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_0

    .line 670
    :cond_2
    new-instance v8, Ljava/io/File;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "[^A-Za-z0-9._-]"

    invoke-virtual {v8, v9, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 671
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "split_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_c

    .line 672
    :cond_3
    :goto_1
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 673
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_4

    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v9, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 674
    :cond_4
    invoke-virtual {v4, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 675
    :try_start_1
    new-instance v8, Ljava/io/FileOutputStream;

    invoke-direct {v8, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const v10, 0x8000

    .line 676
    :try_start_2
    new-array v10, v10, [B

    .line 678
    :goto_2
    invoke-virtual {v7, v10}, Ljava/io/InputStream;->read([B)I

    move-result v11

    if-lez v11, :cond_5

    invoke-virtual {v8, v10, v5, v11}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    goto :goto_3

    .line 679
    :cond_5
    :try_start_3
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    .line 680
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :catchall_2
    move-exception p0

    goto :goto_5

    .line 674
    :goto_3
    :try_start_5
    invoke-virtual {v8}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_5
    if-eqz v7, :cond_6

    :try_start_7
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_6
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 683
    :cond_7
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    .line 684
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_f

    .line 688
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    move p1, v5

    :cond_8
    if-ge p1, p0, :cond_9

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    check-cast v0, Ljava/io/File;

    .line 689
    const-string v1, "base.apk"

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_7

    :cond_9
    const/4 v0, 0x0

    :goto_7
    if-nez v0, :cond_b

    .line 695
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    move p1, v5

    :catchall_5
    :goto_8
    if-ge p1, p0, :cond_b

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 p1, p1, 0x1

    check-cast v1, Ljava/io/File;

    .line 696
    :try_start_9
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 697
    :try_start_a
    const-string v6, "classes.dex"

    invoke-virtual {v4, v6}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    if-eqz v6, :cond_a

    .line 701
    :try_start_b
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    move-object v0, v1

    goto :goto_a

    :catchall_6
    move-object v0, v1

    goto :goto_8

    :cond_a
    :try_start_c
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_8

    :catchall_7
    move-exception v1

    .line 696
    :try_start_d
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception v4

    :try_start_e
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :cond_b
    :goto_a
    if-nez v0, :cond_c

    .line 705
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Ljava/io/File;

    .line 706
    :cond_c
    iput-object v0, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->baseApk:Ljava/io/File;

    .line 707
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p0

    :cond_d
    :goto_b
    if-ge v5, p0, :cond_e

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    add-int/lit8 v5, v5, 0x1

    check-cast p1, Ljava/io/File;

    if-eq p1, v0, :cond_d

    .line 708
    iget-object v1, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->splitApks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_e
    return-object v2

    .line 685
    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "No .apk files found in bundle"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 662
    :goto_c
    :try_start_f
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw p0
.end method

.method public static verifyBuiltApk(Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;
    .locals 12

    .line 714
    const-string v0, ".apk"

    const-string v1, ".verify_base_"

    new-instance v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    invoke-direct {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;-><init>()V

    if-eqz p0, :cond_d

    .line 715
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_d

    :cond_0
    const/4 v3, 0x0

    .line 722
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSplitBundleFile(Ljava/io/File;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_6

    .line 723
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v6, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 724
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 725
    :try_start_2
    const-string v3, "base.apk"

    invoke-virtual {v1, v3}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-nez v3, :cond_2

    .line 727
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v6

    .line 728
    :cond_1
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 729
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 730
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    move-object v3, v7

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_7

    :cond_2
    :goto_0
    if-eqz v3, :cond_5

    .line 737
    invoke-virtual {v1, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 738
    :try_start_3
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const v3, 0x8000

    .line 739
    :try_start_4
    new-array v3, v3, [B

    .line 741
    :goto_1
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v0, v3, v5, v6}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    goto :goto_2

    .line 742
    :cond_3
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move-object p0, v4

    goto :goto_6

    :catchall_2
    move-exception v0

    goto :goto_4

    .line 737
    :goto_2
    :try_start_7
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :goto_4
    if-eqz p0, :cond_4

    :try_start_9
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    :try_start_a
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_5
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 745
    :cond_5
    :goto_6
    :try_start_b
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    move-object v3, v4

    goto :goto_9

    :catchall_5
    move-exception p0

    move-object v3, v4

    goto/16 :goto_c

    .line 724
    :goto_7
    :try_start_c
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v0

    :try_start_d
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    :catchall_7
    move-exception p0

    goto/16 :goto_c

    .line 748
    :cond_6
    :goto_9
    :try_start_e
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 751
    :try_start_f
    const-string v1, "AndroidManifest.xml"

    invoke-virtual {v0, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    .line 752
    const-string v4, "resources.arsc"

    invoke-virtual {v0, v4}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v4

    const/4 v6, 0x1

    if-eqz v1, :cond_7

    if-eqz v4, :cond_7

    move v5, v6

    .line 753
    :cond_7
    iput-boolean v5, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->zipReadable:Z

    if-eqz v1, :cond_8

    .line 755
    invoke-virtual {v0, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->inspect([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;

    move-result-object v1

    .line 756
    iget-object v4, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    xor-int/2addr v4, v6

    iput-boolean v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->manifestValid:Z

    .line 757
    iget-object v4, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->packageName:Ljava/lang/String;

    iput-object v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->packageName:Ljava/lang/String;

    .line 758
    iget-boolean v4, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->hasQueryAllPackages:Z

    iput-boolean v4, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->hasQueryAll:Z

    .line 759
    iget v1, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->minSdkVersion:I

    if-lez v1, :cond_8

    goto :goto_a

    :catchall_8
    move-exception p0

    goto/16 :goto_b

    :cond_8
    const/16 v1, 0x15

    .line 761
    :goto_a
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v4

    .line 762
    const-string v5, "Lcom/mahaan/hook/MahaanHook;"

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    .line 763
    :cond_9
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_a

    .line 764
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/zip/ZipEntry;

    .line 765
    sget-object v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->DEX_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/regex/Matcher;->matches()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v8

    const-wide/32 v10, 0x40000

    cmp-long v8, v8, v10

    if-gez v8, :cond_9

    .line 766
    invoke-virtual {v0, v7}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->readAll(Ljava/io/InputStream;)[B

    move-result-object v7

    .line 767
    invoke-static {v7, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 768
    iput-boolean v6, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->hasHookDex:Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    .line 774
    :cond_a
    :try_start_10
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 777
    new-instance v0, Lcom/android/apksig/ApkVerifier$Builder;

    invoke-direct {v0, p0}, Lcom/android/apksig/ApkVerifier$Builder;-><init>(Ljava/io/File;)V

    const/16 p0, 0x1a

    .line 778
    invoke-static {p0, v1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/apksig/ApkVerifier$Builder;->setMinCheckedPlatformVersion(I)Lcom/android/apksig/ApkVerifier$Builder;

    move-result-object p0

    .line 779
    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier$Builder;->build()Lcom/android/apksig/ApkVerifier;

    move-result-object p0

    .line 780
    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier;->verify()Lcom/android/apksig/ApkVerifier$Result;

    move-result-object p0

    .line 781
    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier$Result;->isVerified()Z

    move-result v0

    iput-boolean v0, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigVerified:Z

    .line 782
    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier$Result;->isVerifiedUsingV2Scheme()Z

    move-result v0

    iput-boolean v0, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV2:Z

    .line 783
    invoke-virtual {p0}, Lcom/android/apksig/ApkVerifier$Result;->isVerifiedUsingV3Scheme()Z

    move-result p0

    iput-boolean p0, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV3:Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    if-eqz v3, :cond_b

    .line 787
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 788
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    return-object v2

    .line 774
    :goto_b
    :try_start_11
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 775
    throw p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 785
    :goto_c
    :try_start_12
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->error:Ljava/lang/String;
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    if-eqz v3, :cond_b

    .line 787
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_b

    .line 788
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_b
    return-object v2

    :catchall_9
    move-exception p0

    if-eqz v3, :cond_c

    .line 787
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 788
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 790
    :cond_c
    throw p0

    .line 716
    :cond_d
    :goto_d
    const-string p0, "APK file missing"

    iput-object p0, v2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->error:Ljava/lang/String;

    return-object v2
.end method

.method private static writeFileIntoBundleZip(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 984
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 985
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/zip/ZipEntry;->setSize(J)V

    .line 986
    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 987
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p2, 0x8000

    .line 988
    :try_start_0
    new-array p2, p2, [B

    .line 990
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, p2, v1, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 991
    :cond_0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 992
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    return-void

    .line 987
    :goto_1
    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
.end method
