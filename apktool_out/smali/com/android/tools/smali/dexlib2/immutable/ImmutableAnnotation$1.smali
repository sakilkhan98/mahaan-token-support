.class Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation$1;
.super Lcom/android/tools/smali/util/ImmutableConverter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation;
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
.method public isImmutable(Lcom/android/tools/smali/dexlib2/iface/Annotation;)Z
    .locals 0

    .line 88
    instance-of p0, p1, Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation;

    return p0
.end method

.method public bridge synthetic isImmutable(Ljava/lang/Object;)Z
    .locals 0

    .line 85
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation$1;->isImmutable(Lcom/android/tools/smali/dexlib2/iface/Annotation;)Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Lcom/android/tools/smali/dexlib2/iface/Annotation;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation;
    .locals 0

    .line 94
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation;->of(Lcom/android/tools/smali/dexlib2/iface/Annotation;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic makeImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 85
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation$1;->makeImmutable(Lcom/android/tools/smali/dexlib2/iface/Annotation;)Lcom/android/tools/smali/dexlib2/immutable/ImmutableAnnotation;

    move-result-object p0

    return-object p0
.end method
