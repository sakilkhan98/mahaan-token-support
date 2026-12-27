.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final literal:J

.field protected final registerA:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format51l:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;IJ)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 51
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkByteRegister(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;->registerA:I

    .line 52
    iput-wide p3, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;->literal:J

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 58
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getRegisterA()I
    .locals 0

    .line 55
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;->registerA:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;->literal:J

    return-wide v0
.end method
