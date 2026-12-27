.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator<",
        "Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;I)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;I)V

    return-void
.end method


# virtual methods
.method public readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;"
        }
    .end annotation

    .line 90
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;

    iget v2, v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;->val$endOffset:I

    if-lt v0, v2, :cond_0

    .line 91
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;->endOfData()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    return-object p0

    .line 94
    :cond_0
    iget-object v0, v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->readFrom(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    .line 97
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    .line 98
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;->val$endOffset:I

    if-gt p1, v1, :cond_1

    if-ltz p1, :cond_1

    return-object v0

    .line 99
    :cond_1
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->method:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string v0, "The last instruction in method %s is truncated"

    invoke-static {p1, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public bridge synthetic readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;
    .locals 0

    .line 87
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation$1$1;->readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    return-object p0
.end method
