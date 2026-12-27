.class Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction$1;
.super Lcom/android/tools/smali/util/ImmutableConverter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/util/ImmutableConverter;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isImmutable(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)Z
    .locals 0

    .line 193
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction;

    return p0
.end method

.method public bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 190
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction$1;->isImmutable(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction;
    .locals 0

    .line 199
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction;->of(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 190
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction$1;->makeImmutable(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)Lcom/android/tools/smali/dexlib2/immutable/instruction/ImmutableInstruction;

    move-result-object p0

    return-object p0
.end method
