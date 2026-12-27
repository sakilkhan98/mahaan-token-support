.class public Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;,
        Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;
    }
.end annotation


# instance fields
.field private annotatations:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;",
            ">;"
        }
    .end annotation
.end field

.field private cursor:I

.field private endLimit:I

.field private hexCols:I

.field private indentLevel:I

.field private outputWidth:I

.field private startLimit:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    const/16 v0, 0x8

    .line 78
    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->hexCols:I

    const/4 v0, -0x1

    .line 80
    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->startLimit:I

    .line 81
    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->endLimit:I

    .line 84
    iput p1, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->outputWidth:I

    return-void
.end method

.method private formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p2, :cond_0

    .line 227
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p2, p3}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "[0x%x, 0x%x) \"%s\""

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 229
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, p3}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "[0x%x, ) \"%s\""

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private formatAnnotation(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 221
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->higherKey(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 222
    invoke-direct {p0, p1, v0, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public varargs annotate(ILjava/lang/String;[Ljava/lang/Object;)V
    .locals 7

    .line 120
    iget v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->startLimit:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1

    iget v4, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->endLimit:I

    if-eq v4, v3, :cond_1

    iget v3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    if-lt v3, v0, :cond_0

    if-ge v3, v4, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    const-string p0, "Annotating outside the parent bounds"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {v2, p0, p1}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    :goto_0
    if-eqz p3, :cond_2

    .line 125
    array-length v0, p3

    if-lez v0, :cond_2

    .line 126
    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 130
    :cond_2
    iget p3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int v0, p3, p1

    .line 135
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v3, p3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 136
    const-string v3, "Cannot add annotation %s, due to existing annotation %s"

    if-nez p3, :cond_4

    .line 138
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    iget v5, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/TreeMap;->lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    if-eqz v4, :cond_6

    .line 140
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 141
    iget-object v5, v5, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-nez v5, :cond_3

    goto :goto_1

    .line 143
    :cond_3
    iget p3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, p3

    .line 145
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p3, p1, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 146
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget-object p3, v5, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, v3, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_4
    if-lez p1, :cond_6

    .line 151
    iget-object v4, p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-nez v4, :cond_5

    goto :goto_1

    .line 153
    :cond_5
    iget p3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, p3

    .line 155
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p3, p1, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    iget-object p3, v4, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    .line 156
    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, v3, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_6
    :goto_1
    if-lez p1, :cond_a

    .line 162
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    iget v5, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/TreeMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v4

    if-eqz v4, :cond_a

    .line 164
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ge v6, v0, :cond_9

    .line 168
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 169
    iget-object v0, p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-nez v0, :cond_8

    .line 176
    iget-object v0, p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 184
    iget v4, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    if-lez v0, :cond_7

    add-int/2addr p1, v4

    .line 179
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v4, p1, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 180
    iget-object p2, p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    .line 181
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    iget-object p2, p2, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    .line 180
    invoke-direct {p0, v6, v5, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, v3, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_7
    add-int/2addr p1, v4

    .line 186
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v4, p1, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 187
    filled-new-array {p0, v5}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Cannot add annotation %s, due to existing annotation endpoint at %d"

    invoke-static {v2, p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 171
    :cond_8
    iget p3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p1, p3

    .line 173
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, p3, p1, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/Integer;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    .line 174
    invoke-direct {p0, v6, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->formatAnnotation(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v2, v3, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_9
    if-ne v6, v0, :cond_a

    .line 192
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    goto :goto_2

    :cond_a
    move-object v1, v2

    :goto_2
    if-nez p3, :cond_b

    .line 202
    new-instance p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    invoke-direct {p3, v2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;-><init>(Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$1;)V

    .line 203
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    iget v4, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4, p3}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    if-nez p1, :cond_c

    .line 206
    iget-object p3, p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    new-instance v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    iget v1, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    invoke-direct {v0, v1, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;-><init>(ILjava/lang/String;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 208
    :cond_c
    new-instance v3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    iget v4, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    invoke-direct {v3, v4, p2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;-><init>(ILjava/lang/String;)V

    iput-object v3, p3, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-nez v1, :cond_d

    .line 212
    new-instance p2, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    invoke-direct {p2, v2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;-><init>(Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$1;)V

    .line 213
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    :cond_d
    :goto_3
    iget p2, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr p2, p1

    iput p2, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    return-void
.end method

.method public varargs annotateTo(ILjava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 106
    iget v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public clearLimit()V
    .locals 1

    const/4 v0, -0x1

    .line 333
    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->startLimit:I

    .line 334
    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->endLimit:I

    return-void
.end method

.method public deindent()V
    .locals 1

    .line 238
    iget v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    if-gez v0, :cond_0

    const/4 v0, 0x0

    .line 240
    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    :cond_0
    return-void
.end method

.method public getAnnotationWidth()I
    .locals 2

    .line 271
    iget v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->hexCols:I

    mul-int/lit8 v1, v0, 0x2

    add-int/lit8 v1, v1, 0x8

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v1

    .line 273
    iget p0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->outputWidth:I

    sub-int/2addr p0, v0

    return p0
.end method

.method public getCursor()I
    .locals 0

    .line 245
    iget p0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    return p0
.end method

.method public indent()V
    .locals 1

    .line 234
    iget v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indentLevel:I

    return-void
.end method

.method public moveBy(I)V
    .locals 1

    .line 102
    iget v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    return-void
.end method

.method public moveTo(I)V
    .locals 0

    .line 93
    iput p1, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->cursor:I

    return-void
.end method

.method public setLimit(II)V
    .locals 0

    .line 328
    iput p1, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->startLimit:I

    .line 329
    iput p2, p0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->endLimit:I

    return-void
.end method

.method public writeAnnotations(Ljava/io/Writer;[BI)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 282
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->getAnnotationWidth()I

    move-result v2

    .line 283
    iget v3, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->outputWidth:I

    sub-int/2addr v3, v2

    add-int/lit8 v3, v3, -0x1

    .line 285
    const-string v4, " "

    const/16 v5, 0x3e8

    invoke-static {v4, v5}, Lcom/android/tools/smali/util/Hex;->repeat(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 287
    new-instance v5, Lcom/android/tools/smali/util/TwoColumnOutput;

    move-object/from16 v6, p1

    invoke-direct {v5, v6, v3, v2}, Lcom/android/tools/smali/util/TwoColumnOutput;-><init>(Ljava/io/Writer;II)V

    .line 289
    iget-object v2, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v2}, Ljava/util/TreeMap;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/Integer;

    .line 290
    iget-object v3, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v3}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Integer;

    .line 292
    iget-object v3, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v3}, Ljava/util/TreeMap;->size()I

    move-result v3

    new-array v3, v3, [Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    .line 293
    iget-object v6, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotatations:Ljava/util/TreeMap;

    invoke-virtual {v6}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;

    const/4 v6, 0x0

    move v7, v6

    .line 295
    :goto_0
    array-length v8, v2

    add-int/lit8 v8, v8, -0x1

    const-string v9, ""

    if-ge v7, v8, :cond_2

    .line 296
    aget-object v8, v2, v7

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/lit8 v10, v7, 0x1

    .line 297
    aget-object v11, v2, v10

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    .line 299
    aget-object v7, v3, v7

    .line 301
    iget-object v12, v7, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->pointAnnotations:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_0

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    .line 302
    iget v14, v13, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->indentLevel:I

    mul-int/lit8 v14, v14, 0x2

    invoke-virtual {v4, v6, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    .line 303
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v13, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v5, v9, v13}, Lcom/android/tools/smali/util/TwoColumnOutput;->write(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 307
    :cond_0
    iget-object v7, v7, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationEndpoint;->rangeAnnotation:Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;

    if-eqz v7, :cond_1

    .line 309
    iget v9, v7, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->indentLevel:I

    mul-int/lit8 v9, v9, 0x2

    invoke-virtual {v4, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 310
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v7, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes$AnnotationItem;->annotation:Ljava/lang/String;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_1
    add-int v7, v8, p3

    sub-int/2addr v11, v8

    .line 315
    iget v8, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->hexCols:I

    invoke-static {v1, v7, v11, v7, v8}, Lcom/android/tools/smali/util/Hex;->dump([BIIII)Ljava/lang/String;

    move-result-object v7

    .line 317
    invoke-virtual {v5, v7, v9}, Lcom/android/tools/smali/util/TwoColumnOutput;->write(Ljava/lang/String;Ljava/lang/String;)V

    move v7, v10

    goto :goto_0

    .line 320
    :cond_2
    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 321
    array-length v3, v1

    if-ge v2, v3, :cond_3

    add-int v3, v2, p3

    .line 322
    array-length v4, v1

    sub-int v4, v4, p3

    sub-int/2addr v4, v2

    iget v0, v0, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->hexCols:I

    invoke-static {v1, v3, v4, v3, v0}, Lcom/android/tools/smali/util/Hex;->dump([BIIII)Ljava/lang/String;

    move-result-object v0

    .line 323
    invoke-virtual {v5, v0, v9}, Lcom/android/tools/smali/util/TwoColumnOutput;->write(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method
