.class public Lcom/android/apksig/internal/zip/CentralDirectoryRecord;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/internal/zip/CentralDirectoryRecord$ByLocalFileHeaderOffsetComparator;
    }
.end annotation


# static fields
.field public static final BY_LOCAL_FILE_HEADER_OFFSET_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/apksig/internal/zip/CentralDirectoryRecord;",
            ">;"
        }
    .end annotation
.end field

.field public static final EXTRA_FIELD_OFFSET:I = 0x2e

.field public static final GP_FLAGS_OFFSET:I = 0x8

.field public static final HEADER_SIZE_BYTES:I = 0x2e

.field public static final LOCAL_FILE_HEADER_OFFSET_OFFSET:I = 0x2a

.field public static final MIN_VERSION_SUPPORT_DEFLATE_COMPRESSION:I = 0x14

.field public static final MIN_VERSION_SUPPORT_ZIP64:I = 0x2d

.field public static final NAME_OFFSET:I = 0x2e

.field public static final RECORD_SIGNATURE:I = 0x2014b50

.field public static final VERSION_MADE_BY_OFFSET:I = 0x4

.field public static final VERSION_NEEDED_OFFSET:I = 0x6


# instance fields
.field private final mCompressedSize:J

.field private final mCompressionMethod:S

.field private final mCrc32:J

.field private final mData:Ljava/nio/ByteBuffer;

.field private final mGpFlags:S

.field private final mLastModificationDate:I

.field private final mLastModificationTime:I

.field private final mLocalFileHeaderOffset:J

.field private final mName:Ljava/lang/String;

.field private final mNameSizeBytes:I

.field private final mUncompressedSize:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 42
    new-instance v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord$ByLocalFileHeaderOffsetComparator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord$ByLocalFileHeaderOffsetComparator;-><init>(Lcom/android/apksig/internal/zip/CentralDirectoryRecord$1;)V

    sput-object v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->BY_LOCAL_FILE_HEADER_OFFSET_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method private constructor <init>(Ljava/nio/ByteBuffer;SSIIJJJJLjava/lang/String;I)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    iput-object p1, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    .line 82
    iput-short p2, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mGpFlags:S

    .line 83
    iput-short p3, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCompressionMethod:S

    .line 84
    iput p5, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLastModificationDate:I

    .line 85
    iput p4, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLastModificationTime:I

    .line 86
    iput-wide p6, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCrc32:J

    .line 87
    iput-wide p8, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCompressedSize:J

    .line 88
    iput-wide p10, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mUncompressedSize:J

    .line 89
    iput-wide p12, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLocalFileHeaderOffset:J

    .line 90
    iput-object p14, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mName:Ljava/lang/String;

    .line 91
    iput p15, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mNameSizeBytes:I

    return-void
.end method

.method public static createWithDeflateCompressedData(Ljava/lang/String;IIJJJJ)Lcom/android/apksig/internal/zip/CentralDirectoryRecord;
    .locals 17

    const/16 v15, 0x14

    const/16 v16, 0x0

    const/16 v12, 0x800

    const/16 v13, 0x8

    const/16 v14, 0x14

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-wide/from16 v8, p7

    move-wide/from16 v10, p9

    .line 270
    invoke-static/range {v1 .. v16}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->createWithModifiedData(Ljava/lang/String;IIJJJJSSIILjava/nio/ByteBuffer;)Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    move-result-object v0

    return-object v0
.end method

.method private static createWithModifiedData(Ljava/lang/String;IIJJJJSSIILjava/nio/ByteBuffer;)Lcom/android/apksig/internal/zip/CentralDirectoryRecord;
    .locals 18

    move-wide/from16 v8, p5

    move-wide/from16 v10, p7

    move-wide/from16 v12, p9

    .line 298
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v14, p0

    invoke-virtual {v14, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-wide v1, 0xffffffffL

    cmp-long v3, v10, v1

    const/4 v4, 0x1

    if-ltz v3, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    cmp-long v6, v8, v1

    if-ltz v6, :cond_1

    move v6, v4

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    cmp-long v7, v12, v1

    if-ltz v7, :cond_2

    move v7, v4

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    if-nez v3, :cond_4

    if-nez v6, :cond_4

    if-eqz v7, :cond_3

    goto :goto_3

    :cond_3
    const/4 v15, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    move v15, v4

    :goto_4
    if-eqz v15, :cond_b

    if-eqz v3, :cond_5

    const/16 v16, 0x8

    goto :goto_5

    :cond_5
    const/16 v16, 0x0

    :goto_5
    if-eqz v6, :cond_6

    add-int/lit8 v16, v16, 0x8

    :cond_6
    if-eqz v7, :cond_7

    add-int/lit8 v16, v16, 0x8

    :cond_7
    move/from16 v1, v16

    add-int/lit8 v2, v1, 0x4

    .line 319
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/16 v16, 0x0

    .line 320
    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 321
    invoke-static {v2, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    .line 322
    invoke-static {v2, v1}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    if-eqz v3, :cond_8

    .line 325
    invoke-virtual {v2, v10, v11}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    :cond_8
    if-eqz v6, :cond_9

    .line 328
    invoke-virtual {v2, v8, v9}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    :cond_9
    if-eqz v7, :cond_a

    .line 331
    invoke-virtual {v2, v12, v13}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 333
    :cond_a
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    goto :goto_6

    :cond_b
    const/16 v16, 0x0

    .line 335
    invoke-static/range {v16 .. v16}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    :goto_6
    if-nez v15, :cond_c

    if-eqz p15, :cond_c

    .line 343
    invoke-virtual/range {p15 .. p15}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 344
    invoke-virtual/range {p15 .. p15}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 345
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 346
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/16 v2, 0x2a

    .line 347
    invoke-static {v1, v2, v12, v13}, Lcom/android/apksig/internal/zip/ZipUtils;->setUnsignedInt32(Ljava/nio/ByteBuffer;IJ)V

    move/from16 v15, p1

    move/from16 v5, p12

    goto/16 :goto_c

    .line 350
    :cond_c
    array-length v1, v0

    add-int/lit8 v1, v1, 0x2e

    invoke-virtual {v2}, Ljava/nio/Buffer;->remaining()I

    move-result v4

    add-int/2addr v4, v1

    .line 351
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 352
    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const v4, 0x2014b50

    .line 353
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v4, 0x2d

    if-eqz v15, :cond_d

    move v5, v4

    goto :goto_7

    :cond_d
    move/from16 v5, p13

    .line 355
    :goto_7
    invoke-static {v1, v5}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    if-eqz v15, :cond_e

    goto :goto_8

    :cond_e
    move/from16 v4, p14

    .line 357
    :goto_8
    invoke-static {v1, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    move/from16 v4, p11

    .line 359
    invoke-static {v1, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    move/from16 v5, p12

    .line 360
    invoke-static {v1, v5}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    move/from16 v15, p1

    .line 361
    invoke-static {v1, v15}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    move/from16 v17, v3

    move/from16 v3, p2

    .line 362
    invoke-static {v1, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    move-wide/from16 v3, p3

    .line 363
    invoke-static {v1, v3, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt32(Ljava/nio/ByteBuffer;J)V

    if-eqz v6, :cond_f

    const-wide v3, 0xffffffffL

    goto :goto_9

    :cond_f
    move-wide v3, v8

    .line 364
    :goto_9
    invoke-static {v1, v3, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt32(Ljava/nio/ByteBuffer;J)V

    if-eqz v17, :cond_10

    const-wide v3, 0xffffffffL

    goto :goto_a

    :cond_10
    move-wide v3, v10

    .line 366
    :goto_a
    invoke-static {v1, v3, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt32(Ljava/nio/ByteBuffer;J)V

    .line 368
    array-length v3, v0

    invoke-static {v1, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    .line 369
    invoke-virtual {v2}, Ljava/nio/Buffer;->remaining()I

    move-result v3

    invoke-static {v1, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    move/from16 v3, v16

    .line 370
    invoke-static {v1, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    .line 371
    invoke-static {v1, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    .line 372
    invoke-static {v1, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt16(Ljava/nio/ByteBuffer;I)V

    const-wide/16 v3, 0x0

    .line 373
    invoke-static {v1, v3, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt32(Ljava/nio/ByteBuffer;J)V

    if-eqz v7, :cond_11

    const-wide v3, 0xffffffffL

    goto :goto_b

    :cond_11
    move-wide v3, v12

    .line 374
    :goto_b
    invoke-static {v1, v3, v4}, Lcom/android/apksig/internal/zip/ZipUtils;->putUnsignedInt32(Ljava/nio/ByteBuffer;J)V

    .line 376
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 377
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 378
    invoke-virtual {v1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v2

    if-nez v2, :cond_12

    .line 382
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 385
    :goto_c
    new-instance v2, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    array-length v0, v0

    move-wide/from16 v6, p3

    move v3, v5

    move v4, v15

    move/from16 v5, p2

    move v15, v0

    move-object v0, v2

    move/from16 v2, p11

    invoke-direct/range {v0 .. v15}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;-><init>(Ljava/nio/ByteBuffer;SSIIJJJJLjava/lang/String;I)V

    return-object v0

    .line 379
    :cond_12
    new-instance v0, Ljava/lang/RuntimeException;

    .line 380
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v1

    .line 379
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "pos: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 380
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", limit: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getName(Ljava/nio/ByteBuffer;II)Ljava/lang/String;
    .locals 2

    .line 402
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 403
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    .line 404
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result p0

    add-int/2addr p0, p1

    goto :goto_0

    .line 406
    :cond_0
    new-array v0, p2, [B

    .line 408
    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result v1

    .line 410
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 411
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 413
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p0, 0x0

    .line 416
    :goto_0
    new-instance p1, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, p0, p2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object p1

    :catchall_0
    move-exception p1

    .line 413
    invoke-virtual {p0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 414
    throw p1
.end method

.method public static getRecord(Ljava/nio/ByteBuffer;)Lcom/android/apksig/internal/zip/CentralDirectoryRecord;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/apksig/zip/ZipFormatException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 143
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->assertByteOrderLittleEndian(Ljava/nio/ByteBuffer;)V

    .line 144
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    const/16 v2, 0x2e

    const-string v3, " bytes"

    if-lt v0, v2, :cond_4

    .line 150
    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v0

    .line 151
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    const v4, 0x2014b50

    const-wide v5, 0xffffffffL

    if-ne v2, v4, :cond_3

    add-int/lit8 v2, v0, 0x8

    .line 157
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 158
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v9

    .line 159
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v10

    .line 160
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;)I

    move-result v11

    .line 161
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;)I

    move-result v12

    .line 162
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v13

    .line 163
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v15

    .line 164
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v17

    .line 165
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;)I

    move-result v2

    .line 166
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;)I

    move-result v4

    .line 167
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;)I

    move-result v7

    add-int/lit8 v8, v0, 0x2a

    .line 168
    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 169
    invoke-static {v1}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v19

    .line 170
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/lit8 v8, v2, 0x2e

    add-int/2addr v8, v4

    add-int/2addr v8, v7

    .line 172
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    move-result v7

    if-gt v8, v7, :cond_2

    add-int/lit8 v3, v0, 0x2e

    .line 178
    invoke-static {v1, v3, v2}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->getName(Ljava/nio/ByteBuffer;II)Ljava/lang/String;

    move-result-object v23

    if-lez v4, :cond_0

    cmp-long v4, v17, v5

    if-eqz v4, :cond_1

    cmp-long v4, v15, v5

    if-eqz v4, :cond_1

    cmp-long v4, v19, v5

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v21, v23

    goto :goto_1

    :cond_1
    :goto_0
    add-int/2addr v3, v2

    .line 186
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 187
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    .line 188
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 189
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    move-wide/from16 v20, v19

    move-wide/from16 v26, v17

    move-wide/from16 v18, v15

    move-wide/from16 v16, v26

    .line 190
    new-instance v15, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;

    invoke-direct/range {v15 .. v21}, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;-><init>(JJJ)V

    move-object v3, v15

    move-wide/from16 v5, v20

    move-wide/from16 v26, v18

    move-wide/from16 v17, v16

    move-wide/from16 v15, v26

    .line 192
    invoke-static {v4, v3}, Lcom/android/apksig/internal/zip/ZipUtils;->parseExtraField(Ljava/nio/ByteBuffer;Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;)V

    move-wide/from16 v24, v5

    .line 193
    iget-wide v4, v3, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;->uncompressedSize:J

    const-string v22, "uncompressedSize"

    move-wide/from16 v19, v4

    move-object/from16 v21, v23

    .line 194
    invoke-static/range {v17 .. v22}, Lcom/android/apksig/internal/zip/ZipUtils;->checkAndReturnZip64Value(JJLjava/lang/String;Ljava/lang/String;)J

    move-result-wide v4

    .line 199
    iget-wide v6, v3, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;->compressedSize:J

    const-string v20, "compressedSize"

    move-wide/from16 v17, v6

    move-object/from16 v19, v21

    .line 200
    invoke-static/range {v15 .. v20}, Lcom/android/apksig/internal/zip/ZipUtils;->checkAndReturnZip64Value(JJLjava/lang/String;Ljava/lang/String;)J

    move-result-wide v15

    .line 205
    iget-wide v6, v3, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;->localFileHeaderOffset:J

    move-wide/from16 v19, v24

    const-string v24, "localFileHeaderOffset"

    move-wide/from16 v21, v6

    .line 206
    invoke-static/range {v19 .. v24}, Lcom/android/apksig/internal/zip/ZipUtils;->checkAndReturnZip64Value(JJLjava/lang/String;Ljava/lang/String;)J

    move-result-wide v19

    move-object/from16 v21, v23

    move-wide/from16 v17, v4

    .line 212
    :goto_1
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 213
    invoke-virtual {v1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    add-int/2addr v0, v8

    .line 217
    :try_start_0
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 218
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 223
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 224
    new-instance v7, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    move/from16 v22, v2

    invoke-direct/range {v7 .. v22}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;-><init>(Ljava/nio/ByteBuffer;SSIIJJJJLjava/lang/String;I)V

    return-object v7

    :catchall_0
    move-exception v0

    .line 220
    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 221
    throw v0

    .line 173
    :cond_2
    new-instance v0, Lcom/android/apksig/zip/ZipFormatException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Input too short. Need: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " bytes, available: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/nio/BufferUnderflowException;

    invoke-direct {v2}, Ljava/nio/BufferUnderflowException;-><init>()V

    invoke-direct {v0, v1, v2}, Lcom/android/apksig/zip/ZipFormatException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 153
    :cond_3
    new-instance v0, Lcom/android/apksig/zip/ZipFormatException;

    int-to-long v1, v2

    and-long/2addr v1, v5

    .line 155
    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v1

    .line 153
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Not a Central Directory record. Signature: 0x"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/apksig/zip/ZipFormatException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 145
    :cond_4
    new-instance v0, Lcom/android/apksig/zip/ZipFormatException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Input too short. Need at least: 46 bytes, available: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 147
    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/nio/BufferUnderflowException;

    invoke-direct {v2}, Ljava/nio/BufferUnderflowException;-><init>()V

    invoke-direct {v0, v1, v2}, Lcom/android/apksig/zip/ZipFormatException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public copyTo(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 239
    iget-object p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public createWithModifiedLocalFileHeaderOffset(J)Lcom/android/apksig/internal/zip/CentralDirectoryRecord;
    .locals 19

    move-object/from16 v0, p0

    .line 244
    iget-object v1, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 245
    iget-object v1, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;I)I

    move-result v16

    .line 246
    iget-object v1, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    const/4 v2, 0x6

    invoke-static {v1, v2}, Lcom/android/apksig/internal/zip/ZipUtils;->getUnsignedInt16(Ljava/nio/ByteBuffer;I)I

    move-result v17

    .line 247
    iget-object v3, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mName:Ljava/lang/String;

    iget v4, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLastModificationTime:I

    iget v5, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLastModificationDate:I

    iget-wide v6, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCrc32:J

    iget-wide v8, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCompressedSize:J

    iget-wide v10, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mUncompressedSize:J

    iget-short v14, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mGpFlags:S

    iget-short v15, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCompressionMethod:S

    iget-object v0, v0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    move-wide/from16 v12, p1

    move-object/from16 v18, v0

    invoke-static/range {v3 .. v18}, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->createWithModifiedData(Ljava/lang/String;IIJJJJSSIILjava/nio/ByteBuffer;)Lcom/android/apksig/internal/zip/CentralDirectoryRecord;

    move-result-object v0

    return-object v0
.end method

.method public getCompressedSize()J
    .locals 2

    .line 127
    iget-wide v0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCompressedSize:J

    return-wide v0
.end method

.method public getCompressionMethod()S
    .locals 0

    .line 111
    iget-short p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCompressionMethod:S

    return p0
.end method

.method public getCrc32()J
    .locals 2

    .line 123
    iget-wide v0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mCrc32:J

    return-wide v0
.end method

.method public getGpFlags()S
    .locals 0

    .line 107
    iget-short p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mGpFlags:S

    return p0
.end method

.method public getLastModificationDate()I
    .locals 0

    .line 119
    iget p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLastModificationDate:I

    return p0
.end method

.method public getLastModificationTime()I
    .locals 0

    .line 115
    iget p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLastModificationTime:I

    return p0
.end method

.method public getLocalFileHeaderOffset()J
    .locals 2

    .line 135
    iget-wide v0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mLocalFileHeaderOffset:J

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getNameSizeBytes()I
    .locals 0

    .line 103
    iget p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mNameSizeBytes:I

    return p0
.end method

.method public getSize()I
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mData:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/Buffer;->remaining()I

    move-result p0

    return p0
.end method

.method public getUncompressedSize()J
    .locals 2

    .line 131
    iget-wide v0, p0, Lcom/android/apksig/internal/zip/CentralDirectoryRecord;->mUncompressedSize:J

    return-wide v0
.end method
