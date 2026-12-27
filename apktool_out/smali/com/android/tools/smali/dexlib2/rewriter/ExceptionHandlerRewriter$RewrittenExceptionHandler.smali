.class public Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter$RewrittenExceptionHandler;
.super Lcom/android/tools/smali/dexlib2/base/BaseExceptionHandler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenExceptionHandler"
.end annotation


# instance fields
.field protected exceptionHandler:Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter;Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter$RewrittenExceptionHandler;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/BaseExceptionHandler;-><init>()V

    .line 54
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter$RewrittenExceptionHandler;->exceptionHandler:Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter$RewrittenExceptionHandler;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter$RewrittenExceptionHandler;->exceptionHandler:Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteNullable(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/ExceptionHandlerRewriter$RewrittenExceptionHandler;->exceptionHandler:Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result p0

    return p0
.end method
