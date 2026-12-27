.class public Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;
.super Lcom/android/tools/smali/dexlib2/base/BaseAnnotationElement;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenAnnotationElement"
.end annotation


# instance fields
.field protected annotationElement:Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter;Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/BaseAnnotationElement;-><init>()V

    .line 54
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->annotationElement:Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->annotationElement:Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getEncodedValueRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/AnnotationElementRewriter$RewrittenAnnotationElement;->annotationElement:Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    return-object p0
.end method
