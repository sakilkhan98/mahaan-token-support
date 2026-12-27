.class public Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;,
        Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;,
        Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;
    }
.end annotation


# instance fields
.field private callSiteSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;",
            ">;"
        }
    .end annotation
.end field

.field private final classCount:I

.field private classSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;",
            ">;"
        }
    .end annotation
.end field

.field private final classStartOffset:I

.field private final containerSize:I

.field private final dataBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

.field private final dexBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

.field private final fieldCount:I

.field private fieldSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;",
            ">;"
        }
    .end annotation
.end field

.field private final fieldStartOffset:I

.field private final fileSize:I

.field private final headerOffset:I

.field private hiddenApiRestrictionsOffset:I

.field private final mapOffset:I

.field private final methodCount:I

.field private methodHandleSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;",
            ">;"
        }
    .end annotation
.end field

.field private methodSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;",
            ">;"
        }
    .end annotation
.end field

.field private final methodStartOffset:I

.field private final opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

.field private final protoCount:I

.field private protoSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;",
            ">;"
        }
    .end annotation
.end field

.field private final protoStartOffset:I

.field private final stringCount:I

.field private stringSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final stringStartOffset:I

.field private final typeCount:I

.field private typeSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final typeStartOffset:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;)V
    .locals 1

    .line 245
    iget-object v0, p2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    iget p2, p2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->baseOffset:I

    invoke-direct {p0, p1, v0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BI)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 253
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZ)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BI)V
    .locals 1

    const/4 v0, 0x0

    .line 249
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZ)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZ)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 98
    invoke-direct/range {v0 .. v5}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZI)V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZI)V
    .locals 5

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 92
    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    .line 383
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    .line 421
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$6;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$6;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    .line 457
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$7;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 483
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 509
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$9;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$9;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 536
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$10;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$10;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 563
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$11;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$11;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    .line 594
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$12;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    const/4 v0, 0x0

    if-ltz p3, :cond_c

    .line 106
    array-length v1, p2

    if-gt p3, v1, :cond_c

    if-ltz p5, :cond_b

    .line 110
    array-length v1, p2

    sub-int/2addr v1, p3

    if-lt v1, p5, :cond_b

    .line 117
    new-instance v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-direct {v1, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    iput-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    .line 118
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBaseDataOffset()I

    move-result v3

    add-int/2addr v3, p3

    invoke-direct {v2, p2, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;-><init>([BI)V

    iput-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    add-int v2, p3, p5

    .line 120
    invoke-virtual {p0, p2, v2, p4}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getVersion([BIZ)I

    move-result p4

    if-nez p1, :cond_0

    .line 123
    invoke-virtual {p0, p4}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDefaultOpcodes(I)Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    goto :goto_0

    .line 125
    :cond_0
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    :goto_0
    const/16 p1, 0x29

    if-lt p4, p1, :cond_1

    const/16 v2, 0x78

    goto :goto_1

    :cond_1
    const/16 v2, 0x70

    .line 129
    :goto_1
    array-length v3, p2

    sub-int/2addr v3, p3

    sub-int/2addr v3, p5

    if-lt v3, v2, :cond_a

    add-int/lit8 v3, p5, 0x20

    .line 135
    invoke-virtual {v1, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v3

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fileSize:I

    if-lt v3, v2, :cond_9

    .line 141
    array-length v2, p2

    sub-int/2addr v2, p3

    sub-int/2addr v2, p5

    if-gt v3, v2, :cond_8

    add-int/lit8 v2, p5, 0x38

    .line 146
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringCount:I

    add-int/lit8 v2, p5, 0x3c

    .line 147
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringStartOffset:I

    add-int/lit8 v2, p5, 0x40

    .line 148
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeCount:I

    add-int/lit8 v2, p5, 0x44

    .line 149
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeStartOffset:I

    add-int/lit8 v2, p5, 0x48

    .line 150
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    add-int/lit8 v2, p5, 0x4c

    .line 151
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    add-int/lit8 v2, p5, 0x50

    .line 152
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    add-int/lit8 v2, p5, 0x54

    .line 153
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    add-int/lit8 v2, p5, 0x58

    .line 154
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    add-int/lit8 v2, p5, 0x5c

    .line 155
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    add-int/lit8 v2, p5, 0x60

    .line 156
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    add-int/lit8 v2, p5, 0x64

    .line 157
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    add-int/lit8 v2, p5, 0x34

    .line 158
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v2

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    .line 160
    iput p5, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->headerOffset:I

    if-lt p4, p1, :cond_4

    add-int/lit8 p1, p5, 0x74

    .line 163
    invoke-virtual {v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    add-int/lit8 p4, p5, 0x70

    .line 165
    invoke-virtual {v1, p4}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p4

    iput p4, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->containerSize:I

    add-int v4, p5, v3

    if-lt p4, v4, :cond_3

    .line 172
    array-length v3, p2

    sub-int/2addr v3, p3

    if-gt p4, v3, :cond_2

    goto :goto_2

    .line 175
    :cond_2
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    array-length p1, p2

    sub-int/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 173
    const-string p1, "Invalid container_size %d (exceeds buffer length %d)"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 170
    :cond_3
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 168
    const-string p1, "DEX entry (header_offset: %d, file_size: %d) exceeds container_size %d"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 178
    :cond_4
    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->containerSize:I

    const/4 p1, 0x0

    :goto_2
    if-ne p1, p5, :cond_7

    if-ltz v2, :cond_6

    .line 184
    iget p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->containerSize:I

    add-int/lit8 p1, p1, -0x4

    if-gt v2, p1, :cond_6

    .line 189
    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    add-int/lit8 v2, v2, 0x4

    mul-int/lit8 p1, p1, 0xc

    add-int/2addr p1, v2

    .line 190
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->containerSize:I

    if-gt p1, p0, :cond_5

    return-void

    .line 191
    :cond_5
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile;

    const-string p1, "Map extends beyond container bounds"

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 185
    :cond_6
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid mapOffset %d"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 181
    :cond_7
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile;

    const-string p1, "Unexpected container offset in header"

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 144
    :cond_8
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    array-length p1, p2

    sub-int/2addr p1, p3

    sub-int/2addr p1, p5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 142
    const-string p1, "Invalid file_size %d (exceeds remaining buffer length %d)"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 139
    :cond_9
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 137
    const-string p1, "Invalid file_size %d (smaller than required header size %d)"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 130
    :cond_a
    array-length p0, p2

    sub-int/2addr p0, p3

    sub-int/2addr p0, p5

    .line 132
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 130
    const-string p1, "File is too short to contain a valid dex header (size: %d, required: %d)"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 114
    :cond_b
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    array-length p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 112
    const-string p1, "Invalid header_offset %d for buffer of length %d at offset %d"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0

    .line 108
    :cond_c
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    array-length p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid offset %d for buffer of length %d"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method

.method public static synthetic access$000(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classCount:I

    return p0
.end method

.method public static synthetic access$100(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    return p0
.end method

.method public static synthetic access$1000(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodCount:I

    return p0
.end method

.method public static synthetic access$1100(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodStartOffset:I

    return p0
.end method

.method public static synthetic access$1200(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoCount:I

    return p0
.end method

.method public static synthetic access$1300(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoStartOffset:I

    return p0
.end method

.method public static synthetic access$1400(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)I
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->readHiddenApiRestrictionsOffset(I)I

    move-result p0

    return p0
.end method

.method public static synthetic access$1500(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classStartOffset:I

    return p0
.end method

.method public static synthetic access$200(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method public static synthetic access$400(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringCount:I

    return p0
.end method

.method public static synthetic access$500(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringStartOffset:I

    return p0
.end method

.method public static synthetic access$600(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeCount:I

    return p0
.end method

.method public static synthetic access$700(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeStartOffset:I

    return p0
.end method

.method public static synthetic access$800(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldCount:I

    return p0
.end method

.method public static synthetic access$900(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I
    .locals 0

    .line 71
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldStartOffset:I

    return p0
.end method

.method public static fromInputStream(Lcom/android/tools/smali/dexlib2/Opcodes;Ljava/io/InputStream;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 259
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader(Ljava/io/InputStream;)I

    .line 261
    invoke-static {p1}, Lcom/android/tools/smali/util/Hex;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object p1

    .line 262
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZ)V

    return-object v0
.end method

.method private getHiddenApiRestrictionsOffset()I
    .locals 2

    .line 631
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const v0, 0xf000

    .line 632
    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMapItemForSection(I)Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 634
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;->getOffset()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 636
    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    .line 639
    :cond_1
    :goto_0
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->hiddenApiRestrictionsOffset:I

    return p0
.end method

.method private readHiddenApiRestrictionsOffset(I)I
    .locals 3

    .line 643
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getHiddenApiRestrictionsOffset()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 648
    :cond_0
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    add-int/lit8 v2, v0, 0x4

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p1, v2

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readInt(I)I

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    add-int/2addr v0, p0

    return v0
.end method


# virtual methods
.method public createMethodImplementation(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;I)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;
    .locals 0

    .line 627
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;I)V

    return-object p0
.end method

.method public getBaseDataOffset()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;
    .locals 0

    .line 237
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dexBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method public getCallSiteSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;",
            ">;"
        }
    .end annotation

    .line 591
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->callSiteSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getClassSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;",
            ">;"
        }
    .end annotation

    .line 560
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->classSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getClasses()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;",
            ">;"
        }
    .end annotation

    .line 275
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    return-object v0
.end method

.method public getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;
    .locals 0

    .line 241
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    return-object p0
.end method

.method public getDefaultOpcodes(I)Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 0

    .line 233
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/Opcodes;->forDexVersion(I)Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method

.method public getFieldSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;",
            ">;"
        }
    .end annotation

    .line 480
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fieldSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getFileSize()I
    .locals 0

    .line 207
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fileSize:I

    return p0
.end method

.method public getMapItemForSection(I)Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;
    .locals 2

    .line 358
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMapItems()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;

    .line 359
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;->getType()I

    move-result v1

    if-ne v1, p1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getMapItems()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;",
            ">;"
        }
    .end annotation

    .line 341
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->dataBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->mapOffset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 343
    new-instance v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$4;

    invoke-direct {v1, p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$4;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v1
.end method

.method public getMethodHandleSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;",
            ">;"
        }
    .end annotation

    .line 622
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodHandleSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getMethodSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;",
            ">;"
        }
    .end annotation

    .line 506
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->methodSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 0

    .line 266
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    return-object p0
.end method

.method public getProtoSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;",
            ">;"
        }
    .end annotation

    .line 533
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->protoSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    return-object p0
.end method

.method public getReferences(I)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/reference/Reference;",
            ">;"
        }
    .end annotation

    packed-switch p1, :pswitch_data_0

    .line 336
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid reference type: %d"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    .line 332
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMethodHandleSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 334
    :pswitch_1
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 330
    :pswitch_2
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 326
    :pswitch_3
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 328
    :pswitch_4
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getFieldSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    return-object p0

    .line 324
    :pswitch_5
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getTypeReferences()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 322
    :pswitch_6
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getStringReferences()Ljava/util/List;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getStringReferences()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedStringReference;",
            ">;"
        }
    .end annotation

    .line 290
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$2;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$2;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    return-object v0
.end method

.method public getStringSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 418
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->stringSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    return-object p0
.end method

.method public getTypeReferences()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedTypeReference;",
            ">;"
        }
    .end annotation

    .line 305
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$3;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$3;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V

    return-object v0
.end method

.method public getTypeSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 454
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->typeSection:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    return-object p0
.end method

.method public getVersion([BIZ)I
    .locals 0

    if-eqz p3, :cond_0

    .line 226
    invoke-static {p1, p2}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    move-result p0

    return p0

    .line 228
    :cond_0
    invoke-static {p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getVersion([BI)I

    move-result p0

    return p0
.end method

.method public isDexContainerFirstEntry()Z
    .locals 0

    .line 214
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->headerOffset:I

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public isDexContainerLastEntry()Z
    .locals 2

    .line 221
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->headerOffset:I

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->fileSize:I

    add-int/2addr v0, v1

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->containerSize:I

    if-lt v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public supportsOptimizedOpcodes()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
