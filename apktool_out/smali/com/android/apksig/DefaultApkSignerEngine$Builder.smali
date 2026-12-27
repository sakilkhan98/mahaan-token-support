.class public Lcom/android/apksig/DefaultApkSignerEngine$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/DefaultApkSignerEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mCreatedBy:Ljava/lang/String;

.field private mDebuggableApkPermitted:Z

.field private mHybridSignerConfig:Lcom/android/apksig/ApkSigner$HybridSignerConfig;

.field private final mMinSdkVersion:I

.field private mOtherSignersSignaturesPreserved:Z

.field private mRotationMinSdkVersion:I

.field private mRotationTargetsDevRelease:Z

.field private mSignerConfigs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;",
            ">;"
        }
    .end annotation
.end field

.field private mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

.field private mSourceStampSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

.field private mSourceStampTimestampEnabled:Z

.field private mStampSignerConfig:Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

.field private mTargetedSignerConfigs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;",
            ">;"
        }
    .end annotation
.end field

.field private mV1SigningEnabled:Z

.field private mV2SigningEnabled:Z

.field private mV3SigningEnabled:Z

.field private mV3SigningExplicitlyDisabled:Z

.field private mV3SigningExplicitlyEnabled:Z

.field private mVerityEnabled:Z


# direct methods
.method public static synthetic $r8$lambda$m5lLAd34fdGc8S9BVft_n27hAEA(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->lambda$setTargetedSignerConfigs$0(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uPGsas6HMl3Qhby0XOFQ7AH2DYw(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->lambda$setTargetedSignerConfigs$1(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;",
            ">;I)V"
        }
    .end annotation

    .line 2102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2068
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSourceStampTimestampEnabled:Z

    .line 2071
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV1SigningEnabled:Z

    .line 2072
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV2SigningEnabled:Z

    .line 2073
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    const/16 v1, 0x21

    .line 2074
    iput v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    const/4 v1, 0x0

    .line 2075
    iput-boolean v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationTargetsDevRelease:Z

    .line 2076
    iput-boolean v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mVerityEnabled:Z

    .line 2077
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mDebuggableApkPermitted:Z

    .line 2079
    const-string v2, "1.0 (Android)"

    iput-object v2, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mCreatedBy:Ljava/lang/String;

    .line 2089
    iput-boolean v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyDisabled:Z

    .line 2090
    iput-boolean v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyEnabled:Z

    .line 2103
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 2106
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, v0, :cond_0

    .line 2110
    iput-boolean v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    .line 2112
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    .line 2113
    iput p2, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mMinSdkVersion:I

    return-void

    .line 2104
    :cond_1
    const-string p0, "At least one signer config must be provided"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private static synthetic lambda$setTargetedSignerConfigs$0(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I
    .locals 0

    .line 2143
    invoke-virtual {p0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result p0

    .line 2144
    invoke-virtual {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method private static synthetic lambda$setTargetedSignerConfigs$1(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)I
    .locals 0

    .line 2221
    invoke-virtual {p0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result p0

    invoke-virtual {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private mergeTargetedSigningConfigLineages()Lcom/android/apksig/SigningCertificateLineage;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 2239
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v1

    move v4, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    .line 2240
    invoke-virtual {v5}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result v6

    const/16 v7, 0x1c

    if-lt v6, v7, :cond_5

    .line 2248
    invoke-virtual {v5}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getSigningCertificateLineage()Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v8

    if-nez v8, :cond_0

    .line 2254
    :try_start_0
    new-instance v8, Lcom/android/apksig/SigningCertificateLineage$Builder;

    new-instance v9, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;

    .line 2257
    invoke-static {v5}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->access$2100(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)Lcom/android/apksig/KeyConfig;

    move-result-object v10

    .line 2258
    invoke-static {v5}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->access$000(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/security/cert/X509Certificate;

    invoke-direct {v9, v10, v11}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;-><init>(Lcom/android/apksig/KeyConfig;Ljava/security/cert/X509Certificate;)V

    .line 2259
    invoke-virtual {v9}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->build()Lcom/android/apksig/SigningCertificateLineage$SignerConfig;

    move-result-object v9

    invoke-direct {v8, v9}, Lcom/android/apksig/SigningCertificateLineage$Builder;-><init>(Lcom/android/apksig/SigningCertificateLineage$SignerConfig;)V

    .line 2260
    invoke-virtual {v8}, Lcom/android/apksig/SigningCertificateLineage$Builder;->build()Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v8
    :try_end_0
    .catch Ljava/security/cert/CertificateEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 2266
    :catch_0
    invoke-static {v5}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->access$000(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object p0

    const-string v0, "Unable to create a SignerConfig for signer from certificate "

    invoke-static {v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;Ljava/lang/Object;)V

    return-object v1

    :cond_0
    :goto_1
    const/16 v5, 0x21

    if-ge v6, v5, :cond_1

    move v6, v7

    :cond_1
    if-ne v6, v4, :cond_3

    .line 2277
    iget v5, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    if-ne v4, v5, :cond_2

    goto :goto_2

    .line 2279
    :cond_2
    const-string p0, "Multiple SignerConfigs were found targeting SDK version "

    .line 0
    invoke-static {p0, v6}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 2279
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    return-object v1

    :cond_3
    :goto_2
    if-nez v3, :cond_4

    move-object v3, v8

    goto :goto_3

    .line 2289
    :cond_4
    :try_start_1
    invoke-virtual {v3, v8}, Lcom/android/apksig/SigningCertificateLineage;->mergeLineageWith(Lcom/android/apksig/SigningCertificateLineage;)Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :goto_3
    move v4, v6

    goto :goto_0

    :catch_1
    move-exception p0

    .line 2291
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The provided lineage targeting SDK "

    const-string v2, " is not in the signing history of the other targeted signing configs"

    .line 0
    invoke-static {v1, v6, v2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2291
    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 2242
    :cond_5
    const-string p0, "Targeted signing config is not supported prior to SDK version 28; received value "

    .line 0
    invoke-static {p0, v6}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 2242
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    return-object v1

    :cond_6
    return-object v3
.end method

.method private setEnabledSignatureSchemes()V
    .locals 2

    .line 2121
    iget-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyDisabled:Z

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyEnabled:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 2122
    :cond_0
    const-string p0, "Builder configured to both enable and disable APK Signature Scheme v3 signing"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    return-void

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 2127
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    return-void

    .line 2128
    :cond_2
    iget-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyEnabled:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    .line 2129
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    :cond_3
    return-void
.end method

.method private setTargetedSignerConfigs()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    .line 2143
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    new-instance v1, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 2147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    move v0, v2

    .line 2148
    :goto_0
    iget-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 2149
    iget-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    invoke-virtual {v1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result v1

    if-lez v1, :cond_0

    .line 2150
    iget-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v1, v0, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    iput-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    .line 2151
    iget-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v1, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2159
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    if-eqz v0, :cond_9

    .line 2160
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2163
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result v0

    .line 2164
    iget v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    if-ge v1, v0, :cond_2

    goto :goto_2

    .line 2165
    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    iget p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "The rotation-min-sdk-version, "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ", must be less than the first targeted SDK version, "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2172
    :cond_3
    :goto_2
    :try_start_0
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    iget-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/android/apksig/SigningCertificateLineage;->sortSignerConfigs(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 2186
    iget-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    .line 2188
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getCertificates()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 2187
    invoke-virtual {v1, v0}, Lcom/android/apksig/SigningCertificateLineage;->getSubLineage(Ljava/security/cert/X509Certificate;)Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v0

    .line 2190
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2191
    invoke-virtual {v0}, Lcom/android/apksig/SigningCertificateLineage;->size()I

    move-result v0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_4

    .line 2193
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v2, v3

    .line 2195
    :cond_4
    :goto_3
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v2, v0, :cond_8

    .line 2196
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    .line 2197
    new-instance v4, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;

    .line 2199
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getName()Ljava/lang/String;

    move-result-object v5

    .line 2200
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getKeyConfig()Lcom/android/apksig/KeyConfig;

    move-result-object v6

    .line 2201
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getCertificates()Ljava/util/List;

    move-result-object v7

    .line 2202
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getDeterministicDsaSigning()Z

    move-result v8

    invoke-direct {v4, v5, v6, v7, v8}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;-><init>(Ljava/lang/String;Lcom/android/apksig/KeyConfig;Ljava/util/List;Z)V

    .line 2204
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result v5

    if-nez v5, :cond_5

    .line 2205
    iget v5, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    goto :goto_4

    .line 2206
    :cond_5
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getMinSdkVersion()I

    move-result v5

    .line 2208
    :goto_4
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getSigningCertificateLineage()Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v6

    if-eqz v6, :cond_6

    .line 2209
    invoke-virtual {v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->getSigningCertificateLineage()Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v0

    goto :goto_5

    .line 2210
    :cond_6
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    .line 2211
    :goto_5
    invoke-virtual {v4, v0, v5}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->setLineageForMinSdkVersion(Lcom/android/apksig/SigningCertificateLineage;I)Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;

    .line 2215
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v3

    if-ne v2, v0, :cond_7

    .line 2216
    iget-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationTargetsDevRelease:Z

    invoke-static {v4, v0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$2000(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;Z)Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;

    .line 2218
    :cond_7
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    invoke-virtual {v4}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->build()Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 2220
    :cond_8
    iget-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    new-instance v2, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;

    invoke-direct {v2, v3}, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;-><init>(I)V

    invoke-interface {v0, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 2222
    iput-object v1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    goto :goto_6

    :catch_0
    move-exception p0

    .line 2174
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Provided signer configs do not match the provided SigningCertificateLineage"

    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 2224
    :cond_9
    :goto_6
    invoke-direct {p0}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mergeTargetedSigningConfigLineages()Lcom/android/apksig/SigningCertificateLineage;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/apksig/DefaultApkSignerEngine;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 2307
    invoke-direct {v0}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setEnabledSignatureSchemes()V

    .line 2308
    invoke-direct {v0}, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->setTargetedSignerConfigs()V

    .line 2311
    iget-object v1, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    .line 2321
    iget-boolean v2, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-nez v2, :cond_3

    .line 2312
    iget-object v1, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, v3, :cond_0

    goto :goto_1

    .line 2316
    :cond_0
    const-string v0, "Provided multiple signers which are part of the SigningCertificateLineage, but not signing with APK Signature Scheme v3"

    invoke-static {v0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    return-object v0

    :cond_1
    if-eqz v2, :cond_3

    .line 2321
    iget-object v1, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-gt v1, v3, :cond_2

    goto :goto_1

    .line 2322
    :cond_2
    const-string v0, "Multiple signing certificates provided for use with APK Signature Scheme v3 without an accompanying SigningCertificateLineage"

    invoke-static {v0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    goto :goto_0

    .line 2327
    :cond_3
    :goto_1
    new-instance v1, Lcom/android/apksig/DefaultApkSignerEngine;

    iget-object v2, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSignerConfigs:Ljava/util/List;

    iget-object v3, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mTargetedSignerConfigs:Ljava/util/List;

    iget-object v4, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mStampSignerConfig:Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    iget-object v5, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSourceStampSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    iget-boolean v6, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSourceStampTimestampEnabled:Z

    iget-object v7, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mHybridSignerConfig:Lcom/android/apksig/ApkSigner$HybridSignerConfig;

    iget v8, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mMinSdkVersion:I

    iget-boolean v9, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV1SigningEnabled:Z

    iget-boolean v10, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV2SigningEnabled:Z

    iget-boolean v11, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    iget-boolean v12, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mVerityEnabled:Z

    iget-boolean v13, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mDebuggableApkPermitted:Z

    iget-boolean v14, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mOtherSignersSignaturesPreserved:Z

    iget-object v15, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mCreatedBy:Ljava/lang/String;

    iget-object v0, v0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    const/16 v17, 0x0

    move-object/from16 v16, v0

    invoke-direct/range {v1 .. v17}, Lcom/android/apksig/DefaultApkSignerEngine;-><init>(Ljava/util/List;Ljava/util/List;Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;Lcom/android/apksig/SigningCertificateLineage;ZLcom/android/apksig/ApkSigner$HybridSignerConfig;IZZZZZZLjava/lang/String;Lcom/android/apksig/SigningCertificateLineage;Lcom/android/apksig/DefaultApkSignerEngine$1;)V

    return-object v1
.end method

.method public setCreatedBy(Ljava/lang/String;)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2453
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2455
    iput-object p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mCreatedBy:Ljava/lang/String;

    return-object p0
.end method

.method public setDebuggableApkPermitted(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2435
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mDebuggableApkPermitted:Z

    return-object p0
.end method

.method public setHybridSignerConfig(Lcom/android/apksig/ApkSigner$HybridSignerConfig;)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2372
    iput-object p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mHybridSignerConfig:Lcom/android/apksig/ApkSigner$HybridSignerConfig;

    return-object p0
.end method

.method public setMinSdkVersionForRotation(I)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 1

    const/16 v0, 0x21

    if-ge p1, v0, :cond_0

    const/16 p1, 0x1c

    .line 2490
    iput p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    return-object p0

    .line 2492
    :cond_0
    iput p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationMinSdkVersion:I

    return-object p0
.end method

.method public setOtherSignersSignaturesPreserved(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2446
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mOtherSignersSignaturesPreserved:Z

    return-object p0
.end method

.method public setRotationTargetsDevRelease(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2513
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mRotationTargetsDevRelease:Z

    return-object p0
.end method

.method public setSigningCertificateLineage(Lcom/android/apksig/SigningCertificateLineage;)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 2467
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    .line 2468
    iput-object p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    :cond_0
    return-object p0
.end method

.method public setSourceStampSigningCertificateLineage(Lcom/android/apksig/SigningCertificateLineage;)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2357
    iput-object p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSourceStampSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-object p0
.end method

.method public setSourceStampTimestampEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2366
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mSourceStampTimestampEnabled:Z

    return-object p0
.end method

.method public setStampSignerConfig(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2347
    iput-object p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mStampSignerConfig:Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;

    return-object p0
.end method

.method public setV1SigningEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2382
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV1SigningEnabled:Z

    return-object p0
.end method

.method public setV2SigningEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2393
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV2SigningEnabled:Z

    return-object p0
.end method

.method public setV3SigningEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 1

    .line 2404
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningEnabled:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 2406
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyEnabled:Z

    return-object p0

    .line 2408
    :cond_0
    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mV3SigningExplicitlyDisabled:Z

    return-object p0
.end method

.method public setVerityEnabled(Z)Lcom/android/apksig/DefaultApkSignerEngine$Builder;
    .locals 0

    .line 2421
    iput-boolean p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$Builder;->mVerityEnabled:Z

    return-object p0
.end method
