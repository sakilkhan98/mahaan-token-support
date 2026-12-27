.class public Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseFieldReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/Field;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenField"
.end annotation


# instance fields
.field protected field:Lcom/android/tools/smali/dexlib2/iface/Field;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;Lcom/android/tools/smali/dexlib2/iface/Field;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseFieldReference;-><init>()V

    .line 58
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    return-void
.end method


# virtual methods
.method public getAccessFlags()I
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Field;->getAccessFlags()I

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

    .line 82
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getAnnotationRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Field;->getAnnotations()Ljava/util/Set;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteSet(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getDefiningClass()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getFieldReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getDefiningClass()Ljava/lang/String;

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

    .line 86
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Field;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getInitialValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getEncodedValueRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Field;->getInitialValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteNullable(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getFieldReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getFieldReferenceRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/FieldRewriter$RewrittenField;->field:Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
