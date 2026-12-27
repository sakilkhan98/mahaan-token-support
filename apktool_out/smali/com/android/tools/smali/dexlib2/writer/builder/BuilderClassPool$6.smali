.class Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool$6;
.super Lcom/android/tools/smali/util/AbstractForwardSequentialList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;->getParameterAnnotations(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;)Ljava/util/List;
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
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;

.field final synthetic val$parameters:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;Ljava/util/List;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool$6;->this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool$6;->val$parameters:Ljava/util/List;

    .line 40
    invoke-direct {p0}, Ljava/util/AbstractSequentialList;-><init>()V

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;",
            ">;"
        }
    .end annotation

    .line 267
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool$6;->val$parameters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;->access$000()Ljava/util/function/Function;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/BaseStream;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 271
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool$6;->val$parameters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
