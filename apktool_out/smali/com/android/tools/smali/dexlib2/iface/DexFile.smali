.class public interface abstract Lcom/android/tools/smali/dexlib2/iface/DexFile;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract getClasses()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;
.end method
