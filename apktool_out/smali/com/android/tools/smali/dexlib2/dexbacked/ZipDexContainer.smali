.class public Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException;,
        Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
        ">;"
    }
.end annotation


# instance fields
.field private entries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final ignoreInvalid:Z

.field private final opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

.field private final zipFilePath:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;Lcom/android/tools/smali/dexlib2/Opcodes;)V
    .locals 1

    const/4 v0, 0x1

    .line 88
    invoke-direct {p0, p1, p2, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;-><init>(Ljava/io/File;Lcom/android/tools/smali/dexlib2/Opcodes;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/android/tools/smali/dexlib2/Opcodes;Z)V
    .locals 0

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->zipFilePath:Ljava/io/File;

    .line 100
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    .line 101
    iput-boolean p3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->ignoreInvalid:Z

    return-void
.end method

.method public static synthetic access$000(Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;)Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    return-object p0
.end method

.method private getEntries()Ljava/util/Map;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/Map;

    if-eqz v0, :cond_0

    return-object v0

    .line 122
    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/Map;

    .line 123
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getZipFile()Ljava/util/zip/ZipFile;

    move-result-object v0

    .line 124
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 125
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 127
    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 128
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 129
    invoke-virtual {p0, v0, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->isDex(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 130
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_4

    :cond_2
    const/4 v2, 0x1

    move v3, v2

    :goto_1
    if-ne v3, v2, :cond_3

    .line 135
    const-string v4, "classes.dex"

    goto :goto_2

    :cond_3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "classes"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ".dex"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 136
    :goto_2
    invoke-virtual {v1, v4}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    if-nez v4, :cond_5

    .line 143
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 144
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 145
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    .line 146
    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 147
    invoke-direct {p0, v0, v5}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->loadDexFilesFromZipEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)V

    goto :goto_3

    .line 150
    :cond_4
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object p0

    .line 140
    :cond_5
    :try_start_1
    invoke-direct {p0, v0, v4}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->loadDexFilesFromZipEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :goto_4
    if-eqz v0, :cond_6

    .line 123
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_5
    throw p0
.end method

.method private loadDexFilesFromZipEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    invoke-virtual/range {p2 .. p2}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v5

    .line 157
    invoke-virtual/range {p1 .. p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v7

    .line 158
    :try_start_0
    invoke-static {v7}, Lcom/android/tools/smali/util/Hex;->toByteArray(Ljava/io/InputStream;)[B

    move-result-object v3

    const/4 v0, 0x0

    move v13, v0

    move v14, v13

    .line 159
    :goto_0
    array-length v0, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ge v13, v0, :cond_3

    .line 164
    :try_start_1
    new-instance v8, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v9, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;
    :try_end_1
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object v10, v3

    :try_start_2
    invoke-direct/range {v8 .. v13}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZI)V
    :try_end_2
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 165
    :try_start_3
    invoke-virtual {v8}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->isDexContainerLastEntry()Z

    move-result v0

    .line 166
    invoke-virtual {v8}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getFileSize()I

    move-result v1
    :try_end_3
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    move v8, v0

    move v9, v1

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_4

    :catch_0
    move-object v3, v10

    .line 168
    :catch_1
    :try_start_4
    iget-boolean v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->ignoreInvalid:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v0, :cond_0

    .line 208
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    return-void

    .line 172
    :cond_0
    :try_start_5
    array-length v0, v3

    sub-int v1, v0, v13

    const/4 v0, 0x1

    goto :goto_1

    .line 174
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p2 .. p2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v14, :cond_1

    if-eqz v8, :cond_1

    const-string v1, ""

    goto :goto_3

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 175
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;

    move-object v1, p0

    move v4, v13

    invoke-direct/range {v0 .. v6}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;Ljava/lang/String;[BIJ)V

    move v13, v4

    .line 202
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->entries:Ljava/util/Map;

    invoke-interface {v4, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    add-int/2addr v13, v9

    if-eqz v8, :cond_2

    .line 208
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    return-void

    :cond_2
    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V

    return-void

    :goto_4
    if-eqz v7, :cond_4

    .line 157
    :try_start_6
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_5
    throw p0
.end method


# virtual methods
.method public getDexEntryNames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getEntries()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 219
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getEntries()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;

    return-object p0
.end method

.method public bridge synthetic getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;

    move-result-object p0

    return-object p0
.end method

.method public getZipFile()Ljava/util/zip/ZipFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 249
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->zipFilePath:Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 251
    :catch_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException;-><init>()V

    throw p0
.end method

.method public isDex(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p0, 0x0

    .line 235
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p1, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_0 .. :try_end_0} :catch_0

    .line 236
    :try_start_1
    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/util/DexUtil;->verifyDexHeader(Ljava/io/InputStream;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 237
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_2 .. :try_end_2} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_2 .. :try_end_2} :catch_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    .line 235
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$InvalidFile; {:try_start_4 .. :try_end_4} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/util/DexUtil$UnsupportedFile; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    return p0
.end method

.method public isZipFile()Z
    .locals 2

    const/4 v0, 0x0

    .line 223
    :try_start_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->getZipFile()Ljava/util/zip/ZipFile;

    move-result-object p0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    .line 225
    invoke-virtual {p0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$NotAZipFileException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return v1

    :catch_0
    return v0
.end method
