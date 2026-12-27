.class Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;->getEntry(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/android/tools/smali/dexlib2/iface/MultiDexContainer$DexEntry<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;

.field final synthetic val$entryName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;Ljava/lang/String;)V
    .locals 0

    .line 469
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;->this$0:Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;

    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;->val$entryName:Ljava/lang/String;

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
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;",
            ">;"
        }
    .end annotation

    .line 485
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;->this$0:Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;

    return-object p0
.end method

.method public getDexFile()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;
    .locals 0

    .line 479
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;->this$0:Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;->access$200(Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic getDexFile()Lcom/android/tools/smali/dexlib2/iface/DexFile;
    .locals 0

    .line 469
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;->getDexFile()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    move-result-object p0

    return-object p0
.end method

.method public getEntryName()Ljava/lang/String;
    .locals 0

    .line 473
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/DexFileFactory$SingletonMultiDexContainer$1;->val$entryName:Ljava/lang/String;

    return-object p0
.end method
