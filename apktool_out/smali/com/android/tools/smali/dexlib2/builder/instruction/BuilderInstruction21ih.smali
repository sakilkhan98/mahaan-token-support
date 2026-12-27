.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final literal:I

.field protected final registerA:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format21ih:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 51
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkByteRegister(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->registerA:I

    .line 52
    invoke-static {p3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkIntegerHatLiteral(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 60
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getHatLiteral()S
    .locals 0

    .line 58
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    ushr-int/lit8 p0, p0, 0x10

    int-to-short p0, p0

    return p0
.end method

.method public getNarrowLiteral()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    return p0
.end method

.method public getRegisterA()I
    .locals 0

    .line 55
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->registerA:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    .line 57
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;->literal:I

    int-to-long v0, p0

    return-wide v0
.end method
