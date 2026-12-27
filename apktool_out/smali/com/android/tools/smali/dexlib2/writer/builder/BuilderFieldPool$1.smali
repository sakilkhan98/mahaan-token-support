.class Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool$1;
.super Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection<",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;Ljava/util/Collection;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;

    invoke-direct {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;)I
    .locals 0

    .line 96
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;->index:I

    return p0
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)I
    .locals 0

    .line 94
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool$1;->getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;)I

    move-result p0

    return p0
.end method

.method public setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;I)I
    .locals 0

    .line 100
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;->index:I

    .line 101
    iput p2, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;->index:I

    return p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;I)I
    .locals 0

    .line 94
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool$1;->setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;I)I

    move-result p0

    return p0
.end method
