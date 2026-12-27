.class public Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;,
        Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$Task;
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private fixInstructions:Z

.field final instructionList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/tools/smali/dexlib2/builder/MethodLocation;",
            ">;"
        }
    .end annotation
.end field

.field private final registerCount:I

.field private final tryBlocks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 4

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance v0, Ljava/util/ArrayList;

    new-instance v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;-><init>(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;II)V

    filled-new-array {v1}, [Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object v1

    .line 139
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 141
    iput-boolean v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    .line 212
    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->registerCount:I

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V
    .locals 9

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance v0, Ljava/util/ArrayList;

    new-instance v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v3}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;-><init>(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;II)V

    filled-new-array {v1}, [Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object v1

    .line 139
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    .line 140
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    const/4 v0, 0x1

    .line 141
    iput-boolean v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    .line 144
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v1

    iput v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->registerCount:I

    .line 149
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v4, v3

    move v5, v4

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 150
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v6

    add-int/2addr v4, v6

    add-int/2addr v5, v0

    .line 153
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    invoke-direct {v7, v2, v4, v5}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;-><init>(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;II)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    add-int/2addr v4, v0

    .line 156
    new-array v0, v4, [I

    const/4 v1, -0x1

    .line 157
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    move v1, v3

    .line 159
    :goto_1
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 160
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    iget v2, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    aput v1, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 163
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 165
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v3

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 166
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 167
    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v7

    .line 168
    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v8, :cond_3

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v7, v8, :cond_2

    goto :goto_3

    .line 175
    :cond_2
    invoke-direct {p0, v6, v0, v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->convertAndSetInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)V

    goto :goto_4

    .line 169
    :cond_3
    :goto_3
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$1;

    invoke-direct {v7, p0, v6, v0, v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$1;-><init>(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 182
    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_5
    if-ge v3, v2, :cond_5

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$Task;

    .line 183
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$Task;->perform()V

    goto :goto_5

    .line 186
    :cond_5
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    .line 187
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result v3

    .line 188
    invoke-direct {p0, v0, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->mapCodeAddressToIndex([II)I

    move-result v3

    .line 189
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 190
    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->convertDebugItem(Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;)Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;

    move-result-object v2

    .line 191
    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getDebugItems()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 192
    iput-object v3, v2, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    goto :goto_6

    .line 195
    :cond_6
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    .line 196
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v2

    invoke-direct {p0, v0, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v2

    .line 197
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v3

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v4

    add-int/2addr v4, v3

    invoke-direct {p0, v0, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v3

    .line 199
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    .line 200
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    new-instance v6, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;

    .line 201
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->getExceptionTypeReference()Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    move-result-object v7

    .line 202
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v4

    invoke-direct {p0, v0, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v4

    invoke-direct {v6, v2, v3, v7, v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;-><init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    .line 200
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_8
    return-void
.end method

.method public static synthetic access$000(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)V
    .locals 0

    .line 136
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->convertAndSetInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)V

    return-void
.end method

.method public static synthetic access$100(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Z
    .locals 0

    .line 136
    iget-boolean p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return p0
.end method

.method public static synthetic access$200(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions()V

    return-void
.end method

.method private convertAndSetInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/Instruction;)V
    .locals 2

    .line 642
    sget-object v0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$3;->$SwitchMap$com$android$tools$smali$dexlib2$Format:[I

    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    iget-object v1, v1, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_0

    .line 765
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object p0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string p2, "Instruction format %s not supported"

    invoke-static {p1, p2, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 762
    :pswitch_0
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderArrayPayload(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderArrayPayload;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 758
    :pswitch_1
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;

    .line 759
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderSparseSwitchPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;

    move-result-object p2

    .line 758
    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 754
    :pswitch_2
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;

    .line 755
    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderPackedSwitchPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderPackedSwitchPayload;

    move-result-object p2

    .line 754
    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 751
    :pswitch_3
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction51l(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 748
    :pswitch_4
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction4rcc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 745
    :pswitch_5
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction45cc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 742
    :pswitch_6
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rms;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction3rms(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rms;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rms;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 739
    :pswitch_7
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rmi;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction3rmi(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rmi;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rmi;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 736
    :pswitch_8
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rc;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction3rc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 733
    :pswitch_9
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35ms;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction35ms(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35ms;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35ms;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 730
    :pswitch_a
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35mi;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction35mi(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35mi;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35mi;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 727
    :pswitch_b
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction35c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 724
    :pswitch_c
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction32x;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction32x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction32x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction32x;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 720
    :pswitch_d
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31t;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction31t(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31t;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 717
    :pswitch_e
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31i;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction31i(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31i;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 714
    :pswitch_f
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31c;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction31c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31c;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 709
    :pswitch_10
    iget v0, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction30t;

    invoke-direct {p0, v0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction30t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction30t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 706
    :pswitch_11
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction23x;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction23x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction23x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction23x;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 703
    :pswitch_12
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22x;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction22x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22x;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 698
    :pswitch_13
    iget v0, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22t;

    invoke-direct {p0, v0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction22t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22t;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 695
    :pswitch_14
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22s;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction22s(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22s;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22s;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 692
    :pswitch_15
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction22cs(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 689
    :pswitch_16
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction22c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22c;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 686
    :pswitch_17
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22b;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction22b(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22b;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22b;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 681
    :pswitch_18
    iget v0, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21t;

    invoke-direct {p0, v0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction21t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 678
    :pswitch_19
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21s;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction21s(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21s;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21s;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 675
    :pswitch_1a
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction21lh(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 672
    :pswitch_1b
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction21ih(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 669
    :pswitch_1c
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21c;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction21c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21c;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 664
    :pswitch_1d
    iget v0, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20t;

    invoke-direct {p0, v0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction20t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20t;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 661
    :pswitch_1e
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction20bc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 658
    :pswitch_1f
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction12x;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction12x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction12x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction12x;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 655
    :pswitch_20
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11x;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction11x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 652
    :pswitch_21
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11n;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction11n(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11n;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11n;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 649
    :pswitch_22
    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10x;

    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction10x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 644
    :pswitch_23
    iget v0, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10t;

    invoke-direct {p0, v0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newBuilderInstruction10t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10t;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private convertDebugItem(Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;)Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;
    .locals 3

    .line 1163
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result p0

    packed-switch p0, :pswitch_data_0

    .line 1190
    :pswitch_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Invalid debug item type: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {v0, p0, p1}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    .line 1182
    :pswitch_1
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/debug/LineNumber;

    .line 1183
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderLineNumber;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/LineNumber;->getLineNumber()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderLineNumber;-><init>(I)V

    return-object p0

    .line 1186
    :pswitch_2
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/debug/SetSourceFile;

    .line 1187
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderSetSourceFile;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/SetSourceFile;->getSourceFileReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderSetSourceFile;-><init>(Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)V

    return-object p0

    .line 1180
    :pswitch_3
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderEpilogueBegin;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderEpilogueBegin;-><init>()V

    return-object p0

    .line 1178
    :pswitch_4
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderPrologueEnd;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderPrologueEnd;-><init>()V

    return-object p0

    .line 1174
    :pswitch_5
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/debug/RestartLocal;

    .line 1175
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderRestartLocal;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/RestartLocal;->getRegister()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderRestartLocal;-><init>(I)V

    return-object p0

    .line 1170
    :pswitch_6
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/debug/EndLocal;

    .line 1171
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderEndLocal;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/EndLocal;->getRegister()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderEndLocal;-><init>(I)V

    return-object p0

    .line 1165
    :pswitch_7
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/debug/StartLocal;

    .line 1166
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/StartLocal;->getRegister()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/StartLocal;->getNameReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    move-result-object v1

    .line 1167
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/StartLocal;->getTypeReference()Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    move-result-object v2

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/debug/StartLocal;->getSignatureReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    move-result-object p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;-><init>(ILcom/android/tools/smali/dexlib2/iface/reference/StringReference;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private findSwitchForPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;)Lcom/android/tools/smali/dexlib2/builder/MethodLocation;
    .locals 5

    const/4 v0, 0x0

    move-object v1, v0

    .line 1080
    :cond_0
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getLabels()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/builder/Label;

    .line 1081
    instance-of v4, v3, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;

    if-eqz v4, :cond_1

    if-nez v1, :cond_2

    .line 1086
    check-cast v3, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;

    iget-object v1, v3, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;->switchLocation:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    goto :goto_0

    .line 1083
    :cond_2
    const-string p0, "Multiple switch instructions refer to the same payload. This is not currently supported. Please file a bug :)"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    return-object v0

    .line 1095
    :cond_3
    iget p1, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    if-nez p1, :cond_4

    goto :goto_1

    .line 1098
    :cond_4
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 1099
    iget-object v2, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v2

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v2, v3, :cond_0

    :cond_5
    :goto_1
    return-object v1
.end method

.method private fixInstructions()V
    .locals 12

    .line 442
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 444
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :cond_0
    :goto_0
    const/4 v5, 0x1

    if-ge v4, v2, :cond_9

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 445
    iget-object v7, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    if-eqz v7, :cond_0

    .line 447
    sget-object v8, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$3;->$SwitchMap$com$android$tools$smali$dexlib2$Opcode:[I

    invoke-virtual {v7}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    aget v8, v8, v9

    if-eq v8, v5, :cond_1

    const/4 v9, 0x2

    if-eq v8, v9, :cond_1

    goto :goto_0

    .line 450
    :cond_1
    move-object v8, v7

    check-cast v8, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;

    .line 451
    invoke-virtual {v8}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->getTarget()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/tools/smali/dexlib2/builder/Label;->getLocation()Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object v8

    .line 452
    iget-object v9, v8, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    if-eqz v9, :cond_8

    .line 458
    invoke-virtual {v9}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v10

    sget-object v11, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v10, v11, :cond_2

    .line 459
    iget v9, v8, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    add-int/2addr v9, v5

    invoke-direct {p0, v9}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getFirstNonNop(I)Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    move-result-object v9

    :cond_2
    if-eqz v9, :cond_7

    .line 461
    instance-of v5, v9, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;

    if-eqz v5, :cond_7

    .line 466
    iget-object v5, v7, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->PACKED_SWITCH:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v5, v10, :cond_3

    .line 467
    invoke-virtual {v9}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v5

    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v5, v10, :cond_4

    :cond_3
    iget-object v5, v7, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->opcode:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->SPARSE_SWITCH:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v5, v7, :cond_5

    .line 469
    invoke-virtual {v9}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v5

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v5, v7, :cond_4

    goto :goto_1

    .line 470
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    iget v0, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 472
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 470
    const-string v1, "Switch instruction at address/index 0x%x/%d refers to the wrong type of payload instruction."

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 475
    :cond_5
    :goto_1
    invoke-virtual {v0, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 480
    check-cast v9, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;

    iput-object v6, v9, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;->referrer:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    goto/16 :goto_0

    .line 476
    :cond_6
    const-string p0, "Multiple switch instructions refer to the same payload. This is not currently supported. Please file a bug :)"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    return-void

    .line 462
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    iget v0, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 464
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 462
    const-string v1, "Switch instruction at address/index 0x%x/%d does not refer to a payload instruction."

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 454
    :cond_8
    new-instance p0, Ljava/lang/IllegalStateException;

    iget v0, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 455
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, v6, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 454
    const-string v1, "Switch instruction at address/index 0x%x/%d points to the end of the method."

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_9
    move v0, v3

    move v1, v0

    .line 491
    :goto_2
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_14

    .line 492
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 493
    iget-object v4, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    if-eqz v4, :cond_13

    .line 495
    sget-object v6, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$3;->$SwitchMap$com$android$tools$smali$dexlib2$Opcode:[I

    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v6, v6, v7

    const/4 v7, 0x3

    const/16 v8, 0x7fff

    const/16 v9, -0x8000

    if-eq v6, v7, :cond_f

    const/4 v7, 0x4

    if-eq v6, v7, :cond_d

    const/4 v7, 0x5

    if-eq v6, v7, :cond_a

    const/4 v7, 0x6

    if-eq v6, v7, :cond_a

    const/4 v4, 0x7

    if-eq v6, v4, :cond_b

    goto/16 :goto_7

    .line 524
    :cond_a
    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;

    iget-object v4, v4, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;->referrer:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    if-nez v4, :cond_b

    .line 526
    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->removeInstruction(I)V

    :goto_3
    add-int/lit8 v0, v0, -0x1

    :goto_4
    move v1, v5

    goto/16 :goto_7

    .line 533
    :cond_b
    iget v4, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_13

    .line 534
    iget v1, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    sub-int/2addr v1, v5

    .line 535
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 536
    iget-object v4, v4, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 538
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v4

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v4, v6, :cond_c

    .line 539
    invoke-virtual {p0, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->removeInstruction(I)V

    goto :goto_3

    .line 542
    :cond_c
    iget v1, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    invoke-direct {v2, v6}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {p0, v1, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 513
    :cond_d
    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;

    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->internalGetCodeOffset()I

    move-result v6

    if-lt v6, v9, :cond_e

    if-le v6, v8, :cond_13

    .line 515
    :cond_e
    new-instance v1, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->GOTO_32:Lcom/android/tools/smali/dexlib2/Opcode;

    .line 516
    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->getTarget()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v4

    invoke-direct {v1, v6, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    .line 517
    iget v2, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    invoke-virtual {p0, v2, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    goto :goto_4

    .line 497
    :cond_f
    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;

    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->internalGetCodeOffset()I

    move-result v6

    const/16 v7, -0x80

    if-lt v6, v7, :cond_10

    const/16 v7, 0x7f

    if-le v6, v7, :cond_13

    :cond_10
    if-lt v6, v9, :cond_12

    if-le v6, v8, :cond_11

    goto :goto_5

    .line 504
    :cond_11
    new-instance v1, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20t;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->GOTO_16:Lcom/android/tools/smali/dexlib2/Opcode;

    .line 505
    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->getTarget()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v4

    invoke-direct {v1, v6, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    goto :goto_6

    .line 501
    :cond_12
    :goto_5
    new-instance v1, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->GOTO_32:Lcom/android/tools/smali/dexlib2/Opcode;

    .line 502
    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderOffsetInstruction;->getTarget()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v4

    invoke-direct {v1, v6, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    .line 507
    :goto_6
    iget v2, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    invoke-virtual {p0, v2, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    goto :goto_4

    :cond_13
    :goto_7
    add-int/2addr v0, v5

    goto/16 :goto_2

    :cond_14
    if-nez v1, :cond_9

    .line 554
    iput-boolean v3, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return-void
.end method

.method private getFirstNonNop(I)Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
    .locals 3

    .line 431
    :goto_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge p1, v0, :cond_1

    .line 432
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 434
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v1, v2, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private mapCodeAddressToIndex(I)I
    .locals 3

    const v0, 0x3ff33333    # 1.9f

    int-to-float v1, p1

    div-float/2addr v1, v0

    float-to-int v0, v1

    .line 576
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    .line 577
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 580
    :cond_0
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 582
    iget v1, v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    if-ne v1, p1, :cond_1

    return v0

    :cond_1
    if-le v1, p1, :cond_3

    :cond_2
    add-int/lit8 v0, v0, -0x1

    .line 587
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    iget v1, v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    if-gt v1, p1, :cond_2

    return v0

    :cond_3
    :goto_0
    add-int/lit8 v1, v0, 0x1

    .line 592
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_5

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    iget v2, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    if-le v2, p1, :cond_4

    goto :goto_1

    :cond_4
    move v0, v1

    goto :goto_0

    :cond_5
    :goto_1
    return v0
.end method

.method private mapCodeAddressToIndex([II)I
    .locals 0

    .line 560
    :goto_0
    array-length p0, p1

    if-lt p2, p0, :cond_0

    .line 561
    array-length p0, p1

    add-int/lit8 p2, p0, -0x1

    .line 563
    :cond_0
    aget p0, p1, p2

    if-gez p0, :cond_1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_1
    return p0
.end method

.method private newBuilderArrayPayload(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderArrayPayload;
    .locals 1

    .line 1158
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderArrayPayload;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderArrayPayload;-><init>(ILjava/util/List;)V

    return-object p0
.end method

.method private newBuilderInstruction10t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10t;
    .locals 2

    .line 772
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10t;

    .line 773
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 774
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    return-object v0
.end method

.method private newBuilderInstruction10x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;
    .locals 0

    .line 779
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    .line 780
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    return-object p0
.end method

.method private newBuilderInstruction11n(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11n;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11n;
    .locals 2

    .line 785
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11n;

    .line 786
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 787
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 788
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11n;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction11x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;
    .locals 1

    .line 793
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    .line 794
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 795
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    return-object p0
.end method

.method private newBuilderInstruction12x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction12x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction12x;
    .locals 2

    .line 800
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction12x;

    .line 801
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 802
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 803
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction12x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction20bc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;
    .locals 2

    .line 808
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;

    .line 809
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 810
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VerificationErrorInstruction;->getVerificationError()I

    move-result v1

    .line 811
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20bc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object p0
.end method

.method private newBuilderInstruction20t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20t;
    .locals 2

    .line 817
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20t;

    .line 818
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 819
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction20t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    return-object v0
.end method

.method private newBuilderInstruction21c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21c;
    .locals 2

    .line 824
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21c;

    .line 825
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 826
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 827
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object p0
.end method

.method private newBuilderInstruction21ih(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;
    .locals 2

    .line 832
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;

    .line 833
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 834
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 835
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21ih;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction21lh(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;
    .locals 4

    .line 840
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;

    .line 841
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 842
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 843
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21lh;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IJ)V

    return-object p0
.end method

.method private newBuilderInstruction21s(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21s;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21s;
    .locals 2

    .line 848
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21s;

    .line 849
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 850
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 851
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21s;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction21t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;
    .locals 3

    .line 857
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;

    .line 858
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 859
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    .line 860
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/builder/Label;)V

    return-object v0
.end method

.method private newBuilderInstruction22b(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22b;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22b;
    .locals 3

    .line 865
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22b;

    .line 866
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 867
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 868
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    .line 869
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22b;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V

    return-object p0
.end method

.method private newBuilderInstruction22c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22c;
    .locals 3

    .line 874
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22c;

    .line 875
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 876
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 877
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    .line 878
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object p0
.end method

.method private newBuilderInstruction22cs(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;
    .locals 3

    .line 883
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;

    .line 884
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 885
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 886
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    .line 887
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FieldOffsetInstruction;->getFieldOffset()I

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22cs;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V

    return-object p0
.end method

.method private newBuilderInstruction22s(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22s;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22s;
    .locals 3

    .line 892
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22s;

    .line 893
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 894
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 895
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    .line 896
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22s;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V

    return-object p0
.end method

.method private newBuilderInstruction22t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22t;
    .locals 4

    .line 902
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22t;

    .line 903
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 904
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    .line 905
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v3

    .line 906
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/builder/Label;)V

    return-object v0
.end method

.method private newBuilderInstruction22x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22x;
    .locals 2

    .line 911
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22x;

    .line 912
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 913
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 914
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction22x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction23x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction23x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction23x;
    .locals 3

    .line 919
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction23x;

    .line 920
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 921
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 922
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    .line 923
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction23x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V

    return-object p0
.end method

.method private newBuilderInstruction30t(I[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction30t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;
    .locals 2

    .line 929
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;

    .line 930
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 931
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p3

    add-int/2addr p3, p1

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction30t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    return-object v0
.end method

.method private newBuilderInstruction31c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31c;
    .locals 2

    .line 936
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31c;

    .line 937
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 938
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 939
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object p0
.end method

.method private newBuilderInstruction31i(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31i;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;
    .locals 2

    .line 944
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;

    .line 945
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 946
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 947
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction31t(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31t;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31t;
    .locals 3

    .line 953
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result v0

    .line 955
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->FILL_ARRAY_DATA:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v1, v2, :cond_0

    .line 957
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, p1, p2, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newSwitchPayloadReferenceLabel(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    goto :goto_0

    .line 959
    :cond_0
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    add-int/2addr p1, v0

    invoke-direct {p0, p2, p1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    .line 961
    :goto_0
    new-instance p1, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31t;

    .line 962
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object p2

    .line 963
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p3

    invoke-direct {p1, p2, p3, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/builder/Label;)V

    return-object p1
.end method

.method private newBuilderInstruction32x(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction32x;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction32x;
    .locals 2

    .line 969
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction32x;

    .line 970
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 971
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 972
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p1

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction32x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    return-object p0
.end method

.method private newBuilderInstruction35c(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35c;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;
    .locals 9

    .line 977
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    .line 978
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 979
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 980
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v3

    .line 981
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v4

    .line 982
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v5

    .line 983
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v6

    .line 984
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v7

    .line 985
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v8

    invoke-direct/range {v0 .. v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object v0
.end method

.method private newBuilderInstruction35mi(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35mi;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35mi;
    .locals 9

    .line 990
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35mi;

    .line 991
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 992
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 993
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v3

    .line 994
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v4

    .line 995
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v5

    .line 996
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v6

    .line 997
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v7

    .line 998
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result v8

    invoke-direct/range {v0 .. v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35mi;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIII)V

    return-object v0
.end method

.method private newBuilderInstruction35ms(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35ms;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35ms;
    .locals 9

    .line 1003
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35ms;

    .line 1004
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 1005
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 1006
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v3

    .line 1007
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v4

    .line 1008
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v5

    .line 1009
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v6

    .line 1010
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v7

    .line 1011
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VtableIndexInstruction;->getVtableIndex()I

    move-result v8

    invoke-direct/range {v0 .. v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35ms;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIII)V

    return-object v0
.end method

.method private newBuilderInstruction3rc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;
    .locals 3

    .line 1016
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    .line 1017
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 1018
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v1

    .line 1019
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 1020
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object p0
.end method

.method private newBuilderInstruction3rmi(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rmi;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rmi;
    .locals 3

    .line 1025
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rmi;

    .line 1026
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 1027
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v1

    .line 1028
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 1029
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rmi;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V

    return-object p0
.end method

.method private newBuilderInstruction3rms(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rms;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rms;
    .locals 3

    .line 1034
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rms;

    .line 1035
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 1036
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v1

    .line 1037
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 1038
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VtableIndexInstruction;->getVtableIndex()I

    move-result p1

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rms;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;III)V

    return-object p0
.end method

.method private newBuilderInstruction45cc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;
    .locals 10

    .line 1043
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;

    .line 1044
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 1045
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    .line 1046
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v3

    .line 1047
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v4

    .line 1048
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v5

    .line 1049
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v6

    .line 1050
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v7

    .line 1051
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v8

    .line 1052
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;->getReference2()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v9

    invoke-direct/range {v0 .. v9}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction45cc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object v0
.end method

.method private newBuilderInstruction4rcc(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;
    .locals 6

    .line 1058
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;

    .line 1059
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    .line 1060
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v2

    .line 1061
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v3

    .line 1062
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v4

    .line 1063
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;->getReference2()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction4rcc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    return-object v0
.end method

.method private newBuilderInstruction51l(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;
    .locals 4

    .line 1069
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;

    .line 1070
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 1071
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    .line 1072
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction51l;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IJ)V

    return-object p0
.end method

.method private newBuilderPackedSwitchPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderPackedSwitchPayload;
    .locals 4

    .line 1109
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p3

    .line 1110
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1111
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderPackedSwitchPayload;

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderPackedSwitchPayload;-><init>(ILjava/util/List;)V

    return-object p0

    .line 1114
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->findSwitchForPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;)Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object p1

    if-nez p1, :cond_1

    move p1, v1

    goto :goto_0

    .line 1119
    :cond_1
    iget p1, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 1122
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1123
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    .line 1124
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v3

    add-int/2addr v3, p1

    invoke-direct {p0, p2, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1127
    :cond_2
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderPackedSwitchPayload;

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result p1

    invoke-direct {p0, p1, v0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderPackedSwitchPayload;-><init>(ILjava/util/List;)V

    return-object p0
.end method

.method private newBuilderSparseSwitchPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[ILcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;)Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;
    .locals 4

    .line 1134
    invoke-interface {p3}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p3

    .line 1135
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 1136
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;-><init>(Ljava/util/List;)V

    return-object p0

    .line 1139
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->findSwitchForPayload(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;)Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    .line 1144
    :cond_1
    iget p1, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 1147
    :goto_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1148
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    .line 1149
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/SwitchLabelElement;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v3

    .line 1150
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v1

    add-int/2addr v1, p1

    invoke-direct {p0, p2, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lcom/android/tools/smali/dexlib2/builder/SwitchLabelElement;-><init>(ILcom/android/tools/smali/dexlib2/builder/Label;)V

    .line 1149
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1153
    :cond_2
    new-instance p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;

    invoke-direct {p0, v0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private newLabel([II)Lcom/android/tools/smali/dexlib2/builder/Label;
    .locals 1

    .line 617
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->mapCodeAddressToIndex([II)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 618
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->addNewLabel()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    return-object p0
.end method

.method private setInstruction(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V
    .locals 0

    .line 636
    iput-object p2, p1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 637
    iput-object p1, p2, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    return-void
.end method


# virtual methods
.method public addCatch(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;)V
    .locals 1

    .line 284
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;-><init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addCatch(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;)V
    .locals 1

    .line 275
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;

    invoke-direct {v0, p2, p3, p1, p4}, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;-><init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addCatch(Ljava/lang/String;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;)V
    .locals 1

    .line 280
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;

    invoke-direct {v0, p2, p3, p1, p4}, Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;-><init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/Label;Ljava/lang/String;Lcom/android/tools/smali/dexlib2/builder/Label;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V
    .locals 4

    .line 291
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_3

    .line 295
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_0

    .line 296
    invoke-virtual {p0, p2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void

    .line 299
    :cond_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result v0

    .line 300
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    invoke-direct {v2, p2, v0, p1}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;-><init>(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;II)V

    .line 301
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v3, p1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 302
    iput-object v2, p2, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 304
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result p2

    add-int/2addr p2, v0

    add-int/2addr p1, v1

    .line 306
    :goto_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_2

    .line 307
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 308
    iget v2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    add-int/2addr v2, v1

    iput v2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    .line 309
    iput p2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 310
    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    if-eqz v0, :cond_1

    .line 311
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result v0

    add-int/2addr v0, p2

    move p2, v0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 318
    :cond_2
    iput-boolean v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return-void

    .line 292
    :cond_3
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public addInstruction(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V
    .locals 5

    .line 322
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 323
    iput-object p1, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 324
    iput-object v0, p1, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 326
    iget v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result p1

    add-int/2addr p1, v0

    .line 327
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    new-instance v1, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v1, v3, p1, v4}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;-><init>(Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 329
    iput-boolean v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return-void
.end method

.method public getDebugItems()Ljava/lang/Iterable;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;",
            ">;"
        }
    .end annotation

    .line 254
    iget-boolean v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    if-eqz v0, :cond_0

    .line 255
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions()V

    .line 258
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 260
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 263
    iget-boolean v5, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    if-nez v5, :cond_1

    .line 267
    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getDebugItems()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 264
    :cond_1
    const-string p0, "This iterator was invalidated by a change to this MutableMethodImplementation."

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 270
    :cond_2
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getInstructions()Ljava/lang/Iterable;
    .locals 0

    .line 136
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getInstructions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;",
            ">;"
        }
    .end annotation

    .line 221
    iget-boolean v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    if-eqz v0, :cond_0

    .line 222
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions()V

    .line 225
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$2;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$2;-><init>(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)V

    return-object v0
.end method

.method public getRegisterCount()I
    .locals 0

    .line 216
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->registerCount:I

    return p0
.end method

.method public getTryBlocks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/builder/BuilderTryBlock;",
            ">;"
        }
    .end annotation

    .line 247
    iget-boolean v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    if-eqz v0, :cond_0

    .line 248
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions()V

    .line 250
    :cond_0
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->tryBlocks:Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public newLabelForAddress(I)Lcom/android/tools/smali/dexlib2/builder/Label;
    .locals 2

    if-ltz p1, :cond_0

    .line 599
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    iget v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    if-gt p1, v0, :cond_0

    .line 602
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->mapCodeAddressToIndex(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 603
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->addNewLabel()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    return-object p0

    .line 600
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "codeAddress %d out of bounds"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public newLabelForIndex(I)Lcom/android/tools/smali/dexlib2/builder/Label;
    .locals 1

    if-ltz p1, :cond_0

    .line 608
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 611
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 612
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->addNewLabel()Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object p0

    return-object p0

    .line 609
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "instruction index %d out of bounds"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public newSwitchPayloadReferenceLabel(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;[II)Lcom/android/tools/smali/dexlib2/builder/Label;
    .locals 1

    .line 628
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->mapCodeAddressToIndex([II)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 629
    new-instance p2, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;

    const/4 p3, 0x0

    invoke-direct {p2, p3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;-><init>(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$1;)V

    .line 630
    iput-object p1, p2, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation$SwitchPayloadReferenceLabel;->switchLocation:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 631
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getLabels()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-object p2
.end method

.method public removeInstruction(I)V
    .locals 4

    .line 362
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ge p1, v0, :cond_2

    .line 366
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    const/4 v2, 0x0

    .line 367
    iput-object v2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 368
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 369
    invoke-virtual {v0, v2}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->mergeInto(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;)V

    .line 371
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 372
    iget v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 373
    :goto_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p1, v2, :cond_1

    .line 374
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 375
    iput p1, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->index:I

    .line 376
    iput v0, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 378
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getInstruction()Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 380
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v2, v0

    move v0, v2

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 386
    :cond_1
    iput-boolean v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return-void

    .line 363
    :cond_2
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V
    .locals 4

    .line 333
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ge p1, v0, :cond_2

    .line 337
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 338
    iput-object v0, p2, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 339
    iget-object v2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    const/4 v3, 0x0

    .line 341
    iput-object v3, v2, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 342
    iput-object p2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 345
    iget v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result p2

    add-int/2addr p2, v0

    add-int/2addr p1, v1

    .line 346
    :goto_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 347
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 348
    iput p2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 350
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getInstruction()Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 352
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v0

    add-int/2addr v0, p2

    move p2, v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 358
    :cond_1
    iput-boolean v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return-void

    .line 334
    :cond_2
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public swapInstructions(II)V
    .locals 6

    .line 390
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ge p1, v0, :cond_2

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    if-ge p2, v0, :cond_2

    .line 393
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 394
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 400
    iget-object v3, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    iput-object v2, v3, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 401
    iget-object v4, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    iput-object v0, v4, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 405
    iput-object v3, v2, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 406
    iput-object v4, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    if-ge p2, p1, :cond_0

    move v5, p2

    move p2, p1

    move p1, v5

    .line 415
    :cond_0
    iget v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr p1, v1

    :goto_0
    if-gt p1, p2, :cond_1

    .line 417
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->instructionList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    .line 418
    iput v2, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->codeAddress:I

    .line 420
    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->instruction:Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 422
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getCodeUnits()I

    move-result v0

    add-int/2addr v2, v0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 425
    :cond_1
    iput-boolean v1, p0, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->fixInstructions:Z

    return-void

    .line 391
    :cond_2
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method
