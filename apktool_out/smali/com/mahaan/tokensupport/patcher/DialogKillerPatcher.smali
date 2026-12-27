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
    .registers 13

    .line 74
    const-string v0, "Landroidx/fragment/app/DialogFragment;"

    const-string v1, "Landroidx/appcompat/app/AppCompatDialog;"

    const-string v2, "Landroid/app/Dialog;"

    const-string v3, "Landroid/app/AlertDialog;"

    if-eqz p0, :cond_134

    if-nez p2, :cond_e

    goto/16 :goto_134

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
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->containsDialogMarker([B)Z

    move-result p1

    if-nez p1, :cond_32

    .line 89
    return-object p2

    .line 91
    :cond_32
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lcom/android/tools/smali/dexlib2/Opcodes;->getDefault()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v6

    invoke-direct {p1, v6, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    .line 92
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 94
    invoke-interface {v6, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    const-string v7, "Landroid/app/ProgressDialog;"

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    const-string v7, "Landroid/app/DatePickerDialog;"

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    const-string v7, "Landroid/app/TimePickerDialog;"

    invoke-interface {v6, v7, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    const-string v3, "Landroidx/appcompat/app/AlertDialog;"

    invoke-interface {v6, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    const-string v3, "Lcom/google/android/material/bottomsheet/BottomSheetDialog;"

    invoke-interface {v6, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    const-string v1, "Landroidx/activity/ComponentDialog;"

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    const-string v1, "Landroidx/appcompat/app/AppCompatDialogFragment;"

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    const-string v1, "Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;"

    invoke-interface {v6, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    const-string v0, "Lcom/google/android/material/dialog/MaterialAlertDialogBuilder;"

    const-string v1, "Landroidx/appcompat/app/AlertDialog$Builder;"

    invoke-interface {v6, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_97

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    .line 106
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getSuperclass()Ljava/lang/String;

    move-result-object v2

    .line 107
    if-eqz v2, :cond_96

    .line 108
    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v6, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    :cond_96
    goto :goto_7d

    .line 111
    :cond_97
    nop

    .line 112
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 113
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;

    .line 114
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getType()Ljava/lang/String;

    move-result-object v3

    .line 115
    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSkipped(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_bf

    .line 116
    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 117
    goto :goto_a5

    .line 119
    :cond_bf
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v3

    invoke-static {v3, v6}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->rewriteGroup(Ljava/lang/Iterable;Ljava/util/Map;)Ljava/util/List;

    move-result-object v3

    .line 120
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v7

    invoke-static {v7, v6}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->rewriteGroup(Ljava/lang/Iterable;Ljava/util/Map;)Ljava/util/List;

    move-result-object v7

    .line 121
    if-nez v3, :cond_d7

    if-nez v7, :cond_d7

    .line 122
    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 123
    goto :goto_a5

    .line 125
    :cond_d7
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v8

    invoke-static {v8, v3}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->countChanged(Ljava/lang/Iterable;Ljava/util/List;)I

    move-result v8

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v9

    invoke-static {v9, v7}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->countChanged(Ljava/lang/Iterable;Ljava/util/List;)I

    move-result v9

    add-int/2addr v8, v9

    add-int/2addr v4, v8

    .line 126
    new-instance v8, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;

    .line 127
    if-eqz v3, :cond_ee

    :goto_ed
    goto :goto_f7

    :cond_ee
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v3

    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    goto :goto_ed

    .line 128
    :goto_f7
    if-eqz v7, :cond_fa

    :goto_f9
    goto :goto_103

    :cond_fa
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v7

    invoke-static {v7}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    goto :goto_f9

    :goto_103
    invoke-direct {v8, v2, v3, v7}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$PatchedClassDef;-><init>(Lcom/android/tools/smali/dexlib2/iface/ClassDef;Ljava/util/List;Ljava/util/List;)V

    .line 126
    invoke-virtual {v0, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 129
    goto :goto_a5

    .line 130
    :cond_10a
    if-gtz v4, :cond_10d

    .line 131
    return-object p2

    .line 133
    :cond_10d
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p1

    .line 134
    nop

    .line 135
    new-instance v1, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;

    array-length p0, p0

    const/high16 v2, 0x20000

    add-int/2addr p0, v2

    invoke-direct {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;-><init>(I)V

    .line 136
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;

    invoke-direct {p0, v0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher$1;-><init>(Ljava/util/Set;Lcom/android/tools/smali/dexlib2/Opcodes;)V

    invoke-static {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/iface/DexFile;)V

    .line 147
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;->getData()[B

    move-result-object p1

    iget v0, p2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->tokenHooks:I

    iget v1, p2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->otherHooks:I

    add-int/2addr v1, v4

    invoke-direct {p0, p1, v5, v0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V
    :try_end_131
    .catchall {:try_start_25 .. :try_end_131} :catchall_132

    return-object p0

    .line 148
    :catchall_132
    move-exception p0

    .line 149
    return-object p2

    .line 75
    :cond_134
    :goto_134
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

    .line 223
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isBuilderShow(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    .line 224
    return v0

    .line 226
    :cond_8
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    .line 227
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

    .line 232
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    .line 233
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v1

    .line 234
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v2

    .line 235
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    .line 236
    const/4 v3, 0x0

    if-eqz v0, :cond_81

    if-nez v1, :cond_17

    goto/16 :goto_81

    .line 239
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

    .line 240
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    const-string v2, "Landroid/app/Dialog;"

    invoke-static {v0, v2, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 241
    return v6

    .line 243
    :cond_38
    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isBuilder(Ljava/lang/String;Ljava/util/Map;)Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 244
    return v7

    .line 247
    :cond_3f
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4d

    const-string v2, "showNow"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5e

    .line 248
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

    .line 251
    :cond_5e
    const-string v2, "showDialog"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_77

    const-string v1, "Landroid/app/Activity;"

    invoke-static {v0, v1, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isSubtype(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_77

    .line 252
    invoke-virtual {v8, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_75

    goto :goto_76

    :cond_75
    move v6, v7

    :goto_76
    return v6

    .line 254
    :cond_77
    return v3

    .line 249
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

    .line 237
    :cond_81
    :goto_81
    return v3
.end method

.method private static containsDialogMarker([B)Z
    .registers 6

    .line 159
    const/4 v0, 0x1

    if-eqz p0, :cond_42

    array-length v1, p0

    const/4 v2, 0x6

    if-ge v1, v2, :cond_8

    goto :goto_42

    .line 162
    :cond_8
    const/4 v1, 0x0

    move v2, v1

    :goto_a
    array-length v3, p0

    add-int/lit8 v3, v3, -0x5

    if-ge v2, v3, :cond_41

    .line 163
    aget-byte v3, p0, v2

    const/16 v4, 0x44

    if-ne v3, v4, :cond_3e

    add-int/lit8 v3, v2, 0x1

    aget-byte v3, p0, v3

    const/16 v4, 0x69

    if-ne v3, v4, :cond_3e

    add-int/lit8 v3, v2, 0x2

    aget-byte v3, p0, v3

    const/16 v4, 0x61

    if-ne v3, v4, :cond_3e

    add-int/lit8 v3, v2, 0x3

    aget-byte v3, p0, v3

    const/16 v4, 0x6c

    if-ne v3, v4, :cond_3e

    add-int/lit8 v3, v2, 0x4

    aget-byte v3, p0, v3

    const/16 v4, 0x6f

    if-ne v3, v4, :cond_3e

    add-int/lit8 v3, v2, 0x5

    aget-byte v3, p0, v3

    const/16 v4, 0x67

    if-ne v3, v4, :cond_3e

    .line 165
    return v0

    .line 162
    :cond_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 168
    :cond_41
    return v1

    .line 160
    :cond_42
    :goto_42
    return v0
.end method

.method private static countChanged(Ljava/lang/Iterable;Ljava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;)I"
        }
    .end annotation

    .line 172
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 173
    return v0

    .line 175
    :cond_4
    nop

    .line 176
    nop

    .line 177
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v0

    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 178
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_25

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, v2, :cond_25

    .line 179
    add-int/lit8 v0, v0, 0x1

    .line 181
    :cond_25
    add-int/lit8 v1, v1, 0x1

    .line 182
    goto :goto_b

    .line 183
    :cond_28
    return v0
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

    .line 265
    nop

    .line 266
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

    .line 267
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v1

    .line 268
    if-nez v1, :cond_19

    .line 269
    goto :goto_6

    .line 271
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

    .line 272
    invoke-static {v2, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I

    move-result v2

    if-eqz v2, :cond_35

    .line 273
    add-int/lit8 v0, v0, 0x1

    .line 275
    :cond_35
    goto :goto_21

    .line 276
    :cond_36
    goto :goto_6

    .line 277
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

    .line 281
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 282
    const/4 v1, 0x0

    if-eqz v0, :cond_25

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->isInvoke(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_25

    .line 285
    :cond_e
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v0, :cond_13

    .line 286
    return v1

    .line 288
    :cond_13
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 289
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_1e

    .line 290
    return v1

    .line 292
    :cond_1e
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->classify(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)I

    move-result p0

    return p0

    .line 283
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

    .line 214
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

    .line 218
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

    .line 219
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

    .line 218
    :goto_2b
    return p0
.end method

.method private static isInvoke(Lcom/android/tools/smali/dexlib2/Opcode;)Z
    .registers 2

    .line 258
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

    .line 187
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 188
    return v0

    .line 190
    :cond_4
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->SKIP_PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_9
    if-ge v4, v2, :cond_17

    aget-object v5, v1, v4

    .line 191
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_14

    .line 192
    return v0

    .line 190
    :cond_14
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 195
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

    .line 199
    const/4 v0, 0x0

    if-eqz p0, :cond_21

    if-nez p1, :cond_6

    goto :goto_21

    .line 202
    :cond_6
    nop

    .line 203
    move v1, v0

    .line 204
    :goto_8
    if-eqz p0, :cond_20

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x40

    if-ge v1, v3, :cond_20

    .line 205
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 206
    const/4 p0, 0x1

    return p0

    .line 208
    :cond_18
    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    move v1, v2

    goto :goto_8

    .line 210
    :cond_20
    return v0

    .line 200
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

    .line 296
    nop

    .line 297
    nop

    .line 298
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

    .line 299
    invoke-static {v4, p1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->rewriteMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Ljava/util/Map;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v5

    .line 300
    if-eqz v5, :cond_3d

    if-nez v1, :cond_3d

    .line 301
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 302
    nop

    .line 303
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

    .line 304
    if-lt v7, v3, :cond_37

    .line 305
    goto :goto_3d

    .line 307
    :cond_37
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    add-int/lit8 v7, v7, 0x1

    .line 309
    goto :goto_28

    .line 311
    :cond_3d
    :goto_3d
    if-eqz v1, :cond_45

    .line 312
    if-eqz v5, :cond_42

    move-object v4, v5

    :cond_42
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    :cond_45
    add-int/lit8 v3, v3, 0x1

    .line 315
    goto :goto_9

    .line 316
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

    .line 320
    move-object/from16 v0, p1

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v1

    .line 321
    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 322
    return-object v2

    .line 324
    :cond_a
    nop

    .line 325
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

    .line 326
    invoke-static {v4, v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I

    move-result v4

    if-eqz v4, :cond_2a

    .line 327
    nop

    .line 328
    move v3, v6

    goto :goto_2c

    .line 330
    :cond_2a
    goto :goto_13

    .line 325
    :cond_2b
    move v3, v5

    .line 331
    :goto_2c
    if-nez v3, :cond_2f

    .line 332
    return-object v2

    .line 335
    :cond_2f
    :try_start_2f
    new-instance v15, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v15, v1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 336
    invoke-virtual {v15}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v1

    .line 337
    nop

    .line 338
    move v3, v5

    move v4, v3

    .line 339
    :goto_3b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v3, v7, :cond_163

    .line 340
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 341
    invoke-static {v7, v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->instructionClass(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/util/Map;)I

    move-result v8

    .line 342
    if-nez v8, :cond_50

    .line 343
    add-int/lit8 v3, v3, 0x1

    .line 344
    goto :goto_3b

    .line 346
    :cond_50
    if-ne v8, v6, :cond_79

    .line 348
    new-instance v4, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v4, v7}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 349
    add-int/lit8 v4, v3, 0x1

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 350
    add-int/lit8 v4, v3, 0x2

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 351
    add-int/lit8 v3, v3, 0x3

    .line 352
    nop

    .line 353
    move v4, v6

    goto :goto_3b

    .line 355
    :cond_79
    move-object v4, v7

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 356
    invoke-static {v4, v0}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->canSwapToCreate(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Ljava/util/Map;)Z

    move-result v8

    if-eqz v8, :cond_f7

    .line 358
    new-instance v8, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 359
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v9

    const-string v10, "create"

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v11

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v9, v10, v11, v4}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 360
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v4

    .line 361
    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v4, v9, :cond_a7

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v4, v9, :cond_f7

    .line 362
    :cond_a7
    instance-of v9, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    if-eqz v9, :cond_d4

    .line 363
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 364
    new-instance v16, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterCount()I

    move-result v18

    .line 365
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

    .line 364
    invoke-virtual {v15, v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    goto :goto_f0

    .line 366
    :cond_d4
    move-object/from16 v25, v8

    move-object v8, v4

    move-object/from16 v4, v25

    instance-of v9, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    if-eqz v9, :cond_f0

    .line 367
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 368
    new-instance v9, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v10

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getRegisterCount()I

    move-result v7

    invoke-direct {v9, v8, v10, v7, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v15, v3, v9}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    goto :goto_f1

    .line 366
    :cond_f0
    :goto_f0
    nop

    .line 370
    :goto_f1
    add-int/lit8 v3, v3, 0x1

    .line 371
    nop

    .line 372
    move v4, v6

    goto/16 :goto_3b

    .line 376
    :cond_f7
    add-int/lit8 v4, v3, 0x1

    .line 377
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_13d

    .line 378
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    invoke-virtual {v7}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v7

    .line 379
    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v8, :cond_115

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v8, :cond_115

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v7, v8, :cond_13d

    .line 380
    :cond_115
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v8

    .line 381
    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v7, v9, :cond_13d

    .line 382
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->CONST:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v9, v8, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31i;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;II)V

    invoke-virtual {v15, v3, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 383
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v7}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 384
    add-int/lit8 v3, v4, 0x1

    .line 385
    nop

    .line 386
    move v4, v6

    goto/16 :goto_3b

    .line 390
    :cond_13d
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v3, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 391
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 392
    add-int/lit8 v4, v3, 0x2

    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->NOP:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v7, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v15, v4, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 393
    add-int/lit8 v3, v3, 0x3

    .line 394
    nop

    .line 395
    move v4, v6

    goto/16 :goto_3b

    .line 396
    :cond_163
    if-nez v4, :cond_166

    .line 397
    return-object v2

    .line 399
    :cond_166
    new-instance v7, Lcom/android/tools/smali/dexlib2/immutable/ImmutableMethod;

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v8

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v10

    .line 400
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v11

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v12

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v13

    .line 401
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v14

    invoke-direct/range {v7 .. v15}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V
    :try_end_187
    .catchall {:try_start_2f .. :try_end_187} :catchall_188

    .line 399
    return-object v7

    .line 402
    :catchall_188
    move-exception v0

    .line 403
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

    .line 408
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 409
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 410
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 411
    goto :goto_9

    .line 412
    :cond_19
    return-object v0
.end method
