.class public Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;
.super Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BI)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BI)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZ)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZ)V

    return-void
.end method

.method public static isCdex([BI)Z
    .locals 5

    add-int/lit8 v0, p1, 0x4

    .line 60
    array-length v1, p0

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    return v2

    .line 66
    :cond_0
    :try_start_0
    const-string v0, "cdex"

    const-string v1, "US-ASCII"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    aget-byte v1, p0, p1

    aget-byte v3, v0, v2

    if-ne v1, v3, :cond_1

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    const/4 v3, 0x1

    aget-byte v4, v0, v3

    if-ne v1, v4, :cond_1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    if-ne v1, v4, :cond_1

    const/4 v1, 0x3

    add-int/2addr p1, v1

    aget-byte p0, p0, p1

    aget-byte p1, v0, v1

    if-ne p0, p1, :cond_1

    return v3

    :cond_1
    return v2

    :catch_0
    move-exception p0

    .line 68
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return v2
.end method


# virtual methods
.method public createMethodImplementation(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;I)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;
    .locals 0

    .line 111
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;I)V

    return-object p0
.end method

.method public getBaseDataOffset()I
    .locals 1

    .line 93
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x6c

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getDebugInfoBase()I
    .locals 1

    .line 105
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x7c

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getDebugInfoOffsetsPos()I
    .locals 1

    .line 97
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x74

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getDebugInfoOffsetsTableOffset()I
    .locals 1

    .line 101
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x78

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getDefaultOpcodes(I)Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 0

    const/16 p0, 0x1c

    .line 88
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/Opcodes;->forApi(I)Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method

.method public getVersion([BIZ)I
    .locals 0

    if-eqz p3, :cond_0

    .line 79
    invoke-static {p1, p2}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyCdexHeader([BI)I

    move-result p0

    return p0

    .line 81
    :cond_0
    invoke-static {p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->getVersion([BI)I

    move-result p0

    return p0
.end method
