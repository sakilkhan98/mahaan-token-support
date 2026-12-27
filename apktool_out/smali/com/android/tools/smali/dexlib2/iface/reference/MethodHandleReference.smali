.class public interface abstract Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/Reference;",
        "Ljava/lang/Comparable<",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract compareTo(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)I
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 39
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    invoke-interface {p0, p1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->compareTo(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
.end method

.method public abstract getMethodHandleType()I
.end method

.method public abstract hashCode()I
.end method
