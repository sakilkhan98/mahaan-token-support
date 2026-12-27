.class Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$6;
.super Ljava/util/AbstractCollection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractCollection<",
        "Ljava/util/Map$Entry<",
        "Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$6;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 544
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$6$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$6$1;-><init>(Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$6;)V

    return-object v0
.end method

.method public size()I
    .locals 0

    .line 562
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$6;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;->internedItems:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    return p0
.end method
