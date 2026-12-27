.class Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;
.super Ljava/util/AbstractList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->getSymbols()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)V
    .locals 0

    .line 474
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public get(I)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;
    .locals 3

    if-ltz p1, :cond_1

    .line 476
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->access$600(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v0

    if-ge p1, v0, :cond_1

    .line 479
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$300(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Z

    move-result v0

    .line 482
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    if-eqz v0, :cond_0

    .line 480
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol64;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->access$700(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v2

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->access$800(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr p1, v2

    invoke-direct {v0, v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol64;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-object v0

    .line 482
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->access$700(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result v2

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->access$800(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    mul-int/2addr p1, p0

    add-int/2addr p1, v2

    invoke-direct {v0, v1, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol32;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;I)V

    return-object v0

    .line 477
    :cond_1
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0

    .line 474
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->get(I)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$Symbol;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 487
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable$1;->this$1:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;->access$600(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$SymbolTable;)I

    move-result p0

    return p0
.end method
