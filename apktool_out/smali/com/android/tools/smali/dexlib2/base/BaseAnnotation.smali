.class public abstract Lcom/android/tools/smali/dexlib2/base/BaseAnnotation;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/Annotation;


# static fields
.field public static final BY_TYPE:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "-",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 66
    new-instance v0, Lcom/android/tools/smali/dexlib2/base/BaseAnnotation$1;

    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/base/BaseAnnotation$1;-><init>()V

    sput-object v0, Lcom/android/tools/smali/dexlib2/base/BaseAnnotation;->BY_TYPE:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/tools/smali/dexlib2/iface/Annotation;)I
    .locals 2

    .line 59
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getVisibility()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getVisibility()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 61
    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 63
    :cond_1
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getElements()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getElements()Ljava/util/Set;

    move-result-object p1

    .line 198
    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->toNaturalSortedSet(Ljava/util/Collection;)Ljava/util/SortedSet;

    move-result-object p0

    .line 199
    invoke-static {p1}, Lcom/android/tools/smali/util/Hex;->toNaturalSortedSet(Ljava/util/Collection;)Ljava/util/SortedSet;

    move-result-object p1

    .line 200
    invoke-static {p0, p1}, Lcom/android/tools/smali/util/Hex;->compareAsIterable(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 38
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/base/BaseAnnotation;->compareTo(Lcom/android/tools/smali/dexlib2/iface/Annotation;)I

    move-result p0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 48
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 49
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    .line 50
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getVisibility()I

    move-result v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getVisibility()I

    move-result v2

    if-ne v0, v2, :cond_0

    .line 51
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 52
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getElements()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getElements()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 41
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getVisibility()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 42
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 43
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Annotation;->getElements()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->hashCode()I

    move-result p0

    add-int/2addr p0, v1

    return p0
.end method
