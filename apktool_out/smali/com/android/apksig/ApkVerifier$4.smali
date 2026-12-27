.class public final synthetic Lcom/android/apksig/ApkVerifier$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/android/apksig/ApkVerifier$4;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 0

    iget p0, p0, Lcom/android/apksig/ApkVerifier$4;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    check-cast p1, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$Result$SignerInfo$AdditionalAttribute;

    invoke-static {p1}, Lcom/android/apksig/internal/apk/v3/V3SchemeVerifier;->$r8$lambda$M5Opn2xUPOKloZ8KrsKsgJ3qncg(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$Result$SignerInfo$AdditionalAttribute;)I

    move-result p0

    return p0

    :pswitch_0
    check-cast p1, [B

    invoke-static {p1}, Lcom/android/apksig/internal/apk/v3/V3SchemeSigner;->$r8$lambda$VnQM2Vofl8VGRElnbbk6KFAAfl8([B)I

    move-result p0

    return p0

    :pswitch_1
    check-cast p1, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$SignerConfig;

    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine;->$r8$lambda$anhOwO233X8FOK9b0RnB_p30Hnc(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$SignerConfig;)I

    move-result p0

    return p0

    :pswitch_2
    check-cast p1, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$SignerConfig;

    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine;->$r8$lambda$x-6qHzBQJZoEdXUD2BMekgWiXSs(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$SignerConfig;)I

    move-result p0

    return p0

    :pswitch_3
    check-cast p1, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$Result$SignerInfo$AdditionalAttribute;

    invoke-static {p1}, Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;->$r8$lambda$kVx_amkSnG__T92KuPMO5HdDqOI(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$Result$SignerInfo$AdditionalAttribute;)I

    move-result p0

    return p0

    :pswitch_4
    check-cast p1, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$Result$SignerInfo;

    invoke-static {p1}, Lcom/android/apksig/ApkVerifier;->$r8$lambda$E33zbPaqzyCZ3tU8Ajb-RTZrJV0(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$Result$SignerInfo;)I

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
