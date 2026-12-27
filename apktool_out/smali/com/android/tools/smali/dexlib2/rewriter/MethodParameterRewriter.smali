.class public Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter$RewrittenMethodParameter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/tools/smali/dexlib2/rewriter/Rewriter<",
        "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
        ">;"
    }
.end annotation


# instance fields
.field protected final rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    return-void
.end method


# virtual methods
.method public rewrite(Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/iface/MethodParameter;
    .locals 1

    .line 49
    new-instance v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter$RewrittenMethodParameter;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter$RewrittenMethodParameter;-><init>(Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter;Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)V

    return-object v0
.end method

.method public bridge synthetic rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 41
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/rewriter/MethodParameterRewriter;->rewrite(Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/iface/MethodParameter;

    move-result-object p0

    return-object p0
.end method
