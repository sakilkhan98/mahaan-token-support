.class public Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RewrittenDexFile"
.end annotation


# instance fields
.field protected final dexFile:Lcom/android/tools/smali/dexlib2/iface/DexFile;

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter;Lcom/android/tools/smali/dexlib2/iface/DexFile;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lcom/android/tools/smali/dexlib2/iface/DexFile;

    return-void
.end method


# virtual methods
.method public getClasses()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->this$0:Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter;->rewriters:Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/rewriter/Rewriters;->getClassDefRewriter()Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lcom/android/tools/smali/dexlib2/iface/DexFile;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/rewriter/RewriterUtils;->rewriteSet(Lcom/android/tools/smali/dexlib2/rewriter/Rewriter;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 0

    .line 63
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/rewriter/DexFileRewriter$RewrittenDexFile;->dexFile:Lcom/android/tools/smali/dexlib2/iface/DexFile;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/DexFile;->getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p0

    return-object p0
.end method
