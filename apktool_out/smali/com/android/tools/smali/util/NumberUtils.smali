.class public abstract Lcom/android/tools/smali/util/NumberUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final canonicalDoubleNaN:J

.field public static final canonicalFloatNaN:I

.field public static final eDouble:J

.field public static final eFloat:I

.field public static final format:Ljava/text/DecimalFormat;

.field public static final maxDouble:J

.field public static final maxFloat:I

.field public static final piDouble:J

.field public static final piFloat:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 36
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    sput v0, Lcom/android/tools/smali/util/NumberUtils;->canonicalFloatNaN:I

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 37
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    sput v0, Lcom/android/tools/smali/util/NumberUtils;->maxFloat:I

    const v0, 0x40490fdb    # (float)Math.PI

    .line 38
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    sput v0, Lcom/android/tools/smali/util/NumberUtils;->piFloat:I

    const v0, 0x402df854    # (float)Math.E

    .line 39
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    sput v0, Lcom/android/tools/smali/util/NumberUtils;->eFloat:I

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    .line 41
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide v0

    sput-wide v0, Lcom/android/tools/smali/util/NumberUtils;->canonicalDoubleNaN:J

    const-wide v0, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .line 42
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    sput-wide v0, Lcom/android/tools/smali/util/NumberUtils;->maxDouble:J

    const-wide v0, 0x400921fb54442d18L    # Math.PI

    .line 43
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    sput-wide v0, Lcom/android/tools/smali/util/NumberUtils;->piDouble:J

    const-wide v0, 0x4005bf0a8b145769L    # Math.E

    .line 44
    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    sput-wide v0, Lcom/android/tools/smali/util/NumberUtils;->eDouble:J

    .line 46
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.####################E0"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/android/tools/smali/util/NumberUtils;->format:Ljava/text/DecimalFormat;

    return-void
.end method

.method public static isLikelyDouble(J)Z
    .locals 5

    .line 102
    sget-wide v0, Lcom/android/tools/smali/util/NumberUtils;->canonicalDoubleNaN:J

    cmp-long v0, p0, v0

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    sget-wide v2, Lcom/android/tools/smali/util/NumberUtils;->maxDouble:J

    cmp-long v0, p0, v2

    if-eqz v0, :cond_6

    sget-wide v2, Lcom/android/tools/smali/util/NumberUtils;->piDouble:J

    cmp-long v0, p0, v2

    if-eqz v0, :cond_6

    sget-wide v2, Lcom/android/tools/smali/util/NumberUtils;->eDouble:J

    cmp-long v0, p0, v2

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const-wide v2, 0x7fffffffffffffffL

    cmp-long v0, p0, v2

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    const-wide/high16 v3, -0x8000000000000000L

    cmp-long v0, p0, v3

    if-nez v0, :cond_1

    goto :goto_1

    .line 115
    :cond_1
    invoke-static {p0, p1}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v3

    .line 116
    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_2

    return v2

    .line 122
    :cond_2
    sget-object v0, Lcom/android/tools/smali/util/NumberUtils;->format:Ljava/text/DecimalFormat;

    invoke-virtual {v0, p0, p1}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object p0

    .line 123
    invoke-virtual {v0, v3, v4}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2e

    .line 126
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 127
    const-string v3, "E"

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 128
    const-string v4, "000"

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-le v4, v0, :cond_3

    if-ge v4, v3, :cond_3

    .line 130
    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 132
    :cond_3
    const-string v4, "999"

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-le v4, v0, :cond_4

    if-ge v4, v3, :cond_4

    .line 134
    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 138
    :cond_4
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-ge p1, p0, :cond_5

    return v1

    :cond_5
    :goto_1
    return v2

    :cond_6
    :goto_2
    return v1
.end method

.method public static isLikelyFloat(I)Z
    .locals 6

    .line 51
    sget v0, Lcom/android/tools/smali/util/NumberUtils;->canonicalFloatNaN:I

    const/4 v1, 0x1

    if-eq p0, v0, :cond_8

    sget v0, Lcom/android/tools/smali/util/NumberUtils;->maxFloat:I

    if-eq p0, v0, :cond_8

    sget v0, Lcom/android/tools/smali/util/NumberUtils;->piFloat:I

    if-eq p0, v0, :cond_8

    sget v0, Lcom/android/tools/smali/util/NumberUtils;->eFloat:I

    if-ne p0, v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const v0, 0x7fffffff

    const/4 v2, 0x0

    if-eq p0, v0, :cond_7

    const/high16 v0, -0x80000000

    if-ne p0, v0, :cond_1

    goto/16 :goto_1

    :cond_1
    shr-int/lit8 v0, p0, 0x18

    shr-int/lit8 v3, p0, 0x10

    and-int/lit16 v3, v3, 0xff

    const v4, 0xffff

    and-int/2addr v4, p0

    const/16 v5, 0x7f

    if-eq v0, v5, :cond_2

    if-ne v0, v1, :cond_3

    :cond_2
    const/16 v0, 0x1f

    if-ge v3, v0, :cond_3

    const/16 v0, 0xfff

    if-ge v4, v0, :cond_3

    return v2

    .line 73
    :cond_3
    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 74
    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    int-to-long v3, p0

    .line 80
    sget-object p0, Lcom/android/tools/smali/util/NumberUtils;->format:Ljava/text/DecimalFormat;

    invoke-virtual {p0, v3, v4}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v3

    float-to-double v4, v0

    .line 81
    invoke-virtual {p0, v4, v5}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    .line 84
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 85
    const-string v4, "E"

    invoke-virtual {p0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 86
    const-string v5, "000"

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v0, :cond_5

    if-ge v5, v4, :cond_5

    .line 88
    invoke-virtual {p0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 90
    :cond_5
    const-string v5, "999"

    invoke-virtual {p0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v0, :cond_6

    if-ge v5, v4, :cond_6

    .line 92
    invoke-virtual {p0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 96
    :cond_6
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p0, v0, :cond_7

    return v1

    :cond_7
    :goto_1
    return v2

    :cond_8
    :goto_2
    return v1
.end method
