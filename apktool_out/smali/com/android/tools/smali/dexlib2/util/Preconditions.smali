.class public Lcom/android/tools/smali/dexlib2/util/Preconditions;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static check35cAnd45ccRegisterCount(I)I
    .locals 1

    if-ltz p0, :cond_0

    const/4 v0, 0x5

    if-gt p0, v0, :cond_0

    return p0

    .line 141
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid register count: %d. Must be between 0 and 5, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkArrayPayloadElementWidth(I)I
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/16 v0, 0x8

    if-ne p0, v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Not a valid element width: %d"

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    :cond_1
    :goto_0
    return p0
.end method

.method public static checkArrayPayloadElements(ILjava/util/List;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<",
            "L::Ljava/util/List<",
            "+",
            "Ljava/lang/Number;",
            ">;>(IT",
            "L;",
            ")T",
            "L;"
        }
    .end annotation

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const-wide/32 v0, 0xffff

    const-wide/16 v2, -0x8000

    goto :goto_0

    :cond_0
    mul-int/lit8 v0, p0, 0x8

    add-int/lit8 v0, v0, -0x1

    const-wide/16 v1, 0x1

    shl-long v3, v1, v0

    sub-long/2addr v3, v1

    neg-long v5, v3

    sub-long v0, v5, v1

    move-wide v8, v3

    move-wide v2, v0

    move-wide v0, v8

    .line 247
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    .line 248
    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    cmp-long v6, v6, v2

    if-ltz v6, :cond_1

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    cmp-long v6, v6, v0

    if-gtz v6, :cond_1

    goto :goto_1

    .line 251
    :cond_1
    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 250
    const-string p1, "%d does not fit into a %d-byte signed integer"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return-object p0

    :cond_2
    return-object p1
.end method

.method public static checkByteCodeOffset(I)I
    .locals 1

    const/16 v0, -0x80

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7f

    if-gt p0, v0, :cond_0

    return p0

    .line 125
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid code offset: %d. Must be between -128 and 127, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkByteLiteral(I)I
    .locals 1

    const/16 v0, -0x80

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7f

    if-gt p0, v0, :cond_0

    return p0

    .line 93
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid literal value: %d. Must be between -128 and 127, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkByteRegister(I)I
    .locals 1

    and-int/lit16 v0, p0, -0x100

    if-nez v0, :cond_0

    return p0

    .line 69
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid register: v%d. Must be between v0 and v255, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkFieldOffset(I)I
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0xffff

    if-gt p0, v0, :cond_0

    return p0

    .line 171
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 170
    const-string v0, "Invalid field offset: 0x%x. Must be between 0x0000 and 0xFFFF inclusive"

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkFormat(Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Format;)V
    .locals 3

    .line 52
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    if-ne v0, p1, :cond_0

    return-void

    .line 53
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->name:Ljava/lang/String;

    .line 54
    invoke-virtual {p1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid opcode "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 53
    const-string p0, " for "

    .line 54
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static checkInlineIndex(I)I
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0xffff

    if-gt p0, v0, :cond_0

    return p0

    .line 187
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid inline index: %d. Must be between 0 and 65535, inclusive"

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkIntegerHatLiteral(I)I
    .locals 1

    const v0, 0xffff

    and-int/2addr v0, p0

    if-nez v0, :cond_0

    return p0

    .line 109
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid literal value: %d. Low 16 bits must be zeroed out."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkLongHatLiteral(J)J
    .locals 4

    const-wide v0, 0xffffffffffffL

    and-long/2addr v0, p0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    return-wide p0

    .line 117
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid literal value: %d. Low 48 bits must be zeroed out."

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    return-wide v2
.end method

.method public static checkNibbleLiteral(I)I
    .locals 1

    const/4 v0, -0x8

    if-lt p0, v0, :cond_0

    const/4 v0, 0x7

    if-gt p0, v0, :cond_0

    return p0

    .line 85
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid literal value: %d. Must be between -8 and 7, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkNibbleRegister(I)I
    .locals 1

    and-int/lit8 v0, p0, -0x10

    if-nez v0, :cond_0

    return p0

    .line 61
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid register: v%d. Must be between v0 and v15, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkReference(ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lcom/android/tools/smali/dexlib2/iface/reference/Reference;",
            ">(ITT;)TT;"
        }
    .end annotation

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    .line 296
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Not a valid reference type: %d"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    .line 286
    :pswitch_0
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    if-eqz p0, :cond_0

    return-object p1

    .line 287
    :cond_0
    const-string p0, "Invalid reference type, expecting a method handle reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    .line 291
    :pswitch_1
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    if-eqz p0, :cond_1

    return-object p1

    .line 292
    :cond_1
    const-string p0, "Invalid reference type, expecting a call site reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    .line 281
    :pswitch_2
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    if-eqz p0, :cond_2

    return-object p1

    .line 282
    :cond_2
    const-string p0, "Invalid reference type, expecting a method proto reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    .line 276
    :pswitch_3
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz p0, :cond_3

    return-object p1

    .line 277
    :cond_3
    const-string p0, "Invalid reference type, expecting a method reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    .line 271
    :pswitch_4
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    if-eqz p0, :cond_4

    return-object p1

    .line 272
    :cond_4
    const-string p0, "Invalid reference type, expecting a field reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    .line 266
    :pswitch_5
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    if-eqz p0, :cond_5

    return-object p1

    .line 267
    :cond_5
    const-string p0, "Invalid reference type, expecting a type reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    .line 261
    :pswitch_6
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    if-eqz p0, :cond_6

    return-object p1

    .line 262
    :cond_6
    const-string p0, "Invalid reference type, expecting a string reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0

    nop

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

.method public static checkRegisterRangeCount(I)I
    .locals 1

    and-int/lit16 v0, p0, -0x100

    if-nez v0, :cond_0

    return p0

    .line 149
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid register count: %d. Must be between 0 and 255, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkSequentialOrderedKeys(Ljava/util/Collection;)Ljava/util/Collection;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<C::",
            "Ljava/util/Collection<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;",
            ">;>(TC;)TC;"
        }
    .end annotation

    .line 203
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;

    .line 204
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchElement;->getKey()I

    move-result v3

    if-eqz v2, :cond_1

    .line 205
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 206
    :cond_0
    const-string p0, "SwitchElement set is not sequential and ordered"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v1

    .line 209
    :cond_1
    :goto_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    goto :goto_0

    :cond_2
    return-object p0
.end method

.method public static checkShortCodeOffset(I)I
    .locals 1

    const/16 v0, -0x8000

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7fff

    if-gt p0, v0, :cond_0

    return p0

    .line 133
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid code offset: %d. Must be between -32768 and 32767, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkShortLiteral(I)I
    .locals 1

    const/16 v0, -0x8000

    if-lt p0, v0, :cond_0

    const/16 v0, 0x7fff

    if-gt p0, v0, :cond_0

    return p0

    .line 101
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid literal value: %d. Must be between -32768 and 32767, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkShortRegister(I)I
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr v0, p0

    if-nez v0, :cond_0

    return p0

    .line 77
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid register: v%d. Must be between v0 and v65535, inclusive."

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkValueArg(II)V
    .locals 0

    if-le p0, p1, :cond_1

    if-nez p1, :cond_0

    .line 159
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 158
    const-string p1, "Invalid value_arg value %d for an encoded_value. Expecting 0"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 163
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 162
    const-string p1, "Invalid value_arg value %d for an encoded_value. Expecting 0..%d, inclusive"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static checkVerificationError(I)I
    .locals 1

    .line 193
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/VerificationError;->isValidVerificationError(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return p0

    .line 196
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 195
    const-string v0, "Invalid verification error value: %d. Must be between 1 and 9, inclusive"

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static checkVtableIndex(I)I
    .locals 1

    if-ltz p0, :cond_0

    const v0, 0xffff

    if-gt p0, v0, :cond_0

    return p0

    .line 179
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid vtable index: %d. Must be between 0 and 65535, inclusive"

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method
