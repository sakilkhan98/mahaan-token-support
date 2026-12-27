.class public abstract Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;


# instance fields
.field protected final target:Lcom/android/tools/smali/dexlib2/builder/Label;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    .line 47
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->target:Lcom/android/tools/smali/dexlib2/builder/Label;

    return-void
.end method


# virtual methods
.method public getCodeOffset()I
    .locals 5

    .line 51
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->internalGetCodeOffset()I

    move-result v0

    .line 52
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-ne v1, v2, :cond_1

    const/16 p0, -0x80

    if-lt v0, p0, :cond_0

    const/16 p0, 0x7f

    if-gt v0, p0, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid instruction offset: %d. Offset must be in [-128, 127]"

    invoke-static {v4, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    .line 57
    :cond_1
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result p0

    const/4 v1, 0x2

    if-ne p0, v1, :cond_3

    const/16 p0, -0x8000

    if-lt v0, p0, :cond_2

    const/16 p0, 0x7fff

    if-gt v0, p0, :cond_2

    goto :goto_0

    .line 60
    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid instruction offset: %d. Offset must be in [-32768, 32767]"

    invoke-static {v4, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_3
    :goto_0
    return v0
.end method

.method public getTarget()Lcom/android/tools/smali/dexlib2/builder/Label;
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->target:Lcom/android/tools/smali/dexlib2/builder/Label;

    return-object p0
.end method

.method public internalGetCodeOffset()I
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->target:Lcom/android/tools/smali/dexlib2/builder/Label;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/builder/Label;->getCodeAddress()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getLocation()Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result p0

    sub-int/2addr v0, p0

    return v0
.end method
