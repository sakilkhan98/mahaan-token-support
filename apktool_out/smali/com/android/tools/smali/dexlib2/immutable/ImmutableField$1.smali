.class Lcom/android/tools/smali/dexlib2/immutable/ImmutableField$1;
.super Lcom/android/tools/smali/util/ImmutableConverter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/immutable/ImmutableField;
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
.method public isImmutable(Lcom/android/tools/smali/dexlib2/iface/Field;)Z
    .locals 0

    .line 110
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/immutable/ImmutableField;

    return p0
.end method

.method public bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 107
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableField$1;->isImmutable(Lcom/android/tools/smali/dexlib2/iface/Field;)Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Lcom/android/tools/smali/dexlib2/iface/Field;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableField;
    .locals 0

    .line 116
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableField;->of(Lcom/android/tools/smali/dexlib2/iface/Field;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableField;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 107
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableField$1;->makeImmutable(Lcom/android/tools/smali/dexlib2/iface/Field;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableField;

    move-result-object p0

    return-object p0
.end method
