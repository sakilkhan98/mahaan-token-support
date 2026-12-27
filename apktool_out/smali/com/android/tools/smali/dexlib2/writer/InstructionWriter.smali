.class public Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StringRef::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;",
        "TypeRef::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;",
        "FieldRefKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;",
        "MethodRefKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
        "ProtoRefKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;",
        "MethodHandleKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
        "CallSiteKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/CallSiteSection<",
            "TCallSiteKey;*>;"
        }
    .end annotation
.end field

.field private final fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;"
        }
    .end annotation
.end field

.field private final methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;"
        }
    .end annotation
.end field

.field private final methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;"
        }
    .end annotation
.end field

.field private final opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

.field private final protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;"
        }
    .end annotation
.end field

.field private final stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/StringSection<",
            "*TStringRef;>;"
        }
    .end annotation
.end field

.field private final switchElementComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;",
            ">;"
        }
    .end annotation
.end field

.field private final typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/TypeSection<",
            "**TTypeRef;>;"
        }
    .end annotation
.end field

.field private final writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/StringSection;Lcom/android/tools/smali/dexlib2/writer/TypeSection;Lcom/android/tools/smali/dexlib2/writer/FieldSection;Lcom/android/tools/smali/dexlib2/writer/MethodSection;Lcom/android/tools/smali/dexlib2/writer/ProtoSection;Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/Opcodes;",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Lcom/android/tools/smali/dexlib2/writer/StringSection<",
            "*TStringRef;>;",
            "Lcom/android/tools/smali/dexlib2/writer/TypeSection<",
            "**TTypeRef;>;",
            "Lcom/android/tools/smali/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;",
            "Lcom/android/tools/smali/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;",
            "Lcom/android/tools/smali/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;",
            "Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;",
            "Lcom/android/tools/smali/dexlib2/writer/CallSiteSection<",
            "TCallSiteKey;*>;)V"
        }
    .end annotation

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 554
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter$1;-><init>(Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->switchElementComparator:Ljava/util/Comparator;

    .line 137
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    .line 138
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    .line 139
    iput-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    .line 140
    iput-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    .line 141
    iput-object p5, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    .line 142
    iput-object p6, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    .line 143
    iput-object p7, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    .line 144
    iput-object p8, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    .line 145
    iput-object p9, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    return-void
.end method

.method private getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    invoke-virtual {v0, p1}, Lcom/android/tools/smali/dexlib2/Opcodes;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)Ljava/lang/Short;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {v0}, Ljava/lang/Short;->shortValue()S

    move-result p0

    return p0

    .line 151
    :cond_0
    iget-object p1, p1, Lcom/android/tools/smali/dexlib2/Opcode;->name:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string v0, "Instruction %s is invalid for api %d"

    invoke-static {p1, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method private getReference2Index(Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;)I
    .locals 1

    .line 589
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;->getReferenceType2()I

    move-result v0

    .line 590
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;->getReference2()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    .line 589
    invoke-direct {p0, v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)I

    move-result p0

    return p0
.end method

.method private getReferenceIndex(ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 610
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string p2, "Unknown reference type: %d"

    invoke-static {p1, p2, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0

    .line 606
    :pswitch_0
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 608
    :pswitch_1
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 604
    :pswitch_2
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 598
    :pswitch_3
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 596
    :pswitch_4
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 602
    :pswitch_5
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/TypeSection;->getItemIndex(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)I

    move-result p0

    return p0

    .line 600
    :pswitch_6
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/StringSection;->getItemIndex(Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)I

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I
    .locals 1

    .line 584
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReferenceType()I

    move-result v0

    .line 585
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p1

    .line 584
    invoke-direct {p0, v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)I

    move-result p0

    return p0
.end method

.method public static makeInstructionWriter(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/StringSection;Lcom/android/tools/smali/dexlib2/writer/TypeSection;Lcom/android/tools/smali/dexlib2/writer/FieldSection;Lcom/android/tools/smali/dexlib2/writer/MethodSection;Lcom/android/tools/smali/dexlib2/writer/ProtoSection;Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;)Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<StringRef::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;",
            "TypeRef::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;",
            "FieldRefKey::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;",
            "MethodRefKey::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            "ProtoRefKey::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;",
            "MethodHandleKey::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
            "CallSiteKey::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;",
            ">(",
            "Lcom/android/tools/smali/dexlib2/Opcodes;",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Lcom/android/tools/smali/dexlib2/writer/StringSection<",
            "*TStringRef;>;",
            "Lcom/android/tools/smali/dexlib2/writer/TypeSection<",
            "**TTypeRef;>;",
            "Lcom/android/tools/smali/dexlib2/writer/FieldSection<",
            "**TFieldRefKey;*>;",
            "Lcom/android/tools/smali/dexlib2/writer/MethodSection<",
            "***TMethodRefKey;*>;",
            "Lcom/android/tools/smali/dexlib2/writer/ProtoSection<",
            "**TProtoRefKey;*>;",
            "Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection<",
            "TMethodHandleKey;**>;",
            "Lcom/android/tools/smali/dexlib2/writer/CallSiteSection<",
            "TCallSiteKey;*>;)",
            "Lcom/android/tools/smali/dexlib2/writer/InstructionWriter<",
            "TStringRef;TTypeRef;TFieldRefKey;TMethodRefKey;TProtoRefKey;TMethodHandleKey;TCallSiteKey;>;"
        }
    .end annotation

    .line 122
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/StringSection;Lcom/android/tools/smali/dexlib2/writer/TypeSection;Lcom/android/tools/smali/dexlib2/writer/FieldSection;Lcom/android/tools/smali/dexlib2/writer/MethodSection;Lcom/android/tools/smali/dexlib2/writer/ProtoSection;Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;)V

    return-object v0
.end method

.method private static packNibbles(II)I
    .locals 0

    shl-int/lit8 p1, p1, 0x4

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;)V
    .locals 5

    .line 501
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 502
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 503
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;->getArrayElements()Ljava/util/List;

    move-result-object v0

    .line 504
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 505
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;->getElementWidth()I

    move-result p1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const/16 v2, 0x8

    if-eq p1, v2, :cond_0

    goto :goto_4

    .line 522
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 523
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeLong(J)V

    goto :goto_0

    .line 517
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 518
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    .line 512
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 513
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->shortValue()S

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V

    goto :goto_2

    .line 507
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    .line 508
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-virtual {v0}, Ljava/lang/Number;->byteValue()B

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    goto :goto_3

    .line 527
    :cond_4
    :goto_4
    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p1

    and-int/2addr p1, v1

    if-eqz p1, :cond_5

    .line 528
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    return-void

    :catch_0
    move-exception p0

    .line 531
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10t;)V
    .locals 2

    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 159
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 161
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10x;)V
    .locals 1

    .line 167
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 168
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 170
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11n;)V
    .locals 2

    .line 176
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 177
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 179
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11x;)V
    .locals 2

    .line 185
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 186
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 188
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction12x;)V
    .locals 2

    .line 194
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 195
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 197
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;)V
    .locals 2

    .line 203
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 204
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VerificationErrorInstruction;->getVerificationError()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 205
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 207
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20t;)V
    .locals 2

    .line 213
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 214
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 215
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 217
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21c;)V
    .locals 2

    .line 223
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 224
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 225
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 227
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;)V
    .locals 2

    .line 233
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 234
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 235
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/HatLiteralInstruction;->getHatLiteral()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 237
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;)V
    .locals 2

    .line 243
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 244
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 245
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/HatLiteralInstruction;->getHatLiteral()S

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 247
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21s;)V
    .locals 2

    .line 253
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 254
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 255
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 257
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21t;)V
    .locals 2

    .line 263
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 264
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 265
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 267
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22b;)V
    .locals 2

    .line 273
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 274
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 275
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 276
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 278
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;)V
    .locals 3

    .line 284
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 285
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 286
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 288
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;)V
    .locals 3

    .line 294
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 295
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 296
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FieldOffsetInstruction;->getFieldOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 298
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22s;)V
    .locals 3

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 305
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 306
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 308
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22t;)V
    .locals 3

    .line 314
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 315
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 316
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeShort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 318
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22x;)V
    .locals 2

    .line 324
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 325
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 326
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 328
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction23x;)V
    .locals 2

    .line 334
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 335
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 336
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 337
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/ThreeRegisterInstruction;->getRegisterC()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 339
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction30t;)V
    .locals 2

    .line 345
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 346
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 347
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 349
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31c;)V
    .locals 2

    .line 355
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 356
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 357
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 359
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31i;)V
    .locals 2

    .line 365
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 366
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 367
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/NarrowLiteralInstruction;->getNarrowLiteral()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 369
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31t;)V
    .locals 2

    .line 375
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 376
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 377
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OffsetInstruction;->getCodeOffset()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 379
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction32x;)V
    .locals 2

    .line 385
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 386
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 387
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 388
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/TwoRegisterInstruction;->getRegisterB()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 390
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35c;)V
    .locals 3

    .line 396
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 397
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 398
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 399
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 400
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 402
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35mi;)V
    .locals 3

    .line 408
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 409
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 410
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 411
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 412
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 414
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35ms;)V
    .locals 3

    .line 420
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 421
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 422
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VtableIndexInstruction;->getVtableIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 423
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 424
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 426
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rc;)V
    .locals 2

    .line 432
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 433
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 434
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 435
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 437
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rmi;)V
    .locals 2

    .line 443
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 444
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 445
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 446
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 448
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rms;)V
    .locals 2

    .line 455
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 456
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 457
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VtableIndexInstruction;->getVtableIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 458
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 460
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;)V
    .locals 3

    .line 466
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 467
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 468
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 469
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 470
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v1

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->packNibbles(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 471
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReference2Index(Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 473
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;)V
    .locals 2

    .line 479
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 480
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 481
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReferenceIndex(Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 482
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 483
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getReference2Index(Lcom/android/tools/smali/dexlib2/iface/instruction/DualReferenceInstruction;)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 485
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;)V
    .locals 2

    .line 491
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 492
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 493
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/WideLiteralInstruction;->getWideLiteral()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeLong(J)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 495
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;)V
    .locals 3

    .line 562
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 563
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v2

    shr-int/lit8 v2, v2, 0x8

    invoke-virtual {v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 564
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p1

    .line 565
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 566
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 569
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    if-nez v0, :cond_0

    .line 567
    :try_start_1
    invoke-virtual {v2, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void

    .line 569
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 570
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    .line 571
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception p0

    .line 575
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method public write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;)V
    .locals 3

    .line 537
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 538
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)S

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 540
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchPayload;->getSwitchElements()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->switchElementComparator:Ljava/util/Comparator;

    .line 539
    invoke-static {p1, v0}, Lcom/android/tools/smali/util/Hex;->immutableSortedCopy(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    .line 542
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 543
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    .line 544
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v1

    invoke-virtual {v2, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_0

    .line 546
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    .line 547
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->writer:Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getOffset()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_1
    return-void

    :catch_0
    move-exception p0

    .line 550
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method
