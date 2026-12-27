.class Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock$1;
.super Lcom/android/tools/smali/util/ImmutableConverter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;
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
.method public isImmutable(Lcom/android/tools/smali/dexlib2/iface/TryBlock;)Z
    .locals 0

    .line 82
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;

    return p0
.end method

.method public bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 79
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock$1;->isImmutable(Lcom/android/tools/smali/dexlib2/iface/TryBlock;)Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Lcom/android/tools/smali/dexlib2/iface/TryBlock;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/TryBlock<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;"
        }
    .end annotation

    .line 88
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;->of(Lcom/android/tools/smali/dexlib2/iface/TryBlock;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 79
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock$1;->makeImmutable(Lcom/android/tools/smali/dexlib2/iface/TryBlock;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableTryBlock;

    move-result-object p0

    return-object p0
.end method
