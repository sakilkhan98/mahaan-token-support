.class public final synthetic Lcom/android/apksig/SignerEngineFactory$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/security/spec/AlgorithmParameterSpec;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;I)V
    .locals 0

    iput p3, p0, Lcom/android/apksig/SignerEngineFactory$0;->$r8$classId:I

    iput-object p1, p0, Lcom/android/apksig/SignerEngineFactory$0;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/apksig/SignerEngineFactory$0;->f$1:Ljava/security/spec/AlgorithmParameterSpec;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/android/apksig/SignerEngineFactory$0;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lcom/android/apksig/SignerEngineFactory$0;->f$1:Ljava/security/spec/AlgorithmParameterSpec;

    check-cast p1, Lcom/android/apksig/KeyConfig$Kms;

    iget-object p0, p0, Lcom/android/apksig/SignerEngineFactory$0;->f$0:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/android/apksig/SignerEngineFactory;->$r8$lambda$IL6GmFfOMtmzmr0cOMvpn7TAYls(Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Lcom/android/apksig/KeyConfig$Kms;)Lcom/android/apksig/SignerEngine;

    move-result-object p0

    return-object p0

    :pswitch_0
    iget-object v0, p0, Lcom/android/apksig/SignerEngineFactory$0;->f$1:Ljava/security/spec/AlgorithmParameterSpec;

    check-cast p1, Lcom/android/apksig/KeyConfig$Jca;

    iget-object p0, p0, Lcom/android/apksig/SignerEngineFactory$0;->f$0:Ljava/lang/String;

    invoke-static {p0, v0, p1}, Lcom/android/apksig/SignerEngineFactory;->$r8$lambda$hBUYKZez33yF7Vrg1lh5Sb14V1E(Ljava/lang/String;Ljava/security/spec/AlgorithmParameterSpec;Lcom/android/apksig/KeyConfig$Jca;)Lcom/android/apksig/SignerEngine;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
