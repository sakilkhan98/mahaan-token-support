.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

.field protected final reference2:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

.field protected final registerC:I

.field protected final registerCount:I

.field protected final registerD:I

.field protected final registerE:I

.field protected final registerF:I

.field protected final registerG:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format45cc:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 64
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->check35cAnd45ccRegisterCount(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerCount:I

    const/4 p1, 0x0

    if-lez p2, :cond_0

    .line 65
    invoke-static {p3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_0

    :cond_0
    move p3, p1

    :goto_0
    iput p3, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerC:I

    const/4 p3, 0x1

    if-le p2, p3, :cond_1

    .line 66
    invoke-static {p4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_1

    :cond_1
    move p3, p1

    :goto_1
    iput p3, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerD:I

    const/4 p3, 0x2

    if-le p2, p3, :cond_2

    .line 67
    invoke-static {p5}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_2

    :cond_2
    move p3, p1

    :goto_2
    iput p3, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerE:I

    const/4 p3, 0x3

    if-le p2, p3, :cond_3

    .line 68
    invoke-static {p6}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p3

    goto :goto_3

    :cond_3
    move p3, p1

    :goto_3
    iput p3, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerF:I

    const/4 p3, 0x4

    if-le p2, p3, :cond_4

    .line 69
    invoke-static {p7}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    :cond_4
    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerG:I

    .line 70
    iput-object p8, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    .line 71
    iput-object p9, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->reference2:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 85
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReference2()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->reference2:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    return p0
.end method

.method public getReferenceType2()I
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType2:I

    return p0
.end method

.method public getRegisterC()I
    .locals 0

    .line 75
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerC:I

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 74
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerCount:I

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    .line 76
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerD:I

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    .line 77
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerE:I

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    .line 78
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerF:I

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    .line 79
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;->registerG:I

    return p0
.end method
