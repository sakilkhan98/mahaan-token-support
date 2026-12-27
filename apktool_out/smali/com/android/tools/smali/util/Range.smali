.class public final Lcom/android/tools/smali/util/Range;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final RANGE_LEX_COMPARATOR:Lcom/android/tools/smali/util/Range$1;


# instance fields
.field public allValues:Z

.field public lowerBound:Ljava/lang/Comparable;

.field public lowerOpen:Z

.field public upperBound:Ljava/lang/Comparable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 42
    new-instance v0, Lcom/android/tools/smali/util/Range$1;

    const/4 v1, 0x0

    .line 42
    invoke-direct {v0, v1}, Lcom/android/tools/smali/util/Range$1;-><init>(I)V

    .line 42
    sput-object v0, Lcom/android/tools/smali/util/Range;->RANGE_LEX_COMPARATOR:Lcom/android/tools/smali/util/Range$1;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Comparable;Ljava/lang/Comparable;Z)V
    .locals 0

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 133
    iput-object p1, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 134
    iput-object p2, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 135
    iput-boolean p3, p0, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    const/4 p1, 0x0

    .line 137
    iput-boolean p1, p0, Lcom/android/tools/smali/util/Range;->allValues:Z

    return-void
.end method

.method public static allValues()Lcom/android/tools/smali/util/Range;
    .locals 2

    .line 129
    new-instance v0, Lcom/android/tools/smali/util/Range;

    .line 140
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    .line 141
    iput-boolean v1, v0, Lcom/android/tools/smali/util/Range;->allValues:Z

    const/4 v1, 0x0

    .line 142
    iput-object v1, v0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 143
    iput-object v1, v0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    const/4 v1, 0x0

    .line 144
    iput-boolean v1, v0, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    return-object v0
.end method

.method public static openClosed()Lcom/android/tools/smali/util/Range;
    .locals 3

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 98
    invoke-virtual {v0, v0}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v1

    if-gtz v1, :cond_0

    .line 101
    new-instance v1, Lcom/android/tools/smali/util/Range;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v0, v2}, Lcom/android/tools/smali/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;Z)V

    return-object v1

    .line 99
    :cond_0
    const-string v0, "lowerBound must be <= upperBound"

    invoke-static {v0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public final contains(Ljava/lang/Integer;)Z
    .locals 3

    .line 184
    iget-object v0, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    iget-object v1, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 187
    iget-boolean v2, p0, Lcom/android/tools/smali/util/Range;->allValues:Z

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v1, :cond_2

    .line 192
    iget-boolean p0, p0, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    if-eqz p0, :cond_1

    invoke-virtual {p1, v1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    .line 195
    :cond_1
    invoke-virtual {p1, v1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-gez p0, :cond_2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    .line 203
    invoke-virtual {p1, v0}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-lez p0, :cond_3

    :goto_0
    const/4 p0, 0x0

    return p0

    :cond_3
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 260
    :cond_0
    instance-of v1, p1, Lcom/android/tools/smali/util/Range;

    if-nez v1, :cond_1

    goto :goto_0

    .line 263
    :cond_1
    check-cast p1, Lcom/android/tools/smali/util/Range;

    .line 265
    iget-boolean v1, p0, Lcom/android/tools/smali/util/Range;->allValues:Z

    .line 171
    iget-boolean v2, p1, Lcom/android/tools/smali/util/Range;->allValues:Z

    if-eq v1, v2, :cond_2

    goto :goto_0

    .line 269
    :cond_2
    iget-object v1, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    iget-object v2, p1, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    iget-object v2, p1, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 270
    invoke-static {v1, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean p0, p0, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    .line 163
    iget-boolean p1, p1, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    if-ne p0, p1, :cond_3

    return v0

    :cond_3
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public final hasLowerBound()Z
    .locals 0

    .line 175
    iget-object p0, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final hasUpperBound()Z
    .locals 0

    .line 179
    iget-object p0, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final isConnected(Lcom/android/tools/smali/util/Range;)Z
    .locals 2

    .line 215
    invoke-virtual {p0}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 159
    iget-object v1, p1, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 216
    invoke-interface {v0, v1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v0

    if-gtz v0, :cond_1

    .line 217
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 155
    iget-object p1, p1, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 218
    iget-object p0, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-interface {p1, p0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    if-gtz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public final isEmpty()Z
    .locals 2

    .line 149
    iget-boolean v0, p0, Lcom/android/tools/smali/util/Range;->allValues:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    iget-object v1, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 150
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean p0, p0, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 277
    iget-boolean v0, p0, Lcom/android/tools/smali/util/Range;->allValues:Z

    if-eqz v0, :cond_0

    .line 278
    const-string p0, "[*]"

    return-object p0

    .line 281
    :cond_0
    iget-boolean v0, p0, Lcom/android/tools/smali/util/Range;->lowerOpen:Z

    if-eqz v0, :cond_1

    .line 282
    const-string v0, "("

    goto :goto_0

    .line 284
    :cond_1
    const-string v0, "["

    .line 286
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 292
    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
