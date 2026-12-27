.class public Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;
.super Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenDualReferenceInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenInstruction45cc"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenDualReferenceInstruction<",
        "Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;",
        ">;",
        "Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter;Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$RewrittenInstruction45cc;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter;

    .line 257
    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenDualReferenceInstruction;-><init>(Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter;Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;)V

    return-void
.end method


# virtual methods
.method public getRegisterC()I
    .locals 0

    .line 261
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result p0

    return p0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 273
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result p0

    return p0
.end method

.method public getRegisterD()I
    .locals 0

    .line 277
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result p0

    return p0
.end method

.method public getRegisterE()I
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result p0

    return p0
.end method

.method public getRegisterF()I
    .locals 0

    .line 281
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result p0

    return p0
.end method

.method public getRegisterG()I
    .locals 0

    .line 269
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/InstructionRewriter$BaseRewrittenReferenceInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result p0

    return p0
.end method
