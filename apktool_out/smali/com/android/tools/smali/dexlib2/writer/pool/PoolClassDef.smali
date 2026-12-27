.class Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/ClassDef;


# instance fields
.field annotationDirectoryOffset:I

.field final classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

.field classDefIndex:I

.field final directMethods:Ljava/util/SortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation
.end field

.field final instanceFields:Ljava/util/SortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field

.field final interfaces:Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final staticFields:Ljava/util/SortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field

.field final virtualMethods:Ljava/util/SortedSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)V
    .locals 3

    .line 64
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;-><init>()V

    const/4 v0, -0x1

    .line 61
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDefIndex:I

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->annotationDirectoryOffset:I

    .line 65
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 67
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key;

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->interfaces:Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key;

    .line 69
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getStaticFields()Ljava/lang/Iterable;

    move-result-object v0

    invoke-static {v0}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v0

    .line 68
    invoke-static {v0}, Lcom/android/tools/smali/util/ArraySortedSet;->copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->staticFields:Ljava/util/SortedSet;

    .line 71
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object v0

    invoke-static {v0}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v0

    .line 70
    invoke-static {v0}, Lcom/android/tools/smali/util/ArraySortedSet;->copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->instanceFields:Ljava/util/SortedSet;

    .line 73
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v0

    invoke-static {v0}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    sget-object v1, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;->TRANSFORM:Ljava/util/function/Function;

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 74
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    .line 72
    invoke-static {v0}, Lcom/android/tools/smali/util/ArraySortedSet;->copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/SortedSet;

    .line 76
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 77
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    .line 75
    invoke-static {p1}, Lcom/android/tools/smali/util/ArraySortedSet;->copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/SortedSet;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result p0

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDirectMethods()Ljava/lang/Iterable;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getDirectMethods()Ljava/util/SortedSet;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethods()Ljava/util/SortedSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 128
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/SortedSet;

    return-object p0
.end method

.method public bridge synthetic getFields()Ljava/lang/Iterable;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getFields()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getFields()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 113
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$1;-><init>(Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;)V

    return-object v0
.end method

.method public bridge synthetic getInstanceFields()Ljava/lang/Iterable;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getInstanceFields()Ljava/util/SortedSet;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFields()Ljava/util/SortedSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->instanceFields:Ljava/util/SortedSet;

    return-object p0
.end method

.method public getInterfaces()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 93
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->interfaces:Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key;->types:Ljava/util/Collection;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public bridge synthetic getMethods()Ljava/lang/Iterable;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getMethods()Ljava/util/Collection;

    move-result-object p0

    return-object p0
.end method

.method public getMethods()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 136
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;-><init>(Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;)V

    return-object v0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getStaticFields()Ljava/lang/Iterable;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getStaticFields()Ljava/util/SortedSet;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/util/SortedSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 105
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->staticFields:Ljava/util/SortedSet;

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDef:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getVirtualMethods()Ljava/lang/Iterable;
    .locals 0

    .line 53
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getVirtualMethods()Ljava/util/SortedSet;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/util/SortedSet;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/SortedSet<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/SortedSet;

    return-object p0
.end method
