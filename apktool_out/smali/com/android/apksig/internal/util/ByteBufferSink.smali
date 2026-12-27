.class public Lcom/android/apksig/internal/util/ByteBufferSink;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/apksig/util/DataSink;


# instance fields
.field private final mBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/android/apksig/internal/util/ByteBufferSink;->mBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method


# virtual methods
.method public consume(Ljava/nio/ByteBuffer;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    .line 53
    :try_start_0
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteBufferSink;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 55
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Insufficient space in output buffer for "

    const-string v2, " bytes"

    .line 0
    invoke-static {v1, v0, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public consume([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    :try_start_0
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteBufferSink;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1, p2, p3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/nio/BufferOverflowException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 44
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Insufficient space in output buffer for "

    const-string v0, " bytes"

    .line 0
    invoke-static {p2, p3, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 44
    invoke-direct {p1, p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method public getBuffer()Ljava/nio/ByteBuffer;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/android/apksig/internal/util/ByteBufferSink;->mBuffer:Ljava/nio/ByteBuffer;

    return-object p0
.end method
