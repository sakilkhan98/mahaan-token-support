.class final Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/DexFile;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PatchedDexFile"
.end annotation


# instance fields
.field private final classes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation
.end field

.field private final opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/Opcodes;",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;)V"
        }
    .end annotation

    .line 616
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 617
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    .line 618
    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;->classes:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public getClasses()Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;"
        }
    .end annotation

    .line 623
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;->classes:Ljava/util/Set;

    return-object p0
.end method

.method public getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 0

    .line 628
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    return-object p0
.end method
