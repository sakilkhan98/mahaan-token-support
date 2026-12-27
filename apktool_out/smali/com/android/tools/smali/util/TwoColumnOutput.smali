.class public final Lcom/android/tools/smali/util/TwoColumnOutput;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public leftLines:[Ljava/lang/String;

.field public final leftWidth:I

.field public final out:Ljava/io/Writer;

.field public rightLines:[Ljava/lang/String;

.field public final rightWidth:I


# direct methods
.method public constructor <init>(Ljava/io/Writer;II)V
    .locals 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 93
    iput-object v0, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftLines:[Ljava/lang/String;

    .line 94
    iput-object v0, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->rightLines:[Ljava/lang/String;

    const/4 v0, 0x1

    if-lt p2, v0, :cond_1

    if-lt p3, v0, :cond_0

    .line 74
    iput-object p1, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->out:Ljava/io/Writer;

    .line 75
    iput p2, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftWidth:I

    .line 76
    iput p3, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->rightWidth:I

    return-void

    .line 71
    :cond_0
    const-string p0, "rightWidth < 1"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    .line 67
    :cond_1
    const-string p0, "leftWidth < 1"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public final write(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 96
    iget-object v0, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftLines:[Ljava/lang/String;

    iget v1, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftWidth:I

    invoke-static {p1, v1, v0}, Lcom/android/tools/smali/util/Hex;->wrapString(Ljava/lang/String;I[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftLines:[Ljava/lang/String;

    .line 97
    iget p1, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->rightWidth:I

    iget-object v0, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->rightLines:[Ljava/lang/String;

    invoke-static {p2, p1, v0}, Lcom/android/tools/smali/util/Hex;->wrapString(Ljava/lang/String;I[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->rightLines:[Ljava/lang/String;

    .line 98
    iget-object p2, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftLines:[Ljava/lang/String;

    array-length p2, p2

    .line 99
    array-length p1, p1

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    if-lt v2, p2, :cond_1

    if-ge v2, p1, :cond_0

    goto :goto_1

    :cond_0
    return-void

    :cond_1
    :goto_1
    const/4 v3, 0x0

    if-ge v2, p2, :cond_2

    .line 106
    iget-object v4, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->leftLines:[Ljava/lang/String;

    aget-object v4, v4, v2

    if-nez v4, :cond_3

    move p2, v2

    goto :goto_2

    :cond_2
    move-object v4, v3

    :cond_3
    :goto_2
    if-ge v2, p1, :cond_4

    .line 113
    iget-object v3, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->rightLines:[Ljava/lang/String;

    aget-object v3, v3, v2

    if-nez v3, :cond_4

    move p1, v2

    :cond_4
    if-nez v4, :cond_5

    if-eqz v3, :cond_9

    .line 121
    :cond_5
    iget-object v5, p0, Lcom/android/tools/smali/util/TwoColumnOutput;->out:Ljava/io/Writer;

    if-eqz v4, :cond_6

    .line 122
    invoke-virtual {v5, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 123
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    goto :goto_3

    :cond_6
    move v4, v0

    :goto_3
    sub-int v4, v1, v4

    if-lez v4, :cond_7

    :goto_4
    if-lez v4, :cond_7

    const/16 v6, 0x20

    .line 150
    invoke-virtual {v5, v6}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v4, v4, -0x1

    goto :goto_4

    .line 131
    :cond_7
    const-string v4, "|"

    invoke-virtual {v5, v4}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    if-eqz v3, :cond_8

    .line 134
    invoke-virtual {v5, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_8
    const/16 v3, 0xa

    .line 137
    invoke-virtual {v5, v3}, Ljava/io/Writer;->write(I)V

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method
