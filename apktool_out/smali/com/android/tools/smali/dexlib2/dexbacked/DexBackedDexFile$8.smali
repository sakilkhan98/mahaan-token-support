.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;
.super Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;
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
        "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 483
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;
    .locals 1

    .line 486
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {v0, p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object v0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 483
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->get(I)Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;

    move-result-object p0

    return-object p0
.end method

.method public getOffset(I)I
    .locals 1

    if-ltz p1, :cond_0

    .line 496
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 501
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$1100(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    mul-int/lit8 p1, p1, 0x8

    add-int/2addr p1, p0

    return p1

    .line 498
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "Invalid method index %d, not in [0, %d)"

    invoke-static {p1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public size()I
    .locals 0

    .line 491
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$8;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$1000(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    return p0
.end method
