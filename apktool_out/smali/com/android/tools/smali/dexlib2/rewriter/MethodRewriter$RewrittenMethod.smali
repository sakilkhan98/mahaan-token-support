.class public Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/Method;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenMethod"
.end annotation


# instance fields
.field protected method:Lcom/android/tools/smali/dexlib2/iface/Method;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;Lcom/android/tools/smali/dexlib2/iface/Method;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodReference;-><init>()V

    .line 60
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result p0

    return p0
.end method

.method public getAnnotations()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getAnnotationRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteSet(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getMethodReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getHiddenApiRestrictions()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/HiddenApiRestriction;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getMethodImplementationRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 101
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object p0

    .line 100
    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteNullable(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getMethodReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getParameterTypes()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getMethodReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getParameters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
            ">;"
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getMethodParameterRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteList(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getMethodReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodRewriter$RewrittenMethod;->method:Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
