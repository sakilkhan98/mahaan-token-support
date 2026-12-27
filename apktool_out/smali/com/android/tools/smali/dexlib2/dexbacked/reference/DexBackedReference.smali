.class public abstract Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedReference;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static makeReference(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;II)Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 58
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string p2, "Invalid reference type: %d"

    invoke-static {p1, p2, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    .line 54
    :pswitch_0
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodHandleReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    .line 56
    :pswitch_1
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    .line 52
    :pswitch_2
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodProtoReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    .line 48
    :pswitch_3
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedMethodReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    .line 50
    :pswitch_4
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedFieldReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    .line 46
    :pswitch_5
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedTypeReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedTypeReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    .line 44
    :pswitch_6
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedStringReference;

    invoke-direct {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedStringReference;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
