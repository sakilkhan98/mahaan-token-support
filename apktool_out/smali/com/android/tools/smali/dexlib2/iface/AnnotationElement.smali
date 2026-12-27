.class public interface abstract Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract compareTo(Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)I
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 41
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    invoke-interface {p0, p1}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->compareTo(Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)I

    move-result p0

    return p0
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;
.end method

.method public abstract hashCode()I
.end method
