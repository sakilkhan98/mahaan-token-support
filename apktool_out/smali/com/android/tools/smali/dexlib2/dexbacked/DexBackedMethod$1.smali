.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;
.super Lcom/android/tools/smali/util/AbstractForwardSequentialList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;->getParameters()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/util/AbstractForwardSequentialList;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

.field final synthetic val$parameterTypes:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;Ljava/util/List;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;->val$parameterTypes:Ljava/util/List;

    .line 40
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation

    .line 148
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/util/ParameterIterator;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;->val$parameterTypes:Ljava/util/List;

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

    .line 149
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;->getParameterAnnotations()Ljava/util/List;

    move-result-object v2

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

    .line 150
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;->getParameterNames()Ljava/util/Iterator;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/ParameterIterator;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/Iterator;)V

    return-object v0
.end method

.method public size()I
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod$1;->val$parameterTypes:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
