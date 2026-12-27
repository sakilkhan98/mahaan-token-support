.class final Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;
.source "DialogKillerPatcher.java"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/ClassDef;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PatchedClassDef"
.end annotation


# instance fields
.field private final direct:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation
.end field

.field private final orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

.field private final virtual:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/tools/smali/dexlib2/iface/ClassDef;Ljava/util/List;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;)V"
        }
    .end annotation

    .line 385
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;-><init>()V

    .line 386
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 387
    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->direct:Ljava/util/List;

    .line 388
    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->virtual:Ljava/util/List;

    .line 389
    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .registers 2

    .line 391
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getAccessFlags()I

    move-result v0

    return v0
.end method

.method public getAnnotations()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .line 392
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getAnnotations()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getDirectMethods()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 393
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->direct:Ljava/util/List;

    return-object v0
.end method

.method public getFields()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getFields()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public getInstanceFields()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 395
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public getInterfaces()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 396
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInterfaces()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getMethods()Ljava/lang/Iterable;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 398
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->direct:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->virtual:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 399
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->direct:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 400
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->virtual:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 401
    return-object v0
.end method

.method public getSourceFile()Ljava/lang/String;
    .registers 2

    .line 403
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getSourceFile()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStaticFields()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 404
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getStaticFields()Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public getSuperclass()Ljava/lang/String;
    .registers 2

    .line 405
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .registers 2

    .line 406
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->orig:Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVirtualMethods()Ljava/lang/Iterable;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;->virtual:Ljava/util/List;

    return-object v0
.end method
