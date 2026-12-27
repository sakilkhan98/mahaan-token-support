.class Lcom/android/tools/smali/dexlib2/analysis/ClassPath$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/analysis/ClassPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/ClassPath;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassPath$2;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;
    .locals 1

    .line 168
    new-instance v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassPath$2;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->isArt()Z

    move-result p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;-><init>(Z)V

    return-object v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 166
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath$2;->get()Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;

    move-result-object p0

    return-object p0
.end method
