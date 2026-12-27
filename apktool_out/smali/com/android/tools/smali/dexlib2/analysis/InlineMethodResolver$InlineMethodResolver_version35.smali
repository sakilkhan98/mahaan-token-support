.class Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;
.super Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InlineMethodResolver_version35"
.end annotation


# instance fields
.field private final inlineMethods:[Lcom/android/tools/smali/dexlib2/iface/Method;


# direct methods
.method public constructor <init>()V
    .locals 18

    .line 83
    invoke-direct/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;-><init>()V

    .line 84
    const-string v0, "V"

    const/16 v1, 0x8

    .line 85
    const-string v2, "Lorg/apache/harmony/dalvik/NativeTestTarget;"

    const-string v3, "emptyInlineMethod"

    const-string v4, ""

    invoke-static {v1, v2, v3, v4, v0}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    const-string v2, "C"

    const/4 v3, 0x1

    .line 86
    const-string v5, "Ljava/lang/String;"

    const-string v6, "charAt"

    const-string v7, "I"

    invoke-static {v3, v5, v6, v7, v2}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v2

    const-string v6, "compareTo"

    .line 87
    invoke-static {v3, v5, v6, v5, v7}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v6

    const-string v8, "Ljava/lang/Object;"

    const-string v9, "Z"

    .line 88
    const-string v10, "equals"

    invoke-static {v3, v5, v10, v8, v9}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v8

    const-string v9, "length"

    .line 89
    invoke-static {v3, v5, v9, v4, v7}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v4

    .line 90
    const-string v5, "Ljava/lang/Math;"

    const-string v9, "abs"

    invoke-static {v1, v5, v9, v7, v7}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v10

    const-string v11, "J"

    .line 91
    invoke-static {v1, v5, v9, v11, v11}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v11

    const-string v12, "F"

    .line 92
    invoke-static {v1, v5, v9, v12, v12}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v12

    .line 93
    const-string v13, "D"

    invoke-static {v1, v5, v9, v13, v13}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v9

    .line 94
    const-string v14, "min"

    const-string v15, "II"

    invoke-static {v1, v5, v14, v15, v7}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v14

    move/from16 v16, v3

    const-string v3, "max"

    .line 95
    invoke-static {v1, v5, v3, v15, v7}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v3

    const-string v7, "sqrt"

    .line 96
    invoke-static {v1, v5, v7, v13, v13}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v7

    const-string v15, "cos"

    .line 97
    invoke-static {v1, v5, v15, v13, v13}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v15

    move-object/from16 v17, v0

    const-string v0, "sin"

    .line 98
    invoke-static {v1, v5, v0, v13, v13}, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver;->access$000(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    const/16 v5, 0xe

    new-array v5, v5, [Lcom/android/tools/smali/dexlib2/iface/Method;

    const/4 v13, 0x0

    aput-object v17, v5, v13

    aput-object v2, v5, v16

    const/4 v2, 0x2

    aput-object v6, v5, v2

    const/4 v2, 0x3

    aput-object v8, v5, v2

    const/4 v2, 0x4

    aput-object v4, v5, v2

    const/4 v2, 0x5

    aput-object v10, v5, v2

    const/4 v2, 0x6

    aput-object v11, v5, v2

    const/4 v2, 0x7

    aput-object v12, v5, v2

    aput-object v9, v5, v1

    const/16 v1, 0x9

    aput-object v14, v5, v1

    const/16 v1, 0xa

    aput-object v3, v5, v1

    const/16 v1, 0xb

    aput-object v7, v5, v1

    const/16 v1, 0xc

    aput-object v15, v5, v1

    const/16 v1, 0xd

    aput-object v0, v5, v1

    move-object/from16 v0, p0

    iput-object v5, v0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;->inlineMethods:[Lcom/android/tools/smali/dexlib2/iface/Method;

    return-void
.end method


# virtual methods
.method public resolveExecuteInline(Lcom/android/tools/smali/dexlib2/analysis/AnalyzedInstruction;)Lcom/android/tools/smali/dexlib2/iface/Method;
    .locals 1

    .line 105
    iget-object p1, p1, Lcom/android/tools/smali/dexlib2/analysis/AnalyzedInstruction;->instruction:Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;

    .line 106
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/instruction/InlineIndexInstruction;->getInlineIndex()I

    move-result p1

    if-ltz p1, :cond_0

    .line 108
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/InlineMethodResolver$InlineMethodResolver_version35;->inlineMethods:[Lcom/android/tools/smali/dexlib2/iface/Method;

    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 111
    aget-object p0, p0, p1

    return-object p0

    .line 109
    :cond_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Invalid inline index: "

    .line 0
    invoke-static {v0, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 109
    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
