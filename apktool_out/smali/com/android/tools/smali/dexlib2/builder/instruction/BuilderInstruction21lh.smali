.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final literal:J

.field protected final registerA:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format21lh:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;IJ)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 51
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkByteRegister(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->registerA:I

    .line 52
    invoke-static {p3, p4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkLongHatLiteral(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->literal:J

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 59
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getHatLiteral()S
    .locals 2

    .line 57
    iget-wide v0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->literal:J

    const/16 p0, 0x30

    ushr-long/2addr v0, p0

    long-to-int p0, v0

    int-to-short p0, p0

    return p0
.end method

.method public getRegisterA()I
    .locals 0

    .line 55
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->registerA:I

    return p0
.end method

.method public getWideLiteral()J
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;->literal:J

    return-wide v0
.end method
