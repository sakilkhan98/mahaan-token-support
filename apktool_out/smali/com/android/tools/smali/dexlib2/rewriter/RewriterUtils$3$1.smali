.class Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3;

.field final synthetic val$iterator:Ljava/util/Iterator;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3;Ljava/util/Iterator;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;->val$iterator:Ljava/util/Iterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;->val$iterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 123
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3;->val$rewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;->val$iterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteNullable(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$3$1;->val$iterator:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
