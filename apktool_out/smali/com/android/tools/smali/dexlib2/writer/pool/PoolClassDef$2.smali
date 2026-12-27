.class Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;
.super Ljava/util/AbstractCollection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->getMethods()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractCollection<",
        "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            ">;"
        }
    .end annotation

    .line 138
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    iget-object v1, v1, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/SortedSet;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 139
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/SortedSet;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 140
    sget-object p0, Lcom/android/tools/smali/util/Range$1;->INSTANCE:Lcom/android/tools/smali/util/Range$1;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 141
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->directMethods:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef$2;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->virtualMethods:Ljava/util/SortedSet;

    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method
