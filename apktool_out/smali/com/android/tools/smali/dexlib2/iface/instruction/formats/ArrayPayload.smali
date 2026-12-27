.class public interface abstract Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/PayloadInstruction;


# virtual methods
.method public abstract getArrayElements()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Number;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getElementWidth()I
.end method
