.class public abstract Lcom/android/tools/smali/util/AbstractForwardSequentialList;
.super Ljava/util/AbstractSequentialList;
.source "SourceFile"


# direct methods
.method public static access$000(Lcom/android/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;
    .locals 1

    if-ltz p1, :cond_1

    .line 47
    invoke-virtual {p0}, Lcom/android/tools/smali/util/AbstractForwardSequentialList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    .line 49
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0

    .line 40
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method


# virtual methods
.method public abstract iterator()Ljava/util/Iterator;
.end method

.method public listIterator()Ljava/util/ListIterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 115
    invoke-virtual {p0, v0}, Lcom/android/tools/smali/util/AbstractForwardSequentialList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object p0

    return-object p0
.end method

.method public listIterator(I)Ljava/util/ListIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 47
    :try_start_0
    invoke-virtual {p0}, Lcom/android/tools/smali/util/AbstractForwardSequentialList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 49
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/util/NoSuchElementException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 65
    :cond_0
    new-instance v1, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;-><init>(Lcom/android/tools/smali/util/AbstractForwardSequentialList;ILjava/util/Iterator;)V

    return-object v1

    .line 44
    :cond_1
    :try_start_1
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
    :try_end_1
    .catch Ljava/util/NoSuchElementException; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    :catch_0
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method
