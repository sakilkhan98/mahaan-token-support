.class Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeTypeLists(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/util/Map$Entry<",
        "+TType",
        "ListKey;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V
    .locals 0

    .line 861
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 861
    check-cast p1, Ljava/util/Map$Entry;

    check-cast p2, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;->compare(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I

    move-result p0

    return p0
.end method

.method public compare(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "+TType",
            "ListKey;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map$Entry<",
            "+TType",
            "ListKey;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 867
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    .line 868
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p1

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    .line 869
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    .line 866
    invoke-static {p1, p0}, Lcom/android/tools/smali/util/Hex;->compareAsIterable(Ljava/util/Collection;Ljava/util/Collection;)I

    move-result p0

    return p0
.end method
