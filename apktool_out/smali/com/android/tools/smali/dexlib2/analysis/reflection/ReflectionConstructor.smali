.class public Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/Method;


# instance fields
.field private final constructor:Ljava/lang/reflect/Constructor;


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Constructor;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->constructor:Ljava/lang/reflect/Constructor;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->constructor:Ljava/lang/reflect/Constructor;

    invoke-virtual {p0}, Ljava/lang/reflect/Constructor;->getModifiers()I

    move-result p0

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .line 89
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->constructor:Ljava/lang/reflect/Constructor;

    invoke-virtual {p0}, Ljava/lang/reflect/Constructor;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/analysis/reflection/util/ReflectionUtils;->javaToDexName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getHiddenApiRestrictions()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .line 123
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method public getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->constructor:Ljava/lang/reflect/Constructor;

    invoke-virtual {p0}, Ljava/lang/reflect/Constructor;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getParameterTypes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 105
    new-instance v0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;-><init>(Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;)V

    return-object v0
.end method

.method public getParameters()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->constructor:Ljava/lang/reflect/Constructor;

    .line 59
    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;

    invoke-direct {v1, p0, v0}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;-><init>(Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;Ljava/lang/reflect/Constructor;)V

    return-object v1
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    .line 119
    const-string p0, "V"

    return-object p0
.end method
