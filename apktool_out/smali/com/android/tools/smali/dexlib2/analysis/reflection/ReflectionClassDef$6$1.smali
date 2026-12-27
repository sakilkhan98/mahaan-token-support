.class Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Ljava/lang/reflect/Constructor;",
        "Lcom/android/tools/smali/dexlib2/iface/Method;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6$1;->this$1:Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/reflect/Constructor;)Lcom/android/tools/smali/dexlib2/iface/Method;
    .locals 0

    .line 222
    new-instance p0, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionConstructor;-><init>(Ljava/lang/reflect/Constructor;)V

    return-object p0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 220
    check-cast p1, Ljava/lang/reflect/Constructor;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef$6$1;->apply(Ljava/lang/reflect/Constructor;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object p0

    return-object p0
.end method
