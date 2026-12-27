.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeList;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;->getDependencies()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;

.field final synthetic val$fromStartBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;IILcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile;

    iput-object p5, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;->val$fromStartBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    invoke-direct {p0, p2, p3, p4}, Lcom/android/tools/smali/dexlib2/dexbacked/util/VariableSizeList;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;II)V

    return-void
.end method


# virtual methods
.method public bridge synthetic readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/Object;
    .locals 0

    .line 69
    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;->readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readNextItem(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 71
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readInt()I

    move-result p2

    .line 72
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->getOffset()I

    move-result v0

    add-int/lit8 v1, p2, 0x14

    .line 73
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->moveRelative(I)V

    .line 75
    :try_start_0
    new-instance p1, Ljava/lang/String;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedOdexFile$1;->val$fromStartBuffer:Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    add-int/lit8 p2, p2, -0x1

    const-string v1, "US-ASCII"

    invoke-direct {p1, p0, v0, p2, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p0

    .line 77
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
