.class public Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseFieldReference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenFieldReference"
.end annotation


# instance fields
.field protected fieldReference:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 53
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->fieldReference:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    return-void
.end method


# virtual methods
.method public getDefiningClass()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->fieldReference:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->fieldReference:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldReferenceRewriter$RewrittenFieldReference;->fieldReference:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
