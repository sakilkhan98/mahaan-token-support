.class public final Lcom/android/tools/smali/util/ArraySortedSet;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/SortedSet;


# instance fields
.field public final arr:[Ljava/lang/Object;


# direct methods
.method public constructor <init>([Ljava/lang/Object;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    return-void
.end method

.method public static copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;
    .locals 1

    sget-object v0, Lcom/android/tools/smali/util/Range$1;->INSTANCE:Lcom/android/tools/smali/util/Range$1;

    .line 72
    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->distinct()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 73
    new-instance v0, Lcom/android/tools/smali/util/ArraySortedSet;

    invoke-interface {p0}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/util/ArraySortedSet;-><init>([Ljava/lang/Object;)V

    return-object v0
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)Z
    .locals 0

    .line 125
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 0

    .line 145
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final clear()V
    .locals 0

    .line 160
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final comparator()Ljava/util/Comparator;
    .locals 0

    .line 165
    sget-object p0, Lcom/android/tools/smali/util/Range$1;->INSTANCE:Lcom/android/tools/smali/util/Range$1;

    return-object p0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 1

    .line 96
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    sget-object v0, Lcom/android/tools/smali/util/Range$1;->INSTANCE:Lcom/android/tools/smali/util/Range$1;

    invoke-static {p0, p1, v0}, Ljava/util/Arrays;->binarySearch([Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .locals 1

    .line 135
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 136
    invoke-virtual {p0, v0}, Lcom/android/tools/smali/util/ArraySortedSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 215
    :cond_0
    instance-of v1, p1, Ljava/util/SortedSet;

    iget-object v2, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    if-eqz v1, :cond_5

    .line 216
    check-cast p1, Ljava/util/SortedSet;

    .line 217
    array-length v1, v2

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-eq v1, v2, :cond_1

    return v0

    .line 220
    :cond_1
    invoke-virtual {p0}, Lcom/android/tools/smali/util/ArraySortedSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 91
    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 92
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    .line 95
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 96
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 97
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    :goto_0
    return v0

    .line 101
    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 222
    :cond_5
    instance-of v1, p1, Ljava/util/Set;

    if-eqz v1, :cond_7

    .line 223
    check-cast p1, Ljava/util/Set;

    .line 224
    array-length v1, v2

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v2

    if-eq v1, v2, :cond_6

    return v0

    .line 227
    :cond_6
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/util/ArraySortedSet;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    return p0

    :cond_7
    return v0
.end method

.method public final first()Ljava/lang/Object;
    .locals 1

    .line 186
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v0, p0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 189
    aget-object p0, p0, v0

    return-object p0

    .line 187
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final hashCode()I
    .locals 4

    .line 204
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v3, p0, v1

    .line 205
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return v2
.end method

.method public final headSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 0

    .line 175
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final isEmpty()Z
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length p0, p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 0

    .line 102
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public final last()Ljava/lang/Object;
    .locals 1

    .line 195
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v0, p0

    if-eqz v0, :cond_0

    .line 198
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    return-object p0

    .line 196
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 0

    .line 130
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 0

    .line 155
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 0

    .line 150
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final size()I
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length p0, p0

    return p0
.end method

.method public final subSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 0

    .line 170
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final tailSet(Ljava/lang/Object;)Ljava/util/SortedSet;
    .locals 0

    .line 180
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    invoke-virtual {p0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;

    return-object p0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 2

    .line 113
    array-length v0, p1

    iget-object p0, p0, Lcom/android/tools/smali/util/ArraySortedSet;->arr:[Ljava/lang/Object;

    array-length v1, p0

    if-ge v0, v1, :cond_0

    .line 114
    array-length v0, p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p0, v0, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 116
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 117
    array-length v0, p1

    array-length v1, p0

    if-le v0, v1, :cond_1

    .line 118
    array-length p0, p0

    const/4 v0, 0x0

    aput-object v0, p1, p0

    :cond_1
    return-object p1
.end method
