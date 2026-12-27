.class public Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/tools/smali/dexlib2/rewriter/Rewriter<",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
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
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    return-void
.end method


# virtual methods
.method public rewrite(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;
    .locals 1

    .line 49
    new-instance v0, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter$RewrittenMethodReference;-><init>(Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-object v0
.end method

.method public bridge synthetic rewrite(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 41
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/rewriter/MethodReferenceRewriter;->rewrite(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p0

    return-object p0
.end method
