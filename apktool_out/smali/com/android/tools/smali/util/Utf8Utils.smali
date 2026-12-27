.class public abstract Lcom/android/tools/smali/util/Utf8Utils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final localBuffer:Lcom/android/tools/smali/util/Utf8Utils$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 69
    new-instance v0, Lcom/android/tools/smali/util/Utf8Utils$1;

    .line 70
    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    .line 69
    sput-object v0, Lcom/android/tools/smali/util/Utf8Utils;->localBuffer:Lcom/android/tools/smali/util/Utf8Utils$1;

    return-void
.end method

.method public static throwBadUtf8(II)V
    .locals 7

    .line 283
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bad utf-8 byte "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->u1(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " at offset "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x8

    .line 64
    new-array v2, p0, [C

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p0, :cond_0

    rsub-int/lit8 v4, v3, 0x7

    and-int/lit8 v5, p1, 0xf

    const/16 v6, 0x10

    .line 66
    invoke-static {v5, v6}, Ljava/lang/Character;->forDigit(II)C

    move-result v5

    aput-char v5, v2, v4

    shr-int/lit8 p1, p1, 0x4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 70
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v2}, Ljava/lang/String;-><init>([C)V

    .line 284
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static utf8BytesWithUtf16LengthToString([BII[I)Ljava/lang/String;
    .locals 12

    .line 193
    sget-object v0, Lcom/android/tools/smali/util/Utf8Utils;->localBuffer:Lcom/android/tools/smali/util/Utf8Utils$1;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [C

    if-eqz v1, :cond_0

    .line 194
    array-length v2, v1

    if-ge v2, p2, :cond_1

    .line 195
    :cond_0
    new-array v1, p2, [C

    .line 196
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    :cond_1
    const/4 v0, 0x0

    move v2, p1

    move v3, v0

    :goto_0
    if-lez p2, :cond_9

    .line 202
    aget-byte v4, p0, v2

    and-int/lit16 v5, v4, 0xff

    shr-int/lit8 v6, v5, 0x4

    const/4 v7, 0x0

    const/16 v8, 0x80

    packed-switch v6, :pswitch_data_0

    .line 259
    :pswitch_0
    invoke-static {v5, v2}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    :pswitch_1
    add-int/lit8 v5, v2, 0x1

    .line 236
    aget-byte v6, p0, v5

    and-int/lit16 v9, v6, 0xff

    and-int/lit16 v10, v6, 0xc0

    if-ne v10, v8, :cond_4

    add-int/lit8 v5, v2, 0x2

    .line 240
    aget-byte v9, p0, v5

    and-int/lit16 v10, v9, 0xff

    and-int/lit16 v11, v9, 0xc0

    if-ne v11, v8, :cond_3

    and-int/lit8 v4, v4, 0xf

    shl-int/lit8 v4, v4, 0xc

    and-int/lit8 v6, v6, 0x3f

    shl-int/lit8 v6, v6, 0x6

    or-int/2addr v4, v6

    and-int/lit8 v6, v9, 0x3f

    or-int/2addr v4, v6

    const/16 v6, 0x800

    if-lt v4, v6, :cond_2

    int-to-char v4, v4

    add-int/lit8 v2, v2, 0x3

    goto :goto_2

    .line 251
    :cond_2
    invoke-static {v10, v5}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    .line 242
    :cond_3
    invoke-static {v10, v5}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    .line 238
    :cond_4
    invoke-static {v9, v5}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    :pswitch_2
    add-int/lit8 v5, v2, 0x1

    .line 218
    aget-byte v6, p0, v5

    and-int/lit16 v9, v6, 0xff

    and-int/lit16 v10, v6, 0xc0

    if-ne v10, v8, :cond_7

    and-int/lit8 v4, v4, 0x1f

    shl-int/lit8 v4, v4, 0x6

    and-int/lit8 v6, v6, 0x3f

    or-int/2addr v4, v6

    if-eqz v4, :cond_6

    if-lt v4, v8, :cond_5

    goto :goto_1

    .line 228
    :cond_5
    invoke-static {v9, v5}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    :cond_6
    :goto_1
    int-to-char v4, v4

    add-int/lit8 v2, v2, 0x2

    goto :goto_2

    .line 220
    :cond_7
    invoke-static {v9, v5}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    :pswitch_3
    if-eqz v5, :cond_8

    int-to-char v4, v5

    add-int/lit8 v2, v2, 0x1

    .line 262
    :goto_2
    aput-char v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 210
    :cond_8
    invoke-static {v5, v2}, Lcom/android/tools/smali/util/Utf8Utils;->throwBadUtf8(II)V

    throw v7

    .line 266
    :cond_9
    array-length p0, p3

    if-lez p0, :cond_a

    sub-int/2addr v2, p1

    .line 267
    aput v2, p3, v0

    .line 268
    aput v2, p3, v0

    .line 270
    :cond_a
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1, v0, v3}, Ljava/lang/String;-><init>([CII)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
