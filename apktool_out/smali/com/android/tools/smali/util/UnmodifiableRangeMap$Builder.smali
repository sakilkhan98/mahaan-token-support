.class public final Lcom/android/tools/smali/util/UnmodifiableRangeMap$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final entries:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final build()Lcom/android/tools/smali/util/UnmodifiableRangeMap;
    .locals 9

    .line 98
    new-instance v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;-><init>(I)V

    iget-object p0, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/ArrayList;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 101
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 102
    :goto_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_b

    .line 103
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/util/Range;

    if-lez v2, :cond_a

    add-int/lit8 v4, v2, -0x1

    .line 105
    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/util/Range;

    .line 106
    invoke-virtual {v3, v4}, Lcom/android/tools/smali/util/Range;->isConnected(Lcom/android/tools/smali/util/Range;)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 223
    iget-object v5, v3, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    iget-object v6, v3, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-virtual {v3, v4}, Lcom/android/tools/smali/util/Range;->isConnected(Lcom/android/tools/smali/util/Range;)Z

    move-result v7

    if-nez v7, :cond_0

    const/4 v5, 0x0

    goto/16 :goto_7

    .line 230
    :cond_0
    invoke-virtual {v3}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v4}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result v7

    iget-object v8, v4, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    if-nez v7, :cond_1

    goto :goto_2

    .line 232
    :cond_1
    invoke-static {v6, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 233
    iget-boolean v6, v3, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    if-eqz v6, :cond_2

    :goto_1
    move-object v6, v3

    goto :goto_3

    :cond_2
    move-object v6, v4

    goto :goto_3

    .line 235
    :cond_3
    invoke-interface {v6, v8}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v6

    if-lez v6, :cond_2

    goto :goto_1

    .line 231
    :cond_4
    :goto_2
    invoke-virtual {v3}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 240
    :goto_3
    invoke-virtual {v3}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-virtual {v4}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v7

    iget-object v8, v4, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    if-nez v7, :cond_5

    goto :goto_5

    .line 242
    :cond_5
    invoke-static {v5, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    :cond_6
    move-object v5, v4

    goto :goto_6

    .line 245
    :cond_7
    invoke-interface {v5, v8}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v5

    if-gez v5, :cond_6

    :goto_4
    move-object v5, v3

    goto :goto_6

    .line 241
    :cond_8
    :goto_5
    invoke-virtual {v3}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_4

    .line 248
    :goto_6
    new-instance v7, Lcom/android/tools/smali/util/Range;

    .line 155
    iget-object v8, v6, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 159
    iget-object v5, v5, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 163
    iget-boolean v6, v6, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    .line 252
    invoke-direct {v7, v8, v5, v6}, Lcom/android/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;Z)V

    move-object v5, v7

    .line 106
    :goto_7
    invoke-virtual {v5}, Lcom/android/tools/smali/util/Range;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    goto :goto_8

    .line 107
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Overlapping ranges: range "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " overlaps with entry "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_a
    :goto_8
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 115
    :cond_b
    new-instance p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap;

    .line 43
    invoke-direct {p0, v0, v1}, Lcom/android/tools/smali/util/UnmodifiableRangeMap;-><init>(Ljava/util/List;Ljava/util/List;)V

    return-object p0
.end method

.method public final put(Lcom/android/tools/smali/util/Range;Ljava/lang/Short;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 84
    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 87
    new-instance v0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;

    invoke-direct {v0, p1, p2}, Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;-><init>(Lcom/android/tools/smali/util/Range;Ljava/lang/Short;)V

    iget-object p0, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$Builder;->entries:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 85
    :cond_0
    const-string p0, "Ranges cannot be empty"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-void

    .line 81
    :cond_1
    const-string p0, "Both range and value must be non-null"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;)V

    return-void
.end method
