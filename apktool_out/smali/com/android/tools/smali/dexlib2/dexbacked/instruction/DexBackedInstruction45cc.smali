.class public Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction45cc;
.super Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;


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

    .line 81
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget v1, v1, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    .line 82
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x2

    invoke-virtual {v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 81
    invoke-static {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedReference;->makeReference(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;II)Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method public getReference2()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget v1, v1, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType2:I

    .line 93
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v2

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x6

    invoke-virtual {v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    .line 92
    invoke-static {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedReference;->makeReference(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;II)Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterC()I
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method public getRegisterCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->extractHighUnsignedNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegisterD()I
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x4

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->extractHighUnsignedNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegisterE()I
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x5

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    and-int/lit8 p0, p0, 0xf

    return p0
.end method

.method public getRegisterF()I
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x5

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->extractHighUnsignedNibble(I)I

    move-result p0

    return p0
.end method

.method public getRegisterG()I
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->instructionStart:I

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUbyte(I)I

    move-result p0

    and-int/lit8 p0, p0, 0xf

    return p0
.end method
