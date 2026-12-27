.class public interface abstract Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
        ">;"
    }
.end annotation


# virtual methods
.method public abstract compareTo(Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;)I
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 41
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    invoke-interface {p0, p1}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->compareTo(Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;)I

    move-result p0

    return p0
.end method

.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getExceptionType()Ljava/lang/String;
.end method

.method public abstract getExceptionTypeReference()Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;
.end method

.method public abstract getHandlerCodeAddress()I
.end method

.method public abstract hashCode()I
.end method
