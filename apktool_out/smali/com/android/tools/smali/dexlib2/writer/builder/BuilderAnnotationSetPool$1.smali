.class Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool$1;
.super Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection<",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;Ljava/util/Collection;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;

    invoke-direct {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;)I
    .locals 0

    .line 91
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;->offset:I

    return p0
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)I
    .locals 0

    .line 89
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool$1;->getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;)I

    move-result p0

    return p0
.end method

.method public setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;I)I
    .locals 0

    .line 95
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;->offset:I

    .line 96
    iput p2, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;->offset:I

    return p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;I)I
    .locals 0

    .line 89
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool$1;->setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;I)I

    move-result p0

    return p0
.end method
