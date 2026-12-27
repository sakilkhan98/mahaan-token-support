.class Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteMethodProtoReference(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$methodProtoReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

.field final synthetic val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;->val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;->val$methodProtoReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;-><init>()V

    return-void
.end method


# virtual methods
.method public getParameterTypes()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;->val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;->val$methodProtoReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    .line 186
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getParameterTypes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7$1;

    invoke-direct {v2, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7$1;-><init>(Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 190
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 185
    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteList(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;->val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$7;->val$methodProtoReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
