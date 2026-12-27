.class Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/writer/DexWriter;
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
        "+TCallSiteKey;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 262
    check-cast p1, Ljava/util/Map$Entry;

    check-cast p2, Ljava/util/Map$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;->compare(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I

    move-result p0

    return p0
.end method

.method public compare(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "+TCallSiteKey;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map$Entry<",
            "+TCallSiteKey;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 265
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    iget-object v1, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {v0, v2}, Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;->getEncodedCallSite(Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v0

    .line 266
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/DexWriter;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0, v2}, Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;->getEncodedCallSite(Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result p0

    .line 267
    invoke-static {v0, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    if-eqz p0, :cond_0

    return p0

    .line 269
    :cond_0
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
