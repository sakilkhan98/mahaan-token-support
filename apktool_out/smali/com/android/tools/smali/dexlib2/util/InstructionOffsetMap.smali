.class public Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;,
        Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;
    }
.end annotation


# instance fields
.field private final instructionCodeOffsets:[I


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;",
            ">;)V"
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    const/4 v0, 0x0

    move v1, v0

    .line 47
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    .line 48
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    aput v1, v2, v0

    .line 49
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getInstructionCodeOffset(I)I
    .locals 1

    if-ltz p1, :cond_0

    .line 73
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 76
    aget p0, p0, p1

    return p0

    .line 74
    :cond_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;-><init>(I)V

    throw p0
.end method

.method public getInstructionIndexAtCodeOffset(I)I
    .locals 1

    const/4 v0, 0x1

    .line 54
    invoke-virtual {p0, p1, v0}, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;->getInstructionIndexAtCodeOffset(IZ)I

    move-result p0

    return p0
.end method

.method public getInstructionIndexAtCodeOffset(IZ)I
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;->instructionCodeOffsets:[I

    invoke-static {p0, p1}, Ljava/util/Arrays;->binarySearch([II)I

    move-result p0

    if-gez p0, :cond_1

    if-nez p2, :cond_0

    not-int p0, p0

    add-int/lit8 p0, p0, -0x1

    return p0

    .line 61
    :cond_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;-><init>(I)V

    throw p0

    :cond_1
    return p0
.end method
