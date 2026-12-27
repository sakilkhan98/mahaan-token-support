.class public Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;
.super Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$NotAnOdexFile;
    }
.end annotation


# static fields
.field private static final DEPENDENCY_COUNT_OFFSET:I = 0xc

.field private static final DEPENDENCY_START_OFFSET:I = 0x10


# instance fields
.field private final odexBuf:[B


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B[B)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    .line 54
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;->odexBuf:[B

    return-void
.end method

.method public static fromInputStream(Lcom/android/tools/smali/dexlib2/Opcodes;Ljava/io/InputStream;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyOdexHeader(Ljava/io/InputStream;)V

    .line 87
    invoke-virtual {p1}, Ljava/io/InputStream;->reset()V

    const/16 v0, 0x28

    .line 88
    new-array v1, v0, [B

    .line 89
    invoke-static {p1, v1}, Lcom/android/tools/smali/util/Hex;->readFully(Ljava/io/InputStream;[B)V

    .line 90
    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/OdexHeaderItem;->getDexOffset([B)I

    move-result v2

    if-le v2, v0, :cond_5

    sub-int/2addr v2, v0

    int-to-long v2, v2

    const-wide/16 v4, 0x0

    const/4 v0, 0x0

    move-wide v6, v4

    :goto_0
    cmp-long v8, v6, v2

    if-gez v8, :cond_3

    sub-long v9, v2, v6

    .line 201
    invoke-virtual {p1}, Ljava/io/InputStream;->available()I

    move-result v11

    if-nez v11, :cond_0

    move-wide v11, v4

    goto :goto_1

    :cond_0
    int-to-long v11, v11

    .line 202
    invoke-static {v11, v12, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    invoke-virtual {p1, v11, v12}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v11

    :goto_1
    cmp-long v13, v11, v4

    if-nez v13, :cond_2

    const-wide/16 v11, 0x2000

    .line 174
    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    if-nez v0, :cond_1

    .line 179
    new-array v0, v9, [B

    :cond_1
    const/4 v10, 0x0

    .line 181
    invoke-virtual {p1, v0, v10, v9}, Ljava/io/InputStream;->read([BII)I

    move-result v9

    int-to-long v11, v9

    const-wide/16 v9, -0x1

    cmp-long v9, v11, v9

    if-nez v9, :cond_2

    goto :goto_2

    :cond_2
    add-long/2addr v6, v11

    goto :goto_0

    :cond_3
    :goto_2
    if-ltz v8, :cond_4

    goto :goto_3

    .line 151
    :cond_4
    new-instance p0, Ljava/io/EOFException;

    const-string p1, "reached end of stream after skipping "

    const-string v0, " bytes; "

    .line 0
    invoke-static {p1, v6, v7, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 151
    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " bytes expected"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 95
    :cond_5
    :goto_3
    invoke-static {p1}, Lcom/android/tools/smali/util/Hex;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p1

    .line 97
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;

    invoke-direct {v0, p0, v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B[B)V

    return-object v0
.end method


# virtual methods
.method public getDependencies()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;->odexBuf:[B

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/OdexHeaderItem;->getDexOffset([B)I

    move-result v0

    .line 63
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;->odexBuf:[B

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/OdexHeaderItem;->getDependenciesOffset([B)I

    move-result v1

    sub-int/2addr v1, v0

    .line 65
    new-instance v7, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const/4 v2, 0x0

    invoke-direct {v7, v0, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    add-int/lit8 v0, v1, 0xc

    .line 66
    invoke-virtual {v7, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result v6

    .line 68
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;

    .line 69
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v4

    add-int/lit8 v5, v1, 0x10

    move-object v3, p0

    invoke-direct/range {v2 .. v7}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;IILcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;)V

    return-object v2
.end method

.method public getOdexVersion()I
    .locals 1

    .line 101
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;->odexBuf:[B

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/OdexHeaderItem;->getVersion([BI)I

    move-result p0

    return p0
.end method

.method public supportsOptimizedOpcodes()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
