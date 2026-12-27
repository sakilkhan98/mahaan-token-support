.class public Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;
.implements Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "BaseRewrittenLocalInfoDebugItem"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;",
        ":",
        "Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;",
        "Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;"
    }
.end annotation


# instance fields
.field protected debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter;Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    return-void
.end method


# virtual methods
.method public getCodeAddress()I
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result p0

    return p0
.end method

.method public getDebugItemType()I
    .locals 0

    .line 73
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getDebugItemType()I

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;->getSignature()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getTypeRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DebugItemRewriter$BaseRewrittenLocalInfoDebugItem;->debugItem:Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteNullable(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
