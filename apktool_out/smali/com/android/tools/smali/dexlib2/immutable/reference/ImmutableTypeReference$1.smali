.class Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference$1;
.super Lcom/android/tools/smali/util/ImmutableConverter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference;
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
.method public isImmutable(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)Z
    .locals 0

    .line 68
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference;

    return p0
.end method

.method public bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 65
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference$1;->isImmutable(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference;
    .locals 0

    .line 74
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference;->of(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 65
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference$1;->makeImmutable(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableTypeReference;

    move-result-object p0

    return-object p0
.end method
