.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;


# static fields
.field public static final FORMAT:Lcom/android/tools/smali/dexlib2/Format;


# instance fields
.field protected final reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

.field protected final verificationError:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 44
    sget-object v0, Lcom/android/tools/smali/dexlib2/Format;->Format20bc:Lcom/android/tools/smali/dexlib2/Format;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 53
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkVerificationError(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->verificationError:I

    .line 54
    iput-object p3, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-void
.end method


# virtual methods
.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 61
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->FORMAT:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    return-object p0
.end method

.method public getReferenceType()I
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->reference:Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/ReferenceType;->getReferenceType(Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)I

    move-result p0

    return p0
.end method

.method public getVerificationError()I
    .locals 0

    .line 57
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;->verificationError:I

    return p0
.end method
