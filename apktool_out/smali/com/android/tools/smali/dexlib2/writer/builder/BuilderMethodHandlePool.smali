.class public Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;
.super Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;",
        "Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection<",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;",
        ">;"
    }
.end annotation


# instance fields
.field private final internedItems:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;)V

    .line 49
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method


# virtual methods
.method public bridge synthetic getFieldReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;
    .locals 0

    .line 46
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->getFieldReference(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public getFieldReference(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;
    .locals 0

    .line 92
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    return-object p0
.end method

.method public getItemCount()I
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method

.method public getItemIndex(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)I
    .locals 0

    .line 102
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    return p0
.end method

.method public bridge synthetic getItemIndex(Ljava/lang/Object;)I
    .locals 0

    .line 46
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->getItemIndex(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public getItems()Ljava/util/Collection;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "+",
            "Ljava/util/Map$Entry<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 108
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool$1;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool$1;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;Ljava/util/Collection;)V

    return-object v0
.end method

.method public bridge synthetic getMethodReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;
    .locals 0

    .line 46
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->getMethodReference(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    return-object p0
.end method

.method public getMethodReference(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;
    .locals 0

    .line 97
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    return-object p0
.end method

.method public internMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    if-eqz v0, :cond_0

    return-object v0

    .line 63
    :cond_0
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 81
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string v0, "Invalid method handle type: %d"

    invoke-static {p1, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    .line 76
    :pswitch_0
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;->dexBuilder:Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;

    .line 77
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 76
    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v0

    goto :goto_0

    .line 68
    :pswitch_1
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;->dexBuilder:Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;

    .line 69
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 68
    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object v0

    .line 84
    :goto_0
    new-instance v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result p1

    invoke-direct {v1, p1, v0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;-><init>(ILcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;)V

    .line 86
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internedItems:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, v1, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
