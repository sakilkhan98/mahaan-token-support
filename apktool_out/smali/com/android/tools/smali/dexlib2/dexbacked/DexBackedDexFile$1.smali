.class Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/util/FixedSizeSet;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/dexbacked/util/FixedSizeSet<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/FixedSizeSet;-><init>()V

    return-void
.end method


# virtual methods
.method public readItem(I)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;
    .locals 0

    .line 279
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClassSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    return-object p0
.end method

.method public bridge synthetic readItem(I)Ljava/lang/Object;
    .locals 0

    .line 275
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;->readItem(I)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .locals 0

    .line 284
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->access$000(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;)I

    move-result p0

    return p0
.end method
