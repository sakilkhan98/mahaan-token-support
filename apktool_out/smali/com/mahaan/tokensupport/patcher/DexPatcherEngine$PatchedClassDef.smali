.class final Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/ClassDef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PatchedClassDef"
.end annotation


# instance fields
.field private allMethods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation
.end field

.field private final directMethods:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation
.end field

.field private final orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

.field private final virtualMethods:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/iface/ClassDef;Ljava/lang/Iterable;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;)V"
        }
    .end annotation

    .line 641
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;-><init>()V

    .line 642
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 643
    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->directMethods:Ljava/lang/Iterable;

    .line 644
    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->virtualMethods:Ljava/lang/Iterable;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 654
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getAccessFlags()I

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

    .line 674
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDirectMethods()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 694
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->directMethods:Ljava/lang/Iterable;

    return-object p0
.end method

.method public getFields()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 689
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getFields()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public getInstanceFields()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 684
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public getInterfaces()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 664
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getMethods()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 704
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->allMethods:Ljava/util/List;

    if-nez v0, :cond_2

    .line 705
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 706
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->directMethods:Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 707
    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->virtualMethods:Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 708
    :cond_1
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->allMethods:Ljava/util/List;

    .line 710
    :cond_2
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->allMethods:Ljava/util/List;

    return-object p0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 669
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getStaticFields()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 679
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getStaticFields()Ljava/lang/Iterable;

    move-result-object p0

    return-object p0
.end method

.method public getSuperclass()Ljava/lang/String;
    .locals 0

    .line 659
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 649
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getVirtualMethods()Ljava/lang/Iterable;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 699
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;->virtualMethods:Ljava/lang/Iterable;

    return-object p0
.end method
