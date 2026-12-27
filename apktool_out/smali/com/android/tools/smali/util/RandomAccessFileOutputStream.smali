.class public final Lcom/android/tools/smali/util/RandomAccessFileOutputStream;
.super Ljava/io/OutputStream;
.source "SourceFile"


# instance fields
.field public filePosition:I

.field public final raf:Ljava/io/RandomAccessFile;


# direct methods
.method public constructor <init>(Ljava/io/RandomAccessFile;I)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 43
    iput p2, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    .line 44
    iput-object p1, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->raf:Ljava/io/RandomAccessFile;

    return-void
.end method


# virtual methods
.method public final write(I)V
    .locals 3

    .line 48
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 49
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    .line 50
    invoke-virtual {v2, p1}, Ljava/io/RandomAccessFile;->write(I)V

    return-void
.end method

.method public final write([B)V
    .locals 3

    .line 54
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 55
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    array-length v1, p1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    .line 56
    invoke-virtual {v2, p1}, Ljava/io/RandomAccessFile;->write([B)V

    return-void
.end method

.method public final write([BII)V
    .locals 3

    .line 60
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    int-to-long v0, v0

    iget-object v2, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->raf:Ljava/io/RandomAccessFile;

    invoke-virtual {v2, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 61
    iget v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    add-int/2addr v0, p3

    iput v0, p0, Lcom/android/tools/smali/util/RandomAccessFileOutputStream;->filePosition:I

    .line 62
    invoke-virtual {v2, p1, p2, p3}, Ljava/io/RandomAccessFile;->write([BII)V

    return-void
.end method
