.class public final synthetic Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    iget p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    check-cast p1, Ljava/util/Map$Entry;

    check-cast p2, Ljava/util/Map$Entry;

    .line 99
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/util/Range;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/smali/util/Range;

    sget-object p2, Lcom/android/tools/smali/util/Range;->RANGE_LEX_COMPARATOR:Lcom/android/tools/smali/util/Range$1;

    invoke-virtual {p2, p0, p1}, Lcom/android/tools/smali/util/Range$1;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 0
    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result p0

    return p0

    :pswitch_1
    check-cast p1, Lcom/android/apksig/internal/apk/ApkSupportedSignature;

    check-cast p2, Lcom/android/apksig/internal/apk/ApkSupportedSignature;

    invoke-static {p1, p2}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtilsLite;->$r8$lambda$uVTR4DGg5-d7yH_6NEepX6PCxw0(Lcom/android/apksig/internal/apk/ApkSupportedSignature;Lcom/android/apksig/internal/apk/ApkSupportedSignature;)I

    move-result p0

    return p0

    :pswitch_2
    check-cast p1, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    check-cast p2, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    invoke-static {p1, p2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->$r8$lambda$uPGsas6HMl3Qhby0XOFQ7AH2DYw(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I

    move-result p0

    return p0

    :pswitch_3
    check-cast p1, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    check-cast p2, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    invoke-static {p1, p2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->$r8$lambda$m5lLAd34fdGc8S9BVft_n27hAEA(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
