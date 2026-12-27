.class Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;
.super Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InlineMethodResolver_version36"
.end annotation


# instance fields
.field private final fastIndexOfMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

.field private final indexOfIIMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

.field private final indexOfIMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

.field private final inlineMethods:[Lcom/android/tools/smali/dexlib2/iface/Method;

.field private final isEmptyMethod:Lcom/android/tools/smali/dexlib2/iface/Method;


# direct methods
.method public constructor <init>()V
    .locals 35

    move-object/from16 v0, p0

    .line 123
    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;-><init>()V

    const/4 v1, 0x1

    .line 128
    const-string v2, "Ljava/lang/String;"

    const-string v3, "indexOf"

    const-string v4, "I"

    invoke-static {v1, v2, v3, v4, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v5

    iput-object v5, v0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 129
    const-string v5, "II"

    invoke-static {v1, v2, v3, v5, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v3

    iput-object v3, v0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIIMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 132
    const-string v3, "fastIndexOf"

    const/4 v6, 0x2

    invoke-static {v6, v2, v3, v5, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v3

    iput-object v3, v0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->fastIndexOfMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 133
    const-string v3, "isEmpty"

    const-string v7, ""

    const-string v8, "Z"

    invoke-static {v1, v2, v3, v7, v8}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v3

    iput-object v3, v0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->isEmptyMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 135
    const-string v3, "emptyInlineMethod"

    const-string v9, "V"

    const/16 v10, 0x8

    .line 136
    const-string v11, "Lorg/apache/harmony/dalvik/NativeTestTarget;"

    invoke-static {v10, v11, v3, v7, v9}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v3

    const-string v9, "charAt"

    const-string v11, "C"

    .line 137
    invoke-static {v1, v2, v9, v4, v11}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    const-string v11, "compareTo"

    .line 138
    invoke-static {v1, v2, v11, v2, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v11

    const-string v12, "equals"

    const-string v13, "Ljava/lang/Object;"

    .line 139
    invoke-static {v1, v2, v12, v13, v8}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v8

    const-string v12, "length"

    .line 146
    invoke-static {v1, v2, v12, v7, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v2

    .line 147
    const-string v7, "Ljava/lang/Math;"

    const-string v12, "abs"

    invoke-static {v10, v7, v12, v4, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v13

    .line 148
    const-string v14, "J"

    invoke-static {v10, v7, v12, v14, v14}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v15

    move/from16 v16, v1

    .line 149
    const-string v1, "F"

    invoke-static {v10, v7, v12, v1, v1}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v17

    move/from16 v18, v6

    .line 150
    const-string v6, "D"

    invoke-static {v10, v7, v12, v6, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v19

    move-object/from16 v20, v2

    .line 151
    const-string v2, "min"

    invoke-static {v10, v7, v2, v5, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v21

    move-object/from16 v22, v3

    .line 152
    const-string v3, "max"

    invoke-static {v10, v7, v3, v5, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v23

    move-object/from16 v24, v8

    .line 153
    const-string v8, "sqrt"

    invoke-static {v10, v7, v8, v6, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v25

    move-object/from16 v26, v9

    const-string v9, "cos"

    .line 154
    invoke-static {v10, v7, v9, v6, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    move-object/from16 v27, v9

    const-string v9, "sin"

    .line 155
    invoke-static {v10, v7, v9, v6, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v7

    const-string v9, "floatToIntBits"

    move-object/from16 v28, v7

    .line 156
    const-string v7, "Ljava/lang/Float;"

    invoke-static {v10, v7, v9, v1, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    move-object/from16 v29, v9

    const-string v9, "floatToRawIntBits"

    .line 157
    invoke-static {v10, v7, v9, v1, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    move-object/from16 v30, v9

    const-string v9, "intBitsToFloat"

    .line 158
    invoke-static {v10, v7, v9, v4, v1}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v7

    const-string v9, "doubleToLongBits"

    move-object/from16 v31, v7

    .line 159
    const-string v7, "Ljava/lang/Double;"

    invoke-static {v10, v7, v9, v6, v14}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    move-object/from16 v32, v9

    const-string v9, "doubleToRawLongBits"

    .line 160
    invoke-static {v10, v7, v9, v6, v14}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    move-object/from16 v33, v9

    const-string v9, "longBitsToDouble"

    .line 161
    invoke-static {v10, v7, v9, v14, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v7

    .line 162
    const-string v9, "Ljava/lang/StrictMath;"

    invoke-static {v10, v9, v12, v4, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v34

    .line 163
    invoke-static {v10, v9, v12, v14, v14}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v14

    .line 164
    invoke-static {v10, v9, v12, v1, v1}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v1

    .line 165
    invoke-static {v10, v9, v12, v6, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v12

    .line 166
    invoke-static {v10, v9, v2, v5, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v2

    .line 167
    invoke-static {v10, v9, v3, v5, v4}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v3

    .line 168
    invoke-static {v10, v9, v8, v6, v6}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v4

    const/16 v5, 0x1d

    new-array v5, v5, [Lcom/android/tools/smali/dexlib2/iface/Method;

    const/4 v6, 0x0

    aput-object v22, v5, v6

    aput-object v26, v5, v16

    aput-object v11, v5, v18

    const/4 v6, 0x3

    aput-object v24, v5, v6

    const/4 v6, 0x4

    const/4 v8, 0x0

    aput-object v8, v5, v6

    const/4 v6, 0x5

    aput-object v8, v5, v6

    const/4 v6, 0x6

    aput-object v20, v5, v6

    const/4 v6, 0x7

    aput-object v13, v5, v6

    aput-object v15, v5, v10

    const/16 v6, 0x9

    aput-object v17, v5, v6

    const/16 v6, 0xa

    aput-object v19, v5, v6

    const/16 v6, 0xb

    aput-object v21, v5, v6

    const/16 v6, 0xc

    aput-object v23, v5, v6

    const/16 v6, 0xd

    aput-object v25, v5, v6

    const/16 v6, 0xe

    aput-object v27, v5, v6

    const/16 v6, 0xf

    aput-object v28, v5, v6

    const/16 v6, 0x10

    aput-object v29, v5, v6

    const/16 v6, 0x11

    aput-object v30, v5, v6

    const/16 v6, 0x12

    aput-object v31, v5, v6

    const/16 v6, 0x13

    aput-object v32, v5, v6

    const/16 v6, 0x14

    aput-object v33, v5, v6

    const/16 v6, 0x15

    aput-object v7, v5, v6

    const/16 v6, 0x16

    aput-object v34, v5, v6

    const/16 v6, 0x17

    aput-object v14, v5, v6

    const/16 v6, 0x18

    aput-object v1, v5, v6

    const/16 v1, 0x19

    aput-object v12, v5, v1

    const/16 v1, 0x1a

    aput-object v2, v5, v1

    const/16 v1, 0x1b

    aput-object v3, v5, v1

    const/16 v1, 0x1c

    aput-object v4, v5, v1

    iput-object v5, v0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->inlineMethods:[Lcom/android/tools/smali/dexlib2/iface/Method;

    return-void
.end method


# virtual methods
.method public resolveExecuteInline(Lcom/android/tools/smali/dexlib2/analysis/AnalyzedInstruction;)Lcom/android/tools/smali/dexlib2/iface/Method;
    .locals 5

    .line 175
    iget-object p1, p1, Lcom/android/tools/smali/dexlib2/analysis/AnalyzedInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;

    .line 176
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result v0

    if-ltz v0, :cond_6

    .line 178
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->inlineMethods:[Lcom/android/tools/smali/dexlib2/iface/Method;

    array-length v2, v1

    if-ge v0, v2, :cond_6

    const/4 v2, 0x4

    .line 182
    const-string v3, "Could not determine the correct inline method to use"

    const/4 v4, 0x3

    if-ne v0, v2, :cond_2

    .line 183
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 185
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    return-object p0

    :cond_0
    if-ne p1, v4, :cond_1

    .line 187
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->fastIndexOfMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    return-object p0

    .line 189
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    const/4 v2, 0x5

    if-ne v0, v2, :cond_5

    .line 192
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result p1

    if-ne p1, v4, :cond_3

    .line 194
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->indexOfIIMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    return-object p0

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    .line 196
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version36;->isEmptyMethod:Lcom/android/tools/smali/dexlib2/iface/Method;

    return-object p0

    .line 198
    :cond_4
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 202
    :cond_5
    aget-object p0, v1, v0

    return-object p0

    .line 179
    :cond_6
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Invalid method index: "

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 179
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
