.class public Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenMethodReference"
.end annotation


# instance fields
.field protected methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;-><init>()V

    .line 56
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    return-void
.end method


# virtual methods
.method public getDefiningClass()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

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

    .line 68
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 69
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference$1;

    invoke-direct {v2, p0}, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference$1;-><init>(Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 74
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 68
    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteList(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
