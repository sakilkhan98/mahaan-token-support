.class public Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkSigner$HybridSignerConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

.field private mMinSdkVersion:I

.field private mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1294
    iput v0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mMinSdkVersion:I

    return-void
.end method

.method public static synthetic access$700(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)Lcom/android/apksig/ApkSigner$SignerConfig;
    .locals 0

    .line 1291
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    return-object p0
.end method

.method public static synthetic access$800(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)Lcom/android/apksig/ApkSigner$SignerConfig;
    .locals 0

    .line 1291
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    return-object p0
.end method

.method public static synthetic access$900(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)I
    .locals 0

    .line 1291
    iget p0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mMinSdkVersion:I

    return p0
.end method


# virtual methods
.method public build()Lcom/android/apksig/ApkSigner$HybridSignerConfig;
    .locals 2

    .line 1342
    iget-object v0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    if-eqz v0, :cond_1

    .line 1347
    iget-object v0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    if-eqz v0, :cond_0

    .line 1351
    new-instance v0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/apksig/ApkSigner$HybridSignerConfig;-><init>(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;Lcom/android/apksig/ApkSigner$1;)V

    return-object v0

    .line 1348
    :cond_0
    const-string p0, "A PQC signer config must be provided to build a HybridSignerConfig"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return-object p0

    .line 1343
    :cond_1
    const-string p0, "A classical signer config must be provided to build a HybridSignerConfig"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setClassicalSignerConfig(Lcom/android/apksig/ApkSigner$SignerConfig;)Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;
    .locals 1

    .line 1298
    invoke-virtual {p1}, Lcom/android/apksig/ApkSigner$SignerConfig;->getCertificates()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils;->isPqcSigner(Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1302
    iput-object p1, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    return-object p0

    .line 1299
    :cond_0
    const-string p0, "The provided SignerConfig is not a classical signer"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setMinSdkVersion(I)Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;
    .locals 1

    const/16 v0, 0x25

    if-lt p1, v0, :cond_0

    .line 1331
    iput p1, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mMinSdkVersion:I

    return-object p0

    .line 1325
    :cond_0
    const-string p0, "The provided minSdkVersion, "

    const-string v0, ", is less than the first SDK version with v3.2 support, 37"

    .line 0
    invoke-static {p0, p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 1325
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public setPqcSignerConfig(Lcom/android/apksig/ApkSigner$SignerConfig;)Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;
    .locals 1

    .line 1308
    invoke-virtual {p1}, Lcom/android/apksig/ApkSigner$SignerConfig;->getCertificates()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils;->isPqcSigner(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1312
    iput-object p1, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    return-object p0

    .line 1309
    :cond_0
    const-string p0, "The provided SignerConfig is not a PQC signer"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
