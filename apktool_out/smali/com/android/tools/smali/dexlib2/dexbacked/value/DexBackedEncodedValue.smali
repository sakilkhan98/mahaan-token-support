.class public abstract Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedEncodedValue;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static readFrom(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;"
        }
    .end annotation

    .line 55
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    .line 58
    :try_start_0
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v1

    and-int/lit8 v2, v1, 0x1f

    ushr-int/lit8 v1, v1, 0x5

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    const/4 v4, 0x6

    const/4 v5, 0x7

    const/4 v6, 0x1

    if-eq v2, v4, :cond_6

    const/4 v4, 0x2

    if-eq v2, v4, :cond_5

    const/4 v4, 0x3

    if-eq v2, v4, :cond_4

    const/4 v7, 0x4

    if-eq v2, v7, :cond_3

    const/16 v7, 0x10

    if-eq v2, v7, :cond_2

    const/16 v7, 0x11

    if-eq v2, v7, :cond_1

    packed-switch v2, :pswitch_data_0

    .line 120
    new-instance p0, Lcom/android/tools/smali/util/ExceptionWithContext;

    const-string p1, "Invalid encoded_value type: 0x%x"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 67
    invoke-direct {p0, v2, p1, v1}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 120
    throw p0

    :catch_0
    move-exception p0

    goto/16 :goto_0

    .line 111
    :pswitch_0
    invoke-static {v1, v6}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    if-ne v1, v6, :cond_0

    move v3, v6

    .line 112
    :cond_0
    invoke-static {v3}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;->forBoolean(Z)Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableBooleanEncodedValue;

    move-result-object p0

    return-object p0

    .line 108
    :pswitch_1
    invoke-static {v1, v3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 109
    sget-object p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableNullEncodedValue;->INSTANCE:Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableNullEncodedValue;

    return-object p0

    .line 105
    :pswitch_2
    invoke-static {v1, v3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 106
    new-instance v1, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;

    invoke-direct {v1, p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-object v1

    .line 102
    :pswitch_3
    invoke-static {v1, v3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 103
    new-instance v1, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;

    invoke-direct {v1, p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-object v1

    .line 99
    :pswitch_4
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 100
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedEnumEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 96
    :pswitch_5
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 97
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedMethodEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedMethodEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 93
    :pswitch_6
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 94
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedFieldEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedFieldEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 90
    :pswitch_7
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 91
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedTypeEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedTypeEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 87
    :pswitch_8
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 88
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedStringEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 114
    :pswitch_9
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 115
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedMethodHandleEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedMethodHandleEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 117
    :pswitch_a
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 118
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;

    invoke-direct {v2, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedMethodTypeEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)V

    return-object v2

    .line 83
    :cond_1
    invoke-static {v1, v5}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 84
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;

    add-int/2addr v1, v6

    .line 85
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSizedRightExtendedLong(I)J

    move-result-wide v1

    .line 84
    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableDoubleEncodedValue;-><init>(D)V

    return-object p0

    .line 79
    :cond_2
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 80
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;

    add-int/2addr v1, v6

    .line 81
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSizedRightExtendedInt(I)I

    move-result p1

    .line 80
    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFloatEncodedValue;-><init>(F)V

    return-object p0

    .line 73
    :cond_3
    invoke-static {v1, v4}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 74
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSizedInt(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableIntEncodedValue;-><init>(I)V

    return-object p0

    .line 70
    :cond_4
    invoke-static {v1, v6}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 71
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSizedSmallUint(I)I

    move-result p1

    int-to-char p1, p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableCharEncodedValue;-><init>(C)V

    return-object p0

    .line 67
    :cond_5
    invoke-static {v1, v6}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 68
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSizedInt(I)I

    move-result p1

    int-to-short p1, p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableShortEncodedValue;-><init>(S)V

    return-object p0

    .line 76
    :cond_6
    invoke-static {v1, v5}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 77
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;

    add-int/2addr v1, v6

    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSizedLong(I)J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableLongEncodedValue;-><init>(J)V

    return-object p0

    .line 64
    :cond_7
    invoke-static {v1, v3}, Lcom/android/tools/smali/dexlib2/util/Preconditions;->checkValueArg(II)V

    .line 65
    new-instance p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readByte()I

    move-result p1

    int-to-byte p1, p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableByteEncodedValue;-><init>(B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 123
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Error while reading encoded value at offset 0x%x"

    invoke-static {p0, v0, p1}, Lcom/android/tools/smali/util/ExceptionWithContext;->withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/tools/smali/util/ExceptionWithContext;

    move-result-object p0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x15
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

.method public static skipFrom(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;)V"
        }
    .end annotation

    .line 128
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    .line 131
    :try_start_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUbyte()I

    move-result v1

    and-int/lit8 v2, v1, 0x1f

    if-eqz v2, :cond_1

    const/4 v3, 0x6

    if-eq v2, v3, :cond_0

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    const/4 v3, 0x4

    if-eq v2, v3, :cond_0

    const/16 v3, 0x10

    if-eq v2, v3, :cond_0

    const/16 v3, 0x11

    if-eq v2, v3, :cond_0

    packed-switch v2, :pswitch_data_0

    .line 164
    new-instance p0, Lcom/android/tools/smali/util/ExceptionWithContext;

    const-string v1, "Invalid encoded_value type: 0x%x"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    .line 67
    invoke-direct {p0, v3, v1, v2}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 164
    throw p0

    :catch_0
    move-exception p0

    goto :goto_0

    :pswitch_0
    return-void

    .line 158
    :pswitch_1
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedAnnotationEncodedValue;->skipFrom(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-void

    .line 155
    :pswitch_2
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/value/DexBackedArrayEncodedValue;->skipFrom(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)V

    return-void

    :cond_0
    :pswitch_3
    ushr-int/lit8 v1, v1, 0x5

    add-int/lit8 v1, v1, 0x1

    .line 152
    invoke-virtual {p0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->moveRelative(I)V

    return-void

    .line 136
    :cond_1
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->skipByte()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 168
    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 167
    const-string v1, "Error while skipping encoded value at offset 0x%x"

    invoke-static {p0, v1, v0}, Lcom/android/tools/smali/util/ExceptionWithContext;->withContext(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)Lcom/android/tools/smali/util/ExceptionWithContext;

    move-result-object p0

    throw p0

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
