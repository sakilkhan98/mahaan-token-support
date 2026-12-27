.class public Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction22c;
.super Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/Opcode;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/Opcode;I)V

    return-void
.end method


# virtual methods
.method public getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget v1, v1, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    .line 63
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x2

    invoke-virtual {v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 62
    invoke-static {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedReference;->makeReference(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;II)Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getRegisterA()I
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result p0

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method public getRegisterB()I
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->extractHighUnsignedNibble(I)I

    move-result p0

    return p0
.end method
