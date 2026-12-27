.class Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedArrays(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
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
        "+TEncodedArrayKey;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V
    .locals 0

    .line 890
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 890
    check-cast p1, Ljava/util/Map$Entry;

    check-cast p2, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;->compare(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I

    move-result p0

    return p0
.end method

.method public compare(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "+TEncodedArrayKey;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map$Entry<",
            "+TEncodedArrayKey;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 895
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;->getEncodedValueList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 896
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;->getEncodedValueList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 897
    invoke-static {p1, p0}, Lcom/android/tools/smali/util/Hex;->compareAsIterable(Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result p0

    return p0
.end method
