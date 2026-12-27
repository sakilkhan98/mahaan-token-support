.class public Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;
.super Lcom/android/tools/smali/dexlib2/base/BaseTryBlock;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenTryBlock"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/base/BaseTryBlock<",
        "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter;

.field protected tryBlock:Lcom/android/tools/smali/dexlib2/iface/TryBlock;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/tools/smali/dexlib2/iface/TryBlock<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter;Lcom/android/tools/smali/dexlib2/iface/TryBlock;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/TryBlock<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
            ">;)V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/BaseTryBlock;-><init>()V

    .line 56
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;->tryBlock:Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    return-void
.end method


# virtual methods
.method public getCodeUnitCount()I
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;->tryBlock:Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result p0

    return p0
.end method

.method public getExceptionHandlers()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getExceptionHandlerRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;->tryBlock:Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteList(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getStartCodeAddress()I
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/TryBlockRewriter$RewrittenTryBlock;->tryBlock:Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result p0

    return p0
.end method
