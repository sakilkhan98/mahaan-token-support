.class public Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;
.super Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;
.source "SourceFile"


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;I)V

    return-void
.end method

.method private getPreheaderFlags()I
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    sget v1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_INSTRUCTIONS_SIZE_AND_PREHEADER_FLAGS_OFFSET:I

    add-int/2addr p0, v1

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    sget v0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAGS_MASK:I

    and-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public getDebugOffset()I
    .locals 5

    .line 114
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    check-cast v0, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;

    .line 116
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->method:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;->methodIndex:I

    div-int/lit8 v1, p0, 0x10

    mul-int/lit8 v1, v1, 0x4

    .line 117
    rem-int/lit8 p0, p0, 0x10

    .line 119
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;->getDebugInfoOffsetsPos()I

    move-result v2

    .line 120
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;->getDebugInfoOffsetsTableOffset()I

    move-result v3

    add-int/2addr v3, v2

    .line 122
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v4

    add-int/2addr v3, v1

    invoke-virtual {v4, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v1

    .line 124
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v3

    add-int/2addr v2, v1

    invoke-virtual {v3, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object v1

    .line 126
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v2

    shl-int/lit8 v2, v2, 0x8

    .line 127
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v3

    add-int/2addr v3, v2

    const/4 v2, 0x1

    shl-int/2addr v2, p0

    and-int/2addr v2, v3

    const/4 v4, 0x0

    if-nez v2, :cond_0

    return v4

    :cond_0
    const v2, 0xffff

    rsub-int/lit8 p0, p0, 0x10

    shr-int p0, v2, p0

    and-int/2addr p0, v3

    .line 133
    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    move-result p0

    .line 134
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedDexFile;->getDebugInfoBase()I

    move-result v0

    :goto_0
    if-ge v4, p0, :cond_1

    .line 136
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readBigUleb128()I

    move-result v2

    add-int/2addr v0, v2

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 138
    :cond_1
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readBigUleb128()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public getInsCount()I
    .locals 4

    .line 44
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v0

    sget v1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_INS_COUNT_SHIFT:I

    shr-int/2addr v0, v1

    and-int/lit8 v0, v0, 0xf

    .line 46
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v1

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INS_COUNT:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    .line 49
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v1

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 52
    :goto_0
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v2

    sget v3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_REGISTER_COUNT:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    .line 55
    :cond_1
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr p0, v1

    invoke-virtual {v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0

    :cond_2
    return v0
.end method

.method public getInstructionsSize()I
    .locals 3

    .line 77
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_INSTRUCTIONS_SIZE_AND_PREHEADER_FLAGS_OFFSET:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v0

    sget v1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_INSTRUCTIONS_SIZE_SHIFT:I

    shr-int/2addr v0, v1

    .line 81
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v1

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 82
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 v2, v2, -0x2

    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v1

    add-int/2addr v1, v0

    .line 83
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 p0, p0, -0x4

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    add-int/2addr v1, p0

    return v1

    :cond_0
    return v0
.end method

.method public getInstructionsStartOffset()I
    .locals 0

    .line 90
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    add-int/lit8 p0, p0, 0x4

    return p0
.end method

.method public getRegisterCount()I
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v0

    sget v1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_REGISTER_COUNT_SHIFT:I

    shr-int/2addr v0, v1

    and-int/lit8 v0, v0, 0xf

    .line 64
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getInsCount()I

    move-result v1

    add-int/2addr v1, v0

    .line 65
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v0

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_REGISTER_COUNT:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_1

    .line 67
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v0

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 70
    :goto_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr p0, v0

    invoke-virtual {v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    add-int/2addr p0, v1

    return p0

    :cond_1
    return v1
.end method

.method public getTriesSize()I
    .locals 4

    .line 100
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result v0

    sget v1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_TRIES_SIZE_SHIFT:I

    shr-int/2addr v0, v1

    and-int/lit8 v0, v0, 0xf

    .line 101
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v1

    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_TRIES_COUNT:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_1

    .line 102
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->bitCount(I)I

    move-result v1

    .line 103
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/CDexBackedMethodImplementation;->getPreheaderFlags()I

    move-result v2

    sget v3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    .line 107
    :cond_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->codeOffset:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr p0, v1

    invoke-virtual {v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0

    :cond_1
    return v0
.end method
