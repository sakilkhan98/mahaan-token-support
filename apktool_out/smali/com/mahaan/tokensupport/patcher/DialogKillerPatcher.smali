.class public final Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;
.super Ljava/lang/Object;
.source "DialogKillerPatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;
    }
.end annotation


# static fields
.field private static final ACTIVITY:Ljava/lang/String; = "Landroid/app/Activity;"

.field private static final ALERT_BUILDER:Ljava/lang/String; = "Landroid/app/AlertDialog$Builder;"

.field private static final ALERT_DIALOG:Ljava/lang/String; = "Landroid/app/AlertDialog;"

.field private static final APPCOMPAT_BUILDER:Ljava/lang/String; = "Landroidx/appcompat/app/AlertDialog$Builder;"

.field private static final APPCOMPAT_DIALOG:Ljava/lang/String; = "Landroidx/appcompat/app/AlertDialog;"

.field private static final DIALOG:Ljava/lang/String; = "Landroid/app/Dialog;"

.field private static final DIALOG_FRAGMENT:Ljava/lang/String; = "Landroid/app/DialogFragment;"

.field private static final MATERIAL_BUILDER:Ljava/lang/String; = "Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;"

.field private static final PROGRESS_DIALOG:Ljava/lang/String; = "Landroid/app/ProgressDialog;"

.field private static final SKIP_PREFIXES:[Ljava/lang/String;

.field private static final X_DIALOG_FRAGMENT:Ljava/lang/String; = "Landroidx/fragment/app/DialogFragment;"


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 64
    const-string v11, "Lcom/msmods/hook/"

    const-string v12, "Lcom/mahaan/tokensupport/"

    const-string v0, "Landroid/"

    const-string v1, "Landroidx/"

    const-string v2, "Lcom/google/"

    const-string v3, "Lkotlin/"

    const-string v4, "Lkotlinx/"

    const-string v5, "Ljava/"

    const-string v6, "Ljavax/"

    const-string v7, "Lorg/"

    const-string v8, "Ldalvik/"

    const-string v9, "Lcom/android/"

    const-string v10, "Lcom/mahaan/hook/"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->SKIP_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    return-void
.end method

.method public static apply([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;
    .registers 12

    .line 74
    const-string v0, "Landroidx/fragment/app/DialogFragment;"

    const-string v1, "Landroidx/appcompat/app/AppCompatDialog;"

    const-string v2, "Landroid/app/Dialog;"

    const-string v3, "Landroid/app/AlertDialog;"

    if-eqz p0, :cond_12b

    if-nez p2, :cond_e

    goto/16 :goto_12b

    .line 79
    :cond_e
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz p1, :cond_20

    :try_start_12
    iget-boolean v6, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->dialogKiller:Z

    if-nez v6, :cond_20

    iget-boolean p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->protectionBypass:Z
    :try_end_18
    .catchall {:try_start_12 .. :try_end_18} :catchall_1d

    if-eqz p1, :cond_1b

    goto :goto_20

    :cond_1b
    move p1, v4

    goto :goto_21

    .line 80
    :catchall_1d
    move-exception p1

    .line 81
    move p1, v5

    goto :goto_22

    .line 79
    :cond_20
    :goto_20
    move p1, v5

    .line 82
    :goto_21
    nop

    .line 83
    :goto_22
    if-nez p1, :cond_25

    .line 84
    return-object p2

    .line 87
    :cond_25
    :try_start_25
    iget-object p1, p2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->dexBytes:[B

    if-eqz p1, :cond_2b

    iget-object p0, p2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->dexBytes:[B

    .line 88
    :cond_2b
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lcom/android/tools/smali/dexlib2/Opcodes;->getDefault()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v6

    invoke-direct {p1, v6, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    .line 89
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 91
    invoke-interface {v6, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    const-string v7, "Landroid/app/ProgressDialog;"

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    const-string v7, "Landroid/app/DatePickerDialog;"

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    const-string v7, "Landroid/app/TimePickerDialog;"

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    const-string v3, "Landroidx/appcompat/app/AlertDialog;"

    invoke-interface {v6, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    const-string v3, "Lcom/google/android/material/bottomsheet/BottomSheetDialog;"

    invoke-interface {v6, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    const-string v1, "Landroidx/activity/ComponentDialog;"

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    const-string v1, "Landroidx/appcompat/app/AppCompatDialogFragment;"

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    const-string v1, "Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;"

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    const-string v0, "Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;"

    const-string v1, "Landroidx/appcompat/app/AlertDialog$Builder;"

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_76
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_90

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    .line 103
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v2

    .line 104
    if-eqz v2, :cond_8f

    .line 105
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    :cond_8f
    goto :goto_76

    .line 108
    :cond_90
    nop

    .line 109
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 110
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_101

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    .line 111
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    .line 112
    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSkipped(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b8

    .line 113
    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 114
    goto :goto_9e

    .line 116
    :cond_b8
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v3

    invoke-static {v3, v6}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->countKills(Ljava/lang/Iterable;Ljava/util/Map;)I

    move-result v3

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v7

    invoke-static {v7, v6}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->countKills(Ljava/lang/Iterable;Ljava/util/Map;)I

    move-result v7

    add-int/2addr v3, v7

    .line 117
    if-gtz v3, :cond_cf

    .line 118
    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 119
    goto :goto_9e

    .line 121
    :cond_cf
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v7

    invoke-static {v7, v6}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->rewriteGroup(Ljava/lang/Iterable;Ljava/util/Map;)Ljava/util/List;

    move-result-object v7

    .line 122
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v8

    invoke-static {v8, v6}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->rewriteGroup(Ljava/lang/Iterable;Ljava/util/Map;)Ljava/util/List;

    move-result-object v8

    .line 123
    add-int/2addr v4, v3

    .line 124
    new-instance v3, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;

    .line 125
    if-eqz v7, :cond_e5

    :goto_e4
    goto :goto_ee

    :cond_e5
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v7

    invoke-static {v7}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    goto :goto_e4

    .line 126
    :goto_ee
    if-eqz v8, :cond_f1

    :goto_f0
    goto :goto_fa

    :cond_f1
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v8

    invoke-static {v8}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v8

    goto :goto_f0

    :goto_fa
    invoke-direct {v3, v2, v7, v8}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;-><init>(Lcom/android/tools/smali/dexlib2/iface/ClassDef;Ljava/util/List;Ljava/util/List;)V

    .line 124
    invoke-virtual {v0, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 127
    goto :goto_9e

    .line 128
    :cond_101
    if-gtz v4, :cond_104

    .line 129
    return-object p2

    .line 131
    :cond_104
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p1

    .line 132
    nop

    .line 133
    new-instance v1, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;

    array-length p0, p0

    const/high16 v2, 0x20000

    add-int/2addr p0, v2

    invoke-direct {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;-><init>(I)V

    .line 134
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;

    invoke-direct {p0, v0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;-><init>(Ljava/util/Set;Lcom/android/tools/smali/dexlib2/Opcodes;)V

    invoke-static {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/iface/DexFile;)V

    .line 145
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;->getData()[B

    move-result-object p1

    iget v0, p2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->tokenHooks:I

    iget v1, p2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->otherHooks:I

    add-int/2addr v1, v4

    invoke-direct {p0, p1, v5, v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V
    :try_end_128
    .catchall {:try_start_25 .. :try_end_128} :catchall_129

    return-object p0

    .line 146
    :catchall_129
    move-exception p0

    .line 147
    return-object p2

    .line 75
    :cond_12b
    :goto_12b
    return-object p2
.end method

.method private static canSwapToCreate(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 188
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isBuilderShow(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    .line 189
    return v0

    .line 191
    :cond_8
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    .line 192
    const-string p1, "Landroid/app/AlertDialog;"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "Landroidx/appcompat/app/AlertDialog;"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    :cond_1c
    const/4 v0, 0x1

    :cond_1d
    return v0
.end method

.method private static classify(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)I
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 197
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    .line 198
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v1

    .line 199
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v2

    .line 200
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    .line 201
    const/4 v3, 0x0

    if-eqz v0, :cond_81

    if-nez v1, :cond_17

    goto/16 :goto_81

    .line 204
    :cond_17
    const-string v4, "show"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x2

    const-string v8, "V"

    if-eqz v5, :cond_3f

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 205
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    const-string v2, "Landroid/app/Dialog;"

    invoke-static {v0, v2, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 206
    return v6

    .line 208
    :cond_38
    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isBuilder(Ljava/lang/String;Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 209
    return v7

    .line 212
    :cond_3f
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4d

    const-string v2, "showNow"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 213
    :cond_4d
    const-string v2, "Landroid/app/DialogFragment;"

    invoke-static {v0, v2, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v2

    if-nez v2, :cond_78

    const-string v2, "Landroidx/fragment/app/DialogFragment;"

    invoke-static {v0, v2, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_5e

    goto :goto_78

    .line 216
    :cond_5e
    const-string v2, "showDialog"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_77

    const-string v1, "Landroid/app/Activity;"

    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_77

    .line 217
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_75

    goto :goto_76

    :cond_75
    move v6, v7

    :goto_76
    return v6

    .line 219
    :cond_77
    return v3

    .line 214
    :cond_78
    :goto_78
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7f

    goto :goto_80

    :cond_7f
    move v6, v7

    :goto_80
    return v6

    .line 202
    :cond_81
    :goto_81
    return v3
.end method

.method private static countKills(Ljava/lang/Iterable;Ljava/util/Map;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 230
    nop

    .line 231
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 232
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v1

    .line 233
    if-nez v1, :cond_19

    .line 234
    goto :goto_6

    .line 236
    :cond_19
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_21
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 237
    invoke-static {v2, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I

    move-result v2

    if-eqz v2, :cond_35

    .line 238
    add-int/lit8 v0, v0, 0x1

    .line 240
    :cond_35
    goto :goto_21

    .line 241
    :cond_36
    goto :goto_6

    .line 242
    :cond_37
    return v0
.end method

.method private static instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    .line 246
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 247
    const/4 v1, 0x0

    if-eqz v0, :cond_25

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isInvoke(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_25

    .line 250
    :cond_e
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v0, :cond_13

    .line 251
    return v1

    .line 253
    :cond_13
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 254
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_1e

    .line 255
    return v1

    .line 257
    :cond_1e
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->classify(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)I

    move-result p0

    return p0

    .line 248
    :cond_25
    :goto_25
    return v1
.end method

.method private static isBuilder(Ljava/lang/String;Ljava/util/Map;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 179
    const-string v0, "Landroid/app/AlertDialog$Builder;"

    invoke-static {p0, v0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "Landroidx/appcompat/app/AlertDialog$Builder;"

    invoke-static {p0, v0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 p0, 0x1

    :goto_14
    return p0
.end method

.method private static isBuilderShow(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 183
    if-eqz p0, :cond_2a

    const-string v0, "show"

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 184
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isBuilder(Ljava/lang/String;Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_2a

    const/4 p0, 0x1

    goto :goto_2b

    :cond_2a
    const/4 p0, 0x0

    .line 183
    :goto_2b
    return p0
.end method

.method private static isInvoke(Lcom/android/tools/smali/dexlib2/Opcode;)Z
    .registers 2

    .line 223
    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_SUPER:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_SUPER_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_DIRECT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_DIRECT_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq p0, v0, :cond_23

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne p0, v0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p0, 0x1

    :goto_24
    return p0
.end method

.method private static isSkipped(Ljava/lang/String;)Z
    .registers 7

    .line 152
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 153
    return v0

    .line 155
    :cond_4
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->SKIP_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v4, v2, :cond_17

    aget-object v5, v1, v4

    .line 156
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 157
    return v0

    .line 155
    :cond_14
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 160
    :cond_17
    return v3
.end method

.method private static isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 164
    const/4 v0, 0x0

    if-eqz p0, :cond_21

    if-nez p1, :cond_6

    goto :goto_21

    .line 167
    :cond_6
    nop

    .line 168
    move v1, v0

    .line 169
    :goto_8
    if-eqz p0, :cond_20

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x40

    if-ge v1, v3, :cond_20

    .line 170
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 171
    const/4 p0, 0x1

    return p0

    .line 173
    :cond_18
    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    move v1, v2

    goto :goto_8

    .line 175
    :cond_20
    return v0

    .line 165
    :cond_21
    :goto_21
    return v0
.end method

.method private static rewriteGroup(Ljava/lang/Iterable;Ljava/util/Map;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 261
    nop

    .line 262
    nop

    .line 263
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 264
    invoke-static {v4, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->rewriteMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Ljava/util/Map;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v5

    .line 265
    if-eqz v5, :cond_3d

    if-nez v1, :cond_3d

    .line 266
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 267
    nop

    .line 268
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v7, v2

    :goto_28
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 269
    if-lt v7, v3, :cond_37

    .line 270
    goto :goto_3d

    .line 272
    :cond_37
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    add-int/lit8 v7, v7, 0x1

    .line 274
    goto :goto_28

    .line 276
    :cond_3d
    :goto_3d
    if-eqz v1, :cond_45

    .line 277
    if-eqz v5, :cond_42

    move-object v4, v5

    :cond_42
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 279
    :cond_45
    add-int/lit8 v3, v3, 0x1

    .line 280
    goto :goto_9

    .line 281
    :cond_48
    return-object v1
.end method

.method private static rewriteMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Ljava/util/Map;)Lcom/android/tools/smali/dexlib2/iface/Method;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/iface/Method;"
        }
    .end annotation

    .line 285
    move-object/from16 v0, p1

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v1

    .line 286
    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 287
    return-object v2

    .line 289
    :cond_a
    nop

    .line 290
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_13
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_2b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 291
    invoke-static {v4, v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I

    move-result v4

    if-eqz v4, :cond_2a

    .line 292
    nop

    .line 293
    move v3, v6

    goto :goto_2c

    .line 295
    :cond_2a
    goto :goto_13

    .line 290
    :cond_2b
    move v3, v5

    .line 296
    :goto_2c
    if-nez v3, :cond_2f

    .line 297
    return-object v2

    .line 300
    :cond_2f
    :try_start_2f
    new-instance v15, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v15, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 301
    invoke-virtual {v15}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v1

    .line 302
    nop

    .line 303
    move v3, v5

    move v4, v3

    .line 304
    :goto_3b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v3, v7, :cond_163

    .line 305
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 306
    invoke-static {v7, v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I

    move-result v8

    .line 307
    if-nez v8, :cond_50

    .line 308
    add-int/lit8 v3, v3, 0x1

    .line 309
    goto :goto_3b

    .line 311
    :cond_50
    if-ne v8, v6, :cond_79

    .line 313
    new-instance v4, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v4, v7}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 314
    add-int/lit8 v4, v3, 0x1

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 315
    add-int/lit8 v4, v3, 0x2

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 316
    add-int/lit8 v3, v3, 0x3

    .line 317
    nop

    .line 318
    move v4, v6

    goto :goto_3b

    .line 320
    :cond_79
    move-object v4, v7

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 321
    invoke-static {v4, v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->canSwapToCreate(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)Z

    move-result v8

    if-eqz v8, :cond_f7

    .line 323
    new-instance v8, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 324
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v9

    const-string v10, "create"

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v11

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v9, v10, v11, v4}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 325
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v4

    .line 326
    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v4, v9, :cond_a7

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v4, v9, :cond_f7

    .line 327
    :cond_a7
    instance-of v9, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    if-eqz v9, :cond_d4

    .line 328
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 329
    new-instance v16, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v18

    .line 330
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v19

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v20

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v21

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v22

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v23

    move-object/from16 v17, v4

    move-object/from16 v24, v8

    invoke-direct/range {v16 .. v24}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    move-object/from16 v4, v16

    .line 329
    invoke-virtual {v15, v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    goto :goto_f0

    .line 331
    :cond_d4
    move-object/from16 v25, v8

    move-object v8, v4

    move-object/from16 v4, v25

    instance-of v9, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    if-eqz v9, :cond_f0

    .line 332
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 333
    new-instance v9, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v10

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result v7

    invoke-direct {v9, v8, v10, v7, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v15, v3, v9}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    goto :goto_f1

    .line 331
    :cond_f0
    :goto_f0
    nop

    .line 335
    :goto_f1
    add-int/lit8 v3, v3, 0x1

    .line 336
    nop

    .line 337
    move v4, v6

    goto/16 :goto_3b

    .line 341
    :cond_f7
    add-int/lit8 v4, v3, 0x1

    .line 342
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_13d

    .line 343
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    invoke-virtual {v7}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v7

    .line 344
    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v8, :cond_115

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v8, :cond_115

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v7, v8, :cond_13d

    .line 345
    :cond_115
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v8

    .line 346
    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v9, :cond_13d

    .line 347
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->CONST:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v9, v8, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    invoke-virtual {v15, v3, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 348
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v7}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 349
    add-int/lit8 v3, v4, 0x1

    .line 350
    nop

    .line 351
    move v4, v6

    goto/16 :goto_3b

    .line 355
    :cond_13d
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v3, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 356
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 357
    add-int/lit8 v4, v3, 0x2

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 358
    add-int/lit8 v3, v3, 0x3

    .line 359
    nop

    .line 360
    move v4, v6

    goto/16 :goto_3b

    .line 361
    :cond_163
    if-nez v4, :cond_166

    .line 362
    return-object v2

    .line 364
    :cond_166
    new-instance v7, Lcom/android/tools/smali/dexlib2/immutable/ImmutableMethod;

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v8

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v10

    .line 365
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v11

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v12

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v13

    .line 366
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v14

    invoke-direct/range {v7 .. v15}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V
    :try_end_187
    .catchall {:try_start_2f .. :try_end_187} :catchall_188

    .line 364
    return-object v7

    .line 367
    :catchall_188
    move-exception v0

    .line 368
    return-object v2
.end method

.method private static toList(Ljava/lang/Iterable;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 373
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 374
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 375
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    goto :goto_9

    .line 377
    :cond_19
    return-object v0
.end method
