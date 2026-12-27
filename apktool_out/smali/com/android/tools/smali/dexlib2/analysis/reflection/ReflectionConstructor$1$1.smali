.class Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1$1;
.super Lcom/android/tools/smali/dexlib2/base/BaseMethodParameter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;->get(I)Lcom/android/tools/smali/dexlib2/iface/MethodParameter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;

.field final synthetic val$index:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;I)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->this$1:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;

    iput p2, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->val$index:I

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/BaseMethodParameter;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 65
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->this$1:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;->access$000(Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1;)[Ljava/lang/Class;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor$1$1;->val$index:I

    aget-object p0, v0, p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/analysis/reflection/util/ReflectionUtils;->javaToDexName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
