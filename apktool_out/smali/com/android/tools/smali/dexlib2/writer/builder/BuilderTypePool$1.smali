.class Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool$1;
.super Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection<",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;Ljava/util/Collection;)V
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    invoke-direct {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;)I
    .locals 0

    .line 84
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;->index:I

    return p0
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)I
    .locals 0

    .line 82
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool$1;->getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;)I

    move-result p0

    return p0
.end method

.method public setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;I)I
    .locals 0

    .line 88
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;->index:I

    .line 89
    iput p2, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;->index:I

    return p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;I)I
    .locals 0

    .line 82
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool$1;->setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;I)I

    move-result p0

    return p0
.end method
