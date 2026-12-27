.class public Lcom/android/tools/smali/dexlib2/util/DexUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;,
        Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static verifyCdexHeader([BI)I
    .locals 4

    .line 130
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->getVersion([BI)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 132
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not a valid cdex magic value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    const/16 v1, 0x8

    if-ge v2, v1, :cond_0

    add-int v1, p1, v2

    .line 134
    aget-byte v1, p0, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, " %02x"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 136
    :cond_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 139
    :cond_1
    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CdexHeaderItem;->isSupportedCdexVersion(I)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 143
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getEndian([BI)I

    move-result p0

    const p1, 0x78563412

    if-eq p0, p1, :cond_3

    const p1, 0x12345678

    if-ne p0, p1, :cond_2

    return v0

    .line 149
    :cond_2
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid endian tag: 0x%x"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    .line 145
    :cond_3
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    const-string p1, "Big endian dex files are not supported"

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 140
    :cond_4
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Dex version %03d is not supported"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyDexHeader(Ljava/io/InputStream;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/16 v0, 0x2c

    .line 62
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    .line 63
    new-array v0, v0, [B

    .line 65
    :try_start_0
    invoke-static {p0, v0}, Lcom/android/tools/smali/util/Hex;->readFully(Ljava/io/InputStream;[B)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 72
    invoke-static {v0, v1}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader([BI)I

    move-result p0

    return p0

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 67
    :catch_0
    :try_start_1
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    const-string v1, "File is too short"

    invoke-direct {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 70
    throw v0

    .line 60
    :cond_0
    const-string p0, "InputStream must support mark"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return v1
.end method

.method public static verifyDexHeader([BI)I
    .locals 5

    .line 86
    const-string v0, "File is too short"

    if-ltz p1, :cond_6

    array-length v1, p0

    if-gt p1, v1, :cond_6

    array-length v1, p0

    sub-int/2addr v1, p1

    const/16 v2, 0x8

    if-lt v1, v2, :cond_6

    .line 89
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getVersion([BI)I

    move-result v1

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-ne v1, v3, :cond_1

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Not a valid dex magic value:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_0
    if-ge v4, v2, :cond_0

    add-int v1, p1, v4

    .line 93
    aget-byte v1, p0, v1

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, " %02x"

    invoke-static {v3, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 95
    :cond_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 98
    :cond_1
    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->isSupportedDexVersion(I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 103
    array-length v2, p0

    sub-int/2addr v2, p1

    const/16 v3, 0x2c

    if-lt v2, v3, :cond_4

    .line 107
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getEndian([BI)I

    move-result p0

    const p1, 0x78563412

    if-eq p0, p1, :cond_3

    const p1, 0x12345678

    if-ne p0, p1, :cond_2

    return v1

    .line 113
    :cond_2
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid endian tag: 0x%x"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;[Ljava/lang/Object;)V

    return v4

    .line 109
    :cond_3
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    const-string p1, "Big endian dex files are not supported"

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 104
    :cond_4
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    invoke-direct {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 99
    :cond_5
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    .line 100
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Dex version %03d is not supported"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 87
    :cond_6
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;

    invoke-direct {p0, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static verifyOdexHeader(Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Ljava/io/InputStream;->markSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    .line 168
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->mark(I)V

    .line 169
    new-array v0, v0, [B

    .line 171
    :try_start_0
    invoke-static {p0, v0}, Lcom/android/tools/smali/util/Hex;->readFully(Ljava/io/InputStream;[B)V
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    const/4 p0, 0x0

    .line 178
    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyOdexHeader([BI)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 173
    :catch_0
    :try_start_1
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$NotAnOdexFile;

    const-string v1, "File is too short"

    invoke-direct {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$NotAnOdexFile;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 175
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->reset()V

    .line 176
    throw v0

    .line 166
    :cond_0
    const-string p0, "InputStream must support mark"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-void
.end method

.method public static verifyOdexHeader([BI)V
    .locals 3

    .line 190
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/OdexHeaderItem;->getVersion([BI)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    .line 192
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Not a valid odex magic value:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    :goto_0
    const/16 v1, 0x8

    if-ge v0, v1, :cond_0

    .line 194
    aget-byte v1, p0, v0

    invoke-static {v1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, " %02x"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 196
    :cond_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$NotAnOdexFile;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$NotAnOdexFile;-><init>(Ljava/lang/String;)V

    throw p0

    .line 199
    :cond_1
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/OdexHeaderItem;->isSupportedOdexVersion(I)Z

    move-result p0

    if-eqz p0, :cond_2

    return-void

    .line 200
    :cond_2
    new-instance p0, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Odex version %03d is not supported"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile;-><init>(Ljava/lang/String;)V

    throw p0
.end method
