.class Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1ReturnedList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload;->getArrayElements()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload;

.field final synthetic val$elementsStart:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload;I)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload;

    iput p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1;->val$elementsStart:I

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1ReturnedList;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload;)V

    return-void
.end method


# virtual methods
.method public readItem(I)Ljava/lang/Number;
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedInstruction;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getDataBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1;->val$elementsStart:I

    add-int/2addr p0, p1

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readByte(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic readItem(I)Ljava/lang/Object;
    .locals 0

    .line 89
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/instruction/DexBackedArrayPayload$1;->readItem(I)Ljava/lang/Number;

    move-result-object p0

    return-object p0
.end method
