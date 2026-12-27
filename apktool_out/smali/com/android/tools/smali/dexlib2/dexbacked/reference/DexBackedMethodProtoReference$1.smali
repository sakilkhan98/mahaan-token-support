.class Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/util/FixedSizeList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->getParameterTypes()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/dexbacked/util/FixedSizeList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;

.field final synthetic val$paramListStart:I

.field final synthetic val$parameterCount:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;II)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;

    iput p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->val$paramListStart:I

    iput p3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->val$parameterCount:I

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/FixedSizeList;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic readItem(I)Ljava/lang/Object;
    .locals 0

    .line 62
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->readItem(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readItem(I)Ljava/lang/String;
    .locals 2

    .line 66
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getTypeSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;

    move-result-object v0

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;

    iget-object v1, v1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v1

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->val$paramListStart:I

    mul-int/lit8 p1, p1, 0x2

    add-int/2addr p1, p0

    invoke-virtual {v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readUshort(I)I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 68
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference$1;->val$parameterCount:I

    return p0
.end method
