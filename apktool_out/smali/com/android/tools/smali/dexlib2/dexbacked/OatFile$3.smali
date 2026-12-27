.class Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;
.super Ljava/util/AbstractList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getSections()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

.field final synthetic val$entryCount:I

.field final synthetic val$entrySize:I

.field final synthetic val$offset:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;III)V
    .locals 0

    .line 378
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    iput p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entryCount:I

    iput p3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$offset:I

    iput p4, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entrySize:I

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;
    .locals 3

    if-ltz p1, :cond_1

    .line 380
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entryCount:I

    if-ge p1, v0, :cond_1

    .line 383
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$300(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Z

    move-result v0

    .line 386
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    if-eqz v0, :cond_0

    .line 384
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader64Bit;

    iget v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$offset:I

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entrySize:I

    mul-int/2addr p1, p0

    add-int/2addr p1, v2

    invoke-direct {v0, v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader64Bit;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;I)V

    return-object v0

    .line 386
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader32Bit;

    iget v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$offset:I

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entrySize:I

    mul-int/2addr p1, p0

    add-int/2addr p1, v2

    invoke-direct {v0, v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader32Bit;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;I)V

    return-object v0

    .line 381
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 378
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->get(I)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SectionHeader;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 391
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$3;->val$entryCount:I

    return p0
.end method
