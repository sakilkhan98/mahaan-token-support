.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;",
        ">;"
    }
.end annotation


# instance fields
.field private count:I

.field private previousField:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

.field private previousIndex:I

.field final synthetic this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;

.field final synthetic val$annotationIterator:Lcom/android/tools/smali/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;ILcom/android/tools/smali/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;

    iput-object p4, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->val$annotationIterator:Lcom/android/tools/smali/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;I)V

    return-void
.end method


# virtual methods
.method public readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;"
        }
    .end annotation

    .line 266
    :goto_0
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->count:I

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-object v1, v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->access$400(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;)I

    move-result v1

    .line 272
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;

    if-le v0, v1, :cond_0

    .line 267
    iget-object v0, v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result p1

    invoke-static {v0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->access$502(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;I)I

    .line 268
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeLookaheadIterator;->endOfData()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;

    return-object p0

    .line 272
    :cond_0
    iget-object v0, v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;->val$hiddenApiRestrictionIterator:Ljava/util/Iterator;

    if-eqz v0, :cond_1

    .line 273
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_1
    move v7, v0

    goto :goto_2

    :cond_1
    const/4 v0, 0x7

    goto :goto_1

    .line 276
    :goto_2
    new-instance v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-object v4, v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    iget-object v2, v4, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget v5, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousIndex:I

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->val$annotationIterator:Lcom/android/tools/smali/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;

    move-object v3, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;ILcom/android/tools/smali/dexlib2/dexbacked/util/AnnotationsDirectory$AnnotationIterator;I)V

    .line 278
    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousField:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 279
    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;->of(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object v0

    .line 281
    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousField:Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 282
    iget v2, v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;->fieldIndex:I

    iput v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->previousIndex:I

    .line 284
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;

    iget-boolean v2, v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3;->val$skipDuplicates:Z

    if-eqz v2, :cond_2

    if-eqz p1, :cond_2

    invoke-interface {p1, v0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    move-object p1, v3

    goto :goto_0

    :cond_2
    return-object v1
.end method

.method public bridge synthetic readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Ljava/lang/Object;
    .locals 0

    .line 257
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef$3$1;->readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedField;

    move-result-object p0

    return-object p0
.end method
