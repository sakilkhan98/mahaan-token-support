.class public final synthetic Lcom/android/apksig/internal/apk/v3/V3SchemeVerifier$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/IntPredicate;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/android/apksig/internal/apk/v3/V3SchemeVerifier$2;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(I)Z
    .locals 0

    iget p0, p0, Lcom/android/apksig/internal/apk/v3/V3SchemeVerifier$2;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    invoke-static {p1}, Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;->$r8$lambda$tq3RE176Siooiw-PhyN-Jv9SA5Y(I)Z

    move-result p0

    return p0

    :pswitch_0
    invoke-static {p1}, Lcom/android/apksig/internal/apk/v3/V3SchemeVerifier;->$r8$lambda$e_YriQQERan0VYrR7L0_2z5dWJg(I)Z

    move-result p0

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
