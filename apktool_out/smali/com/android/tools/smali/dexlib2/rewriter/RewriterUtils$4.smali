.class Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$4;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteTypeReference(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$typeReference:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

.field final synthetic val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$4;->val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$4;->val$typeReference:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseTypeReference;-><init>()V

    return-void
.end method


# virtual methods
.method public getType()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$4;->val$typeRewriter:Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils$4;->val$typeReference:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;->rewrite(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
