.class public final Lcom/android/tools/smali/util/RandomAccessFileInputStream;
.super Ljava/io/InputStream;
.source "SourceFile"


# instance fields
.field public filePosition:I

.field public final raf:Ljava/io/RandomAccessFile;


# direct methods
.method public constructor <init>(Ljava/io/RandomAccessFile;I)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 43
    iput p2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    .line 44
    iput-object p1, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->raf:Ljava/io/RandomAccessFile;

    return-void
.end method


# virtual methods
.method public final available()I
    .locals 2

    .line 74
    iget-object v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0

    long-to-int v0, v0

    iget p0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public final markSupported()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final read()I
    .locals 3

    .line 48
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 49
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    .line 50
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->read()I

    move-result p0

    return p0
.end method

.method public final read([B)I
    .locals 3

    .line 54
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 55
    invoke-virtual {v2, p1}, Ljava/io/RandomAccessFile;->read([B)I

    move-result p1

    .line 56
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    return p1
.end method

.method public final read([BII)I
    .locals 3

    .line 61
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 62
    invoke-virtual {v2, p1, p2, p3}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p1

    .line 63
    iget p2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    return p1
.end method

.method public final skip(J)J
    .locals 0

    long-to-int p1, p1

    .line 68
    invoke-virtual {p0}, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->available()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 69
    iget p2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/tools/smali/util/RandomAccessFileInputStream;->filePosition:I

    int-to-long p0, p1

    return-wide p0
.end method
