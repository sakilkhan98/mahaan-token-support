.class public abstract Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;


# instance fields
.field location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

.field protected final opcode:Lcom/android/tools/smali/dexlib2/Opcode;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getFormat()Lcom/android/tools/smali/dexlib2/Format;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkFormat(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Format;)V

    .line 48
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    return-void
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    .line 58
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getFormat()Lcom/android/tools/smali/dexlib2/Format;

    move-result-object p0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Format;->size:I

    div-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public abstract getFormat()Lcom/android/tools/smali/dexlib2/Format;
.end method

.method public getLocation()Lcom/android/tools/smali/dexlib2/builder/MethodLocation;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    if-eqz p0, :cond_0

    return-object p0

    .line 64
    :cond_0
    const-string p0, "Cannot get the location of an instruction that hasn\'t been added to a method."

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    return-object p0
.end method
