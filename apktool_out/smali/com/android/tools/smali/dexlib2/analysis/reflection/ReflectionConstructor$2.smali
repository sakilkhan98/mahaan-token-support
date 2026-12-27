.class Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;
.super Ljava/util/AbstractList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->getParameterTypes()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private final parameters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;->this$0:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 106
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;->getParameters()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;->parameters:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 105
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/lang/String;
    .locals 0

    .line 109
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;->parameters:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 113
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$2;->parameters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
