.class public Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;
.super Lcom/android/tools/smali/dexlib2/base/BaseMethodParameter;
.source "SourceFile"


# instance fields
.field final annotations:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

.field final name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

.field final type:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/BaseMethodParameter;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->type:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    .line 47
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    .line 48
    iput-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->annotations:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    return-void
.end method


# virtual methods
.method public getAnnotations()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->annotations:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    return-object p0
.end method

.method public bridge synthetic getAnnotations()Ljava/util/Set;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->getAnnotations()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;->type:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
