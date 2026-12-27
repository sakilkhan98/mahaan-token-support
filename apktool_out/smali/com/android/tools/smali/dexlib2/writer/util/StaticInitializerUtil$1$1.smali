.class Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1$1;
.super Lcom/android/tools/smali/util/AbstractForwardSequentialList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;->getValue()Ljava/util/List;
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
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;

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
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;->val$sortedStaticFields:Ljava/util/SortedSet;

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;->val$lastIndex:I

    add-int/lit8 p0, p0, 0x1

    int-to-long v1, p0

    invoke-interface {v0, v1, v2}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object p0

    .line 64
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;->access$000()Ljava/util/function/Function;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;->val$lastIndex:I

    add-int/lit8 p0, p0, 0x1

    return p0
.end method
