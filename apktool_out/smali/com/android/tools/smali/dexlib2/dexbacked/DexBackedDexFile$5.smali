.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;
.super Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 383
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$OptionalIndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 383
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public get(I)Ljava/lang/String;
    .locals 1

    .line 386
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->getOffset(I)I

    move-result p1

    .line 387
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$200(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result p1

    .line 388
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$300(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readerAt(I)Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;

    move-result-object p0

    .line 389
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    .line 390
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOffset(I)I
    .locals 1

    if-ltz p1, :cond_0

    .line 409
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 413
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$500(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    mul-int/lit8 p1, p1, 0x4

    add-int/2addr p1, p0

    return p1

    .line 411
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid string index %d, not in [0, %d)"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public bridge synthetic getOptional(I)Ljava/lang/Object;
    .locals 0

    .line 383
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->getOptional(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getOptional(I)Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 404
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->get(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 395
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$5;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$400(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    return p0
.end method
