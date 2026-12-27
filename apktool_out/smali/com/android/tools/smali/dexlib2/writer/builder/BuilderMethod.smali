.class public Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/Method;


# instance fields
.field final accessFlags:I

.field annotationSetRefListOffset:I

.field final annotations:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

.field codeItemOffset:I

.field final hiddenApiRestrictions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation
.end field

.field final methodImplementation:Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

.field final methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

.field final parameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;Ljava/util/List;ILcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;I",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/HiddenApiRestriction;",
            ">;",
            "Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;",
            ")V"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->annotationSetRefListOffset:I

    .line 53
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->codeItemOffset:I

    .line 61
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    .line 62
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->parameters:Ljava/util/List;

    .line 63
    iput p3, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->accessFlags:I

    .line 64
    iput-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->annotations:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    .line 65
    iput-object p5, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->hiddenApiRestrictions:Ljava/util/Set;

    .line 66
    iput-object p6, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodImplementation:Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 74
    iget p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->accessFlags:I

    return p0
.end method

.method public getAnnotations()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->annotations:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public bridge synthetic getAnnotations()Ljava/util/Set;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->getAnnotations()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;->definingClass:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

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

    .line 76
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->hiddenApiRestrictions:Ljava/util/Set;

    return-object p0
.end method

.method public getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodImplementation:Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 70
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;->name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getParameterTypes()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;->proto:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;->parameterTypes:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;

    return-object p0
.end method

.method public bridge synthetic getParameterTypes()Ljava/util/List;
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->getParameterTypes()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation

    .line 73
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->parameters:Ljava/util/List;

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;->methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;->proto:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;->returnType:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
