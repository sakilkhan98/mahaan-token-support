.class final Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CountingZipWriter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;
    }
.end annotation


# instance fields
.field private final central:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final copyBuf:[B

.field private final lfhHdrBuf:[B

.field private final out:Ljava/io/OutputStream;

.field private pos:J


# direct methods
.method public constructor <init>(Ljava/io/FileOutputStream;)V
    .locals 2

    .line 1675
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 1661
    iput-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    .line 1662
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->central:Ljava/util/List;

    const/high16 v0, 0x40000

    .line 1663
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->copyBuf:[B

    const/16 v1, 0x1e

    .line 1664
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->lfhHdrBuf:[B

    .line 1676
    new-instance v1, Ljava/io/BufferedOutputStream;

    invoke-direct {v1, p1, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->out:Ljava/io/OutputStream;

    return-void
.end method

.method private writeBytes([B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1818
    array-length v0, p1

    if-lez v0, :cond_0

    .line 1819
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 1820
    iget-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    array-length p1, p1

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    :cond_0
    return-void
.end method

.method private writeHeader(Ljava/lang/String;[BIJIIZ)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 1728
    new-array v1, v0, [B

    if-eqz p8, :cond_3

    .line 1731
    const-string p8, ".so"

    invoke-virtual {p1, p8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 p8, 0x4

    if-eqz p1, :cond_0

    const/16 p1, 0x4000

    goto :goto_0

    :cond_0
    move p1, p8

    .line 1732
    :goto_0
    iget-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    const-wide/16 v4, 0x1e

    add-long/2addr v2, v4

    array-length v4, p2

    int-to-long v4, v4

    add-long/2addr v2, v4

    neg-long v2, v2

    int-to-long v4, p1

    .line 1733
    rem-long/2addr v2, v4

    long-to-int v2, v2

    if-gez v2, :cond_1

    add-int/2addr v2, p1

    :cond_1
    if-lez v2, :cond_2

    if-ge v2, p8, :cond_2

    add-int/2addr v2, p1

    :cond_2
    if-lt v2, p8, :cond_3

    .line 1737
    new-array v1, v2, [B

    const/16 p1, 0x35

    .line 1738
    aput-byte p1, v1, v0

    const/4 p1, 0x1

    const/16 v3, -0x27

    .line 1739
    aput-byte v3, v1, p1

    sub-int/2addr v2, p8

    and-int/lit16 p1, v2, 0xff

    int-to-byte p1, p1

    const/4 p8, 0x2

    .line 1741
    aput-byte p1, v1, p8

    shr-int/lit8 p1, v2, 0x8

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    const/4 p8, 0x3

    .line 1742
    aput-byte p1, v1, p8

    .line 1746
    :cond_3
    new-instance p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;

    const/4 p8, 0x0

    invoke-direct {p1, p8}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;-><init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V

    .line 1747
    iput-object p2, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->nameBytes:[B

    .line 1748
    iput p3, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->method:I

    .line 1749
    iput-wide p4, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->crc:J

    .line 1750
    iput p6, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->compSize:I

    .line 1751
    iput p7, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->uncompSize:I

    .line 1752
    iget-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    iput-wide v2, p1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->headerOffset:J

    .line 1753
    iget-object p8, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->central:Ljava/util/List;

    invoke-interface {p8, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 p1, 0x1e

    .line 1755
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object p8, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, p8}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    const p8, 0x4034b50

    .line 1756
    invoke-virtual {p1, p8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 p8, 0x14

    .line 1757
    invoke-virtual {p1, p8}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 p8, 0x800

    .line 1758
    invoke-virtual {p1, p8}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    int-to-short p3, p3

    .line 1759
    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1760
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 p3, 0x5421

    .line 1761
    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    long-to-int p3, p4

    .line 1762
    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1763
    invoke-virtual {p1, p6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1764
    invoke-virtual {p1, p7}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1765
    array-length p3, p2

    int-to-short p3, p3

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1766
    array-length p3, v1

    int-to-short p3, p3

    invoke-virtual {p1, p3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1768
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    .line 1769
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    .line 1770
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1814
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public finish()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1774
    iget-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    const/16 v2, 0x2e

    .line 1775
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 1776
    iget-object v3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->central:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;

    .line 1777
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    move-result-object v6

    check-cast v6, Ljava/nio/ByteBuffer;

    const v6, 0x2014b50

    .line 1778
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v6, 0x14

    .line 1779
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1780
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 v6, 0x800

    .line 1781
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1782
    iget v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->method:I

    int-to-short v6, v6

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1783
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 v6, 0x5421

    .line 1784
    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1785
    iget-wide v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->crc:J

    long-to-int v6, v6

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1786
    iget v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->compSize:I

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1787
    iget v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->uncompSize:I

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1788
    iget-object v6, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->nameBytes:[B

    array-length v6, v6

    int-to-short v6, v6

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1789
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1790
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1791
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1792
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1793
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1794
    iget-wide v5, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->headerOffset:J

    long-to-int v5, v5

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1795
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    .line 1796
    iget-object v4, v4, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;->nameBytes:[B

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    goto :goto_0

    .line 1798
    :cond_0
    iget-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    sub-long/2addr v2, v0

    const/16 v4, 0x16

    .line 1800
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    const v6, 0x6054b50

    .line 1801
    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1802
    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1803
    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1804
    iget-object v6, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->central:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    int-to-short v6, v6

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1805
    iget-object v6, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->central:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    int-to-short v6, v6

    invoke-virtual {v4, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    long-to-int v2, v2

    .line 1806
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    long-to-int v0, v0

    .line 1807
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1808
    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1809
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    .line 1810
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->out:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    return-void
.end method

.method public streamRawEntry(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;Ljava/io/RandomAccessFile;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1704
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 1705
    iget v4, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->method:I

    const/4 v0, 0x0

    if-nez v4, :cond_0

    const/4 v1, 0x1

    move v9, v1

    goto :goto_0

    :cond_0
    move v9, v0

    .line 1706
    :goto_0
    iget-wide v5, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->crc:J

    iget-wide v1, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->compSize:J

    long-to-int v7, v1

    iget-wide v1, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->uncompSize:J

    long-to-int v8, v1

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeHeader(Ljava/lang/String;[BIJIIZ)V

    .line 1707
    iget-wide p0, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->dataOffset:J

    const-wide/16 v3, 0x0

    cmp-long p0, p0, v3

    if-gez p0, :cond_1

    .line 1708
    iget-wide p0, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->lfhOffset:J

    invoke-virtual {p3, p0, p1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1709
    iget-object p0, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->lfhHdrBuf:[B

    invoke-virtual {p3, p0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1710
    iget-object p0, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->lfhHdrBuf:[B

    const/16 p1, 0x1a

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    const/16 v5, 0x1b

    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr p1, v5

    const/16 v5, 0x1c

    .line 1711
    aget-byte v5, p0, v5

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x1d

    aget-byte p0, p0, v6

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v5

    .line 1712
    iget-wide v5, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->lfhOffset:J

    const-wide/16 v7, 0x1e

    add-long/2addr v5, v7

    int-to-long v7, p1

    add-long/2addr v5, v7

    int-to-long p0, p0

    add-long/2addr v5, p0

    iput-wide v5, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->dataOffset:J

    .line 1714
    :cond_1
    iget-wide p0, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->dataOffset:J

    invoke-virtual {p3, p0, p1}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1715
    iget-wide p0, p2, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->compSize:J

    :goto_1
    cmp-long p2, p0, v3

    if-lez p2, :cond_3

    .line 1717
    iget-object p2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->copyBuf:[B

    array-length p2, p2

    int-to-long v5, p2

    invoke-static {v5, v6, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int p2, v5

    .line 1718
    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->copyBuf:[B

    invoke-virtual {p3, v5, v0, p2}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p2

    if-lez p2, :cond_2

    .line 1720
    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->out:Ljava/io/OutputStream;

    iget-object v6, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->copyBuf:[B

    invoke-virtual {v5, v6, v0, p2}, Ljava/io/OutputStream;->write([BII)V

    .line 1721
    iget-wide v5, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    int-to-long v7, p2

    add-long/2addr v5, v7

    iput-wide v5, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->pos:J

    sub-long/2addr p0, v7

    goto :goto_1

    .line 1719
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Unexpected EOF streaming "

    invoke-virtual {p1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    return-void
.end method

.method public writeEntry(Ljava/lang/String;[BZ)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1686
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 1687
    invoke-static {p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$400([B)J

    move-result-wide v5

    if-eqz p3, :cond_0

    const/4 v0, 0x0

    move v4, v0

    move-object v0, p2

    goto :goto_0

    .line 1696
    :cond_0
    invoke-static {p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->access$500([B)[B

    move-result-object v0

    const/16 v1, 0x8

    move v4, v1

    .line 1699
    :goto_0
    array-length v7, v0

    array-length v8, p2

    move-object v1, p0

    move-object v2, p1

    move v9, p3

    invoke-direct/range {v1 .. v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeHeader(Ljava/lang/String;[BIJIIZ)V

    .line 1700
    invoke-direct {v1, v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    return-void
.end method

.method public writePreCompressedEntry(Ljava/lang/String;[BJI)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1680
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    .line 1681
    array-length v7, p2

    const/4 v9, 0x0

    const/16 v4, 0x8

    move-object v1, p0

    move-object v2, p1

    move-wide v5, p3

    move v8, p5

    invoke-direct/range {v1 .. v9}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeHeader(Ljava/lang/String;[BIJIIZ)V

    .line 1682
    invoke-direct {v1, p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;->writeBytes([B)V

    return-void
.end method
