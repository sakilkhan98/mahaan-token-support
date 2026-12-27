.class public Lcom/android/apksig/internal/util/ByteArrayDataSink;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/apksig/util/ReadableDataSink;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/internal/util/ByteArrayDataSink$SliceDataSource;
    }
.end annotation


# static fields
.field private static final MAX_READ_CHUNK_SIZE:I = 0x10000


# instance fields
.field private mArray:[B

.field private mSize:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/high16 v0, 0x10000

    .line 38
    invoke-direct {p0, v0}, Lcom/android/apksig/internal/util/ByteArrayDataSink;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_0

    .line 45
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    return-void

    .line 43
    :cond_0
    const-string p0, "initial capacity: "

    .line 0
    invoke-static {p0, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 43
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic access$100(Lcom/android/apksig/internal/util/ByteArrayDataSink;)[B
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    return-object p0
.end method

.method private checkChunkValid(JJ)V
    .locals 8

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_4

    cmp-long v0, p3, v0

    if-ltz v0, :cond_3

    .line 146
    iget v0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    int-to-long v1, v0

    cmp-long v1, p1, v1

    const-string v2, ")"

    const-string v3, ") > source size ("

    const-string v4, "offset ("

    if-gtz v1, :cond_2

    add-long v5, p1, p3

    cmp-long v1, v5, p1

    .line 151
    const-string v7, ") + size ("

    if-ltz v1, :cond_1

    int-to-long v0, v0

    cmp-long v0, v5, v0

    if-gtz v0, :cond_0

    return-void

    .line 0
    :cond_0
    invoke-static {v4, p1, p2, v7}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 156
    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    .line 0
    invoke-static {p1, p0, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 156
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$3(Ljava/lang/String;)V

    return-void

    .line 0
    :cond_1
    invoke-static {v4, p1, p2, v7}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 152
    const-string p1, ") overflow"

    invoke-static {p0, p3, p4, p1}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/StringBuilder;JLjava/lang/Object;)V

    return-void

    .line 0
    :cond_2
    invoke-static {v4, p1, p2, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 147
    iget p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    .line 0
    invoke-static {p1, p0, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 147
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$3(Ljava/lang/String;)V

    return-void

    .line 144
    :cond_3
    const-string p0, "size: "

    .line 0
    invoke-static {p0, p3, p4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    .line 144
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$3(Ljava/lang/String;)V

    return-void

    .line 141
    :cond_4
    const-string p0, "offset: "

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    .line 141
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$3(Ljava/lang/String;)V

    return-void
.end method

.method private ensureAvailable(I)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gtz p1, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    iget v0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    int-to-long v0, v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 98
    iget-object p1, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    array-length v2, p1

    int-to-long v2, v2

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    :goto_0
    return-void

    :cond_1
    const-wide/32 v2, 0x7fffffff

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2

    .line 105
    array-length p1, p1

    int-to-long v4, p1

    const-wide/16 v6, 0x2

    mul-long/2addr v4, v6

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int p1, v2

    int-to-long v2, p1

    .line 106
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int p1, v0

    .line 107
    iget-object v0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    iput-object p1, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    return-void

    .line 102
    :cond_2
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Required capacity too large: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", max: 2147483647"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public consume(Ljava/nio/ByteBuffer;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 72
    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 76
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 77
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    invoke-virtual {p0, v0, v2, v1}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->consume([BII)V

    .line 78
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    .line 82
    :cond_1
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->ensureAvailable(I)V

    .line 83
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    const/high16 v1, 0x10000

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-array v1, v0, [B

    .line 84
    :goto_0
    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 85
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    .line 86
    invoke-virtual {p1, v1, v3, v2}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 87
    iget-object v4, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    iget v5, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    invoke-static {v1, v3, v4, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 88
    iget v3, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    add-int/2addr v3, v2

    iput v3, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public consume([BII)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    const-string v0, "offset: "

    if-ltz p2, :cond_2

    .line 55
    array-length v1, p1

    if-gt p2, v1, :cond_1

    if-nez p3, :cond_0

    return-void

    .line 65
    :cond_0
    invoke-direct {p0, p3}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->ensureAvailable(I)V

    .line 66
    iget-object v0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    iget v1, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 67
    iget p1, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    return-void

    .line 58
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    array-length p1, p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", buf.length: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 0
    :cond_2
    invoke-static {v0, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 53
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$3(Ljava/lang/String;)V

    return-void
.end method

.method public copyTo(JILjava/nio/ByteBuffer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-long v0, p3

    .line 133
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->checkChunkValid(JJ)V

    .line 136
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    long-to-int p1, p1

    invoke-virtual {p4, p0, p1, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public feed(JJLcom/android/apksig/util/DataSink;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 125
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->checkChunkValid(JJ)V

    .line 128
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    long-to-int p1, p1

    long-to-int p2, p3

    invoke-interface {p5, p0, p1, p2}, Lcom/android/apksig/util/DataSink;->consume([BII)V

    return-void
.end method

.method public getByteBuffer(JI)Ljava/nio/ByteBuffer;
    .locals 2

    int-to-long v0, p3

    .line 117
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->checkChunkValid(JJ)V

    .line 120
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mArray:[B

    long-to-int p1, p1

    invoke-static {p0, p1, p3}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public size()J
    .locals 2

    .line 112
    iget p0, p0, Lcom/android/apksig/internal/util/ByteArrayDataSink;->mSize:I

    int-to-long v0, p0

    return-wide v0
.end method

.method public slice(JJ)Lcom/android/apksig/util/DataSource;
    .locals 1

    .line 163
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/apksig/internal/util/ByteArrayDataSink;->checkChunkValid(JJ)V

    .line 165
    new-instance v0, Lcom/android/apksig/internal/util/ByteArrayDataSink$SliceDataSource;

    long-to-int p1, p1

    long-to-int p2, p3

    const/4 p3, 0x0

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/apksig/internal/util/ByteArrayDataSink$SliceDataSource;-><init>(Lcom/android/apksig/internal/util/ByteArrayDataSink;IILcom/android/apksig/internal/util/ByteArrayDataSink$1;)V

    return-object v0
.end method
