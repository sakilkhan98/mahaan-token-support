.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final fieldOffset:I

.field protected final registerA:I

.field protected final registerB:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format22cs:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 53
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->registerA:I

    .line 54
    invoke-static {p3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkNibbleRegister(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->registerB:I

    .line 55
    iput p4, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->fieldOffset:I

    return-void
.end method


# virtual methods
.method public getFieldOffset()I
    .locals 0

    .line 60
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->fieldOffset:I

    return p0
.end method

.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 61
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getRegisterA()I
    .locals 0

    .line 58
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->registerA:I

    return p0
.end method

.method public getRegisterB()I
    .locals 0

    .line 59
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;->registerB:I

    return p0
.end method
