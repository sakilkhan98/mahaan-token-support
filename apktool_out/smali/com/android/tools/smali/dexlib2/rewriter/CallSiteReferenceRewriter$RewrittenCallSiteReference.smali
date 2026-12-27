.class public Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseCallSiteReference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenCallSiteReference"
.end annotation


# instance fields
.field protected callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    .line 59
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    return-void
.end method


# virtual methods
.method public getExtraArguments()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getExtraArguments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference$1;

    invoke-direct {v1, p0}, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference$1;-><init>(Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;)V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 86
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getMethodHandle()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    .line 68
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    .line 67
    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteMethodHandleReference(Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public getMethodName()Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getMethodProto()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    .line 77
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    .line 78
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodProto()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    .line 76
    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteMethodProtoReference(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/CallSiteReferenceRewriter$RewrittenCallSiteReference;->callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
