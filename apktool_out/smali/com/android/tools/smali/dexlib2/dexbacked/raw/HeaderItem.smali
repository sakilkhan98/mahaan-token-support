.class public Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BIG_ENDIAN_TAG:I = 0x78563412

.field public static final CHECKSUM_DATA_START_OFFSET:I = 0xc

.field public static final CHECKSUM_OFFSET:I = 0x8

.field public static final CLASS_COUNT_OFFSET:I = 0x60

.field public static final CLASS_START_OFFSET:I = 0x64

.field public static final CONTAINER_SIZE_OFFSET:I = 0x70

.field public static final DATA_SIZE_OFFSET:I = 0x68

.field public static final DATA_START_OFFSET:I = 0x6c

.field public static final ENDIAN_TAG_OFFSET:I = 0x28

.field public static final FIELD_COUNT_OFFSET:I = 0x50

.field public static final FIELD_START_OFFSET:I = 0x54

.field public static final FILE_SIZE_OFFSET:I = 0x20

.field public static final HEADER_OFFSET_OFFSET:I = 0x74

.field public static final HEADER_SIZE_OFFSET:I = 0x24

.field public static final ITEM_SIZE:I = 0x70

.field public static final LITTLE_ENDIAN_TAG:I = 0x12345678

.field public static final MAGIC_SIZE:I = 0x8

.field private static final MAGIC_VALUE:[B

.field public static final MAP_OFFSET:I = 0x34

.field public static final METHOD_COUNT_OFFSET:I = 0x58

.field public static final METHOD_START_OFFSET:I = 0x5c

.field public static final PROTO_COUNT_OFFSET:I = 0x48

.field public static final PROTO_START_OFFSET:I = 0x4c

.field public static final SIGNATURE_DATA_START_OFFSET:I = 0x20

.field public static final SIGNATURE_OFFSET:I = 0xc

.field public static final SIGNATURE_SIZE:I = 0x14

.field public static final STRING_COUNT_OFFSET:I = 0x38

.field public static final STRING_START_OFFSET:I = 0x3c

.field public static final TYPE_COUNT_OFFSET:I = 0x40

.field public static final TYPE_START_OFFSET:I = 0x44


# instance fields
.field private dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    .line 48
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    return-void

    :array_0
    .array-data 1
        0x64t
        0x65t
        0x78t
        0xat
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    return-void
.end method

.method public static synthetic access$000(I)Ljava/lang/String;
    .locals 0

    .line 44
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getEndianText(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getEndian([BI)I
    .locals 1

    .line 324
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([B)V

    add-int/lit8 p1, p1, 0x28

    .line 325
    invoke-virtual {v0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p0

    return p0
.end method

.method private static getEndianText(I)Ljava/lang/String;
    .locals 1

    const v0, 0x12345678

    if-ne p0, v0, :cond_0

    .line 231
    const-string p0, "Little Endian"

    return-object p0

    :cond_0
    const v0, 0x78563412

    if-ne p0, v0, :cond_1

    .line 234
    const-string p0, "Big Endian"

    return-object p0

    .line 236
    :cond_1
    const-string p0, "Invalid"

    return-object p0
.end method

.method public static getMagicForApi(I)[B
    .locals 0

    .line 244
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/VersionMap;->mapApiToDexVersion(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getMagicForDexVersion(I)[B

    move-result-object p0

    return-object p0
.end method

.method public static getMagicForDexVersion(I)[B
    .locals 3

    .line 248
    sget-object v0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    if-ltz p0, :cond_1

    const/16 v1, 0x3e7

    if-gt p0, v1, :cond_1

    const/4 v1, 0x6

    :goto_0
    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    .line 255
    rem-int/lit8 v2, p0, 0xa

    add-int/lit8 v2, v2, 0x30

    int-to-byte v2, v2

    .line 256
    aput-byte v2, v0, v1

    .line 257
    div-int/lit8 p0, p0, 0xa

    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_0
    return-object v0

    .line 251
    :cond_1
    const-string p0, "dexVersion must be within [0, 999]"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getVersion([BI)I
    .locals 2

    if-ltz p1, :cond_1

    .line 301
    array-length v0, p0

    if-gt p1, v0, :cond_1

    array-length v0, p0

    sub-int/2addr v0, p1

    const/16 v1, 0x8

    if-lt v0, v1, :cond_1

    .line 304
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->verifyMagic([BI)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 308
    :cond_0
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getVersionUnchecked([BI)I

    move-result p0

    return p0

    .line 302
    :cond_1
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    const-string p1, "File is too short"

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static getVersionUnchecked([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x4

    .line 312
    aget-byte v0, p0, v0

    add-int/lit8 v0, v0, -0x30

    mul-int/lit8 v0, v0, 0x64

    add-int/lit8 v1, p1, 0x5

    .line 313
    aget-byte v1, p0, v1

    add-int/lit8 v1, v1, -0x30

    mul-int/lit8 v1, v1, 0xa

    add-int/2addr v1, v0

    add-int/lit8 p1, p1, 0x6

    .line 314
    aget-byte p0, p0, p1

    add-int/lit8 p0, p0, -0x30

    add-int/2addr p0, v1

    return p0
.end method

.method public static isSupportedDexVersion(I)Z
    .locals 1

    .line 320
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/VersionMap;->mapDexVersionToApi(I)I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static makeAnnotator(Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)Lcom/android/tools/smali/dexlib2/dexbacked/raw/SectionAnnotator;
    .locals 1

    .line 166
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem$1;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem$1;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)V

    return-object v0
.end method

.method public static verifyMagic([BI)Z
    .locals 4

    const/4 v0, 0x0

    if-ltz p1, :cond_7

    .line 271
    array-length v1, p0

    if-gt p1, v1, :cond_7

    array-length v1, p0

    sub-int/2addr v1, p1

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    goto :goto_3

    :cond_0
    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_2

    add-int v2, p1, v1

    .line 276
    aget-byte v2, p0, v2

    sget-object v3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    aget-byte v3, v3, v1

    if-eq v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v1, 0x7

    if-ge v2, v1, :cond_5

    add-int v1, p1, v2

    .line 281
    aget-byte v1, p0, v1

    const/16 v3, 0x30

    if-lt v1, v3, :cond_4

    const/16 v3, 0x39

    if-le v1, v3, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    return v0

    :cond_5
    add-int/2addr p1, v1

    .line 286
    aget-byte p0, p0, p1

    sget-object p1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->MAGIC_VALUE:[B

    aget-byte p1, p1, v1

    if-eq p0, p1, :cond_6

    return v0

    :cond_6
    const/4 p0, 0x1

    return p0

    :cond_7
    :goto_3
    return v0
.end method


# virtual methods
.method public getChecksum()I
    .locals 1

    .line 101
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getClassCount()I
    .locals 1

    .line 157
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x60

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getClassOffset()I
    .locals 1

    .line 161
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x64

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getFieldCount()I
    .locals 1

    .line 141
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x50

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getFieldOffset()I
    .locals 1

    .line 145
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x54

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getHeaderSize()I
    .locals 1

    .line 113
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x24

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getMapOffset()I
    .locals 1

    .line 109
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x34

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getMethodCount()I
    .locals 1

    .line 149
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x58

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getMethodOffset()I
    .locals 1

    .line 153
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getProtoCount()I
    .locals 1

    .line 133
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x48

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getProtoOffset()I
    .locals 1

    .line 137
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x4c

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getSignature()[B
    .locals 2

    .line 105
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0xc

    const/16 v1, 0x14

    invoke-virtual {p0, v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readByteRange(II)[B

    move-result-object p0

    return-object p0
.end method

.method public getStringCount()I
    .locals 1

    .line 117
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x38

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getStringOffset()I
    .locals 1

    .line 121
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x3c

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getTypeCount()I
    .locals 1

    .line 125
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method

.method public getTypeOffset()I
    .locals 1

    .line 129
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    const/16 v0, 0x44

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p0

    return p0
.end method
