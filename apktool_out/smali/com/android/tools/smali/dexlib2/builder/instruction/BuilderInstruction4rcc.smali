.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

.field protected final reference2:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

.field protected final registerCount:I

.field protected final startRegister:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format4rcc:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 57
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkShortRegister(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->startRegister:I

    .line 58
    invoke-static {p3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkRegisterRangeCount(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->registerCount:I

    .line 59
    iput-object p4, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    .line 60
    iput-object p5, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference2:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 70
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReference2()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->reference2:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 64
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->registerCount:I

    return p0
.end method

.method public getStartRegister()I
    .locals 0

    .line 63
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;->startRegister:I

    return p0
.end method
