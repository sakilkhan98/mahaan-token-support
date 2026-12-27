.class public Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/DexFileFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DexEntryFinder"
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private final dexContainer:Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
            ">;"
        }
    .end annotation
.end field

.field private final filename:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
            ">;)V"
        }
    .end annotation

    .line 380
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 381
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    .line 382
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;

    return-void
.end method


# virtual methods
.method public findEntry(Ljava/lang/String;Z)Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 388
    const-string v0, "Entry %s in %s is not a dex file"

    if-eqz p2, :cond_1

    .line 390
    :try_start_0
    iget-object p2, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {p2, p1}, Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object p2

    if-eqz p2, :cond_0

    return-object p2

    .line 392
    :cond_0
    new-instance p2, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    const-string v1, "Could not find entry %s in %s."

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {p2, v1, v2}, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2
    :try_end_0
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_0 .. :try_end_0} :catch_0

    .line 396
    :catch_0
    new-instance p2, Lcom/android/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p2, v0, p0}, Lcom/android/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 401
    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 402
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 403
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 404
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 405
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;->getDexEntryNames()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 406
    invoke-static {v5, p1}, Lcom/android/tools/smali/dexlib2/DexFileFactory;->access$000(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 408
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 409
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {v6, v5}, Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object v5

    .line 411
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 412
    :cond_3
    invoke-static {v5, p1}, Lcom/android/tools/smali/dexlib2/DexFileFactory;->access$100(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 413
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 414
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->dexContainer:Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;

    invoke-interface {v6, v5}, Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    move-result-object v5

    .line 416
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 421
    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v4, v5, :cond_5

    .line 423
    :try_start_1
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
    :try_end_1
    .catch Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$NotADexFile; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    .line 427
    :catch_1
    new-instance p1, Lcom/android/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;

    .line 428
    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lcom/android/tools/smali/dexlib2/DexFileFactory$UnsupportedFileTypeException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p1

    .line 431
    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, ": "

    const-string v4, " match "

    const-string v7, ", "

    if-gt v0, v5, :cond_8

    .line 440
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-eqz p2, :cond_7

    .line 444
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-gt p2, v5, :cond_6

    .line 450
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;

    return-object p0

    .line 445
    :cond_6
    new-instance p2, Lcom/android/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    .line 447
    invoke-static {v2, v7}, Lcom/android/tools/smali/util/Hex;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 445
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Multiple dex entries in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v6, [Ljava/lang/Object;

    invoke-direct {p2, p0, p1}, Lcom/android/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 441
    :cond_7
    new-instance p2, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Could not find a dex entry in %s matching %s"

    invoke-direct {p2, p1, p0}, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexFileNotFoundException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p2

    .line 434
    :cond_8
    new-instance v0, Lcom/android/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$DexEntryFinder;->filename:Ljava/lang/String;

    .line 436
    invoke-static {p2, v7}, Lcom/android/tools/smali/util/Hex;->join(Ljava/util/Collection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 434
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Multiple entries in "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v6, [Ljava/lang/Object;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/smali/dexlib2/DexFileFactory$MultipleMatchingDexEntriesException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw v0
.end method
