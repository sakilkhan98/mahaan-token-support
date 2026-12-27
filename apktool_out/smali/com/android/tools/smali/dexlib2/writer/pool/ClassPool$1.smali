.class Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;->getClassEntryByType(Ljava/lang/CharSequence;)Ljava/util/Map$Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;

.field final synthetic val$classDef:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->val$classDef:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getKey()Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;
    .locals 0

    .line 261
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->val$classDef:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    return-object p0
.end method

.method public bridge synthetic getKey()Ljava/lang/Object;
    .locals 0

    .line 259
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->getKey()Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Ljava/lang/Integer;
    .locals 0

    .line 265
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->val$classDef:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDefIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 0

    .line 259
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->getValue()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public setValue(Ljava/lang/Integer;)Ljava/lang/Integer;
    .locals 1

    .line 269
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->val$classDef:Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;->classDefIndex:I

    return-object p1
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 259
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool$1;->setValue(Ljava/lang/Integer;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
