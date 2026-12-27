.class Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;
.super Lcom/android/tools/smali/util/ImmutableConverter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValueFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/util/ImmutableConverter;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isImmutable(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Z
    .locals 0

    .line 149
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValue;

    return p0
.end method

.method public bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 146
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;->isImmutable(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValue;
    .locals 0

    .line 155
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValueFactory;->of(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 146
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValueFactory$1;->makeImmutable(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValue;

    move-result-object p0

    return-object p0
.end method
