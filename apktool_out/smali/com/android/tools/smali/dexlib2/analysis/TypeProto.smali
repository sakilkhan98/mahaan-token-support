.class public interface abstract Lcom/android/tools/smali/dexlib2/analysis/TypeProto;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract findMethodIndexInVtable(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)I
.end method

.method public abstract getClassPath()Lcom/android/tools/smali/dexlib2/analysis/ClassPath;
.end method

.method public abstract getCommonSuperclass(Lcom/android/tools/smali/dexlib2/analysis/TypeProto;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;
.end method

.method public abstract getFieldByOffset(I)Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;
.end method

.method public abstract getMethodByVtableIndex(I)Lcom/android/tools/smali/dexlib2/iface/Method;
.end method

.method public abstract getSuperclass()Ljava/lang/String;
.end method

.method public abstract getType()Ljava/lang/String;
.end method

.method public abstract implementsInterface(Ljava/lang/String;)Z
.end method

.method public abstract isInterface()Z
.end method
