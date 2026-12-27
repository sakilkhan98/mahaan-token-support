.class Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;
.super Ljava/lang/Object;
.source "DialogKillerPatcher.java"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->apply([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$finalClasses:Ljava/util/Set;

.field final synthetic val$opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;


# direct methods
.method constructor <init>(Ljava/util/Set;Lcom/android/tools/smali/dexlib2/Opcodes;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;->val$finalClasses:Ljava/util/Set;

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;->val$opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getClasses()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;->val$finalClasses:Ljava/util/Set;

    return-object v0
.end method

.method public getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;
    .registers 2

    .line 144
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;->val$opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    return-object v0
.end method
