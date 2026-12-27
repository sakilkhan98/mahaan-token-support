.class public Lcom/android/tools/smali/dexlib2/analysis/PrimitiveProto;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/analysis/TypeProto;


# instance fields
.field protected final classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

.field protected final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/ClassPath;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/PrimitiveProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    .line 47
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/analysis/PrimitiveProto;->type:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public findMethodIndexInVtable(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)I
    .locals 0

    const/4 p0, -0x1

    return p0
.end method

.method public getClassPath()Lcom/android/tools/smali/dexlib2/analysis/ClassPath;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/PrimitiveProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    return-object p0
.end method

.method public getCommonSuperclass(Lcom/android/tools/smali/dexlib2/analysis/TypeProto;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;
    .locals 2

    .line 57
    new-instance p0, Lcom/android/tools/smali/util/ExceptionWithContext;

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    .line 67
    const-string v1, "Cannot call getCommonSuperclass on PrimitiveProto"

    invoke-direct {p0, v0, v1, p1}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 57
    throw p0
.end method

.method public getFieldByOffset(I)Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMethodByVtableIndex(I)Lcom/android/tools/smali/dexlib2/iface/Method;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/PrimitiveProto;->type:Ljava/lang/String;

    return-object p0
.end method

.method public implementsInterface(Ljava/lang/String;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public isInterface()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/PrimitiveProto;->type:Ljava/lang/String;

    return-object p0
.end method
