.class public interface abstract Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/reference/Reference;


# virtual methods
.method public abstract equals(Ljava/lang/Object;)Z
.end method

.method public abstract getExtraArguments()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMethodHandle()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;
.end method

.method public abstract getMethodName()Ljava/lang/String;
.end method

.method public abstract getMethodProto()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract hashCode()I
.end method
