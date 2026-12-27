.class Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$ZipDexEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->loadDexFilesFromZipEntry(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;

.field final synthetic val$buf:[B

.field final synthetic val$entryCrc:J

.field final synthetic val$entryName:Ljava/lang/String;

.field final synthetic val$headerOffset:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;Ljava/lang/String;[BIJ)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$entryName:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$buf:[B

    iput p4, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$headerOffset:I

    iput-wide p5, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$entryCrc:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContainer()Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer<",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
            ">;"
        }
    .end annotation

    .line 194
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;

    return-object p0
.end method

.method public getCrc()J
    .locals 2

    .line 199
    iget-wide v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$entryCrc:J

    return-wide v0
.end method

.method public getDexFile()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
    .locals 6

    .line 188
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;->access$000(Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer;)Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v1

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$buf:[B

    const/4 v4, 0x1

    iget v5, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$headerOffset:I

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[BIZI)V

    return-object v0
.end method

.method public bridge synthetic getDexFile()Lcom/android/tools/smali/dexlib2/iface/DexFile;
    .locals 0

    .line 176
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->getDexFile()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object p0

    return-object p0
.end method

.method public getEntryName()Ljava/lang/String;
    .locals 0

    .line 180
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/ZipDexContainer$1;->val$entryName:Ljava/lang/String;

    return-object p0
.end method
