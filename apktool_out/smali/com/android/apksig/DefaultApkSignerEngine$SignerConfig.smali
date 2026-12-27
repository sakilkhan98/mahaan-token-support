.class public Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/DefaultApkSignerEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SignerConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;
    }
.end annotation


# instance fields
.field private final mCertificates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field private final mDeterministicDsaSigning:Z

.field private final mKeyConfig:Lcom/android/apksig/KeyConfig;

.field private final mMinSdkVersion:I

.field private final mName:Ljava/lang/String;

.field private final mSignerTargetsDevRelease:Z

.field private final mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;


# direct methods
.method public static synthetic $r8$lambda$Iabf1jlYc9SzWcUxBbr2moH5vRk(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;
    .locals 0

    invoke-static {p0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->lambda$getPrivateKey$1(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$St526pU1zTWoUwuROugyLTK26Qs(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;
    .locals 0

    invoke-static {p0}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->lambda$getPrivateKey$0(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)V
    .locals 2

    .line 1821
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1822
    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1200(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mName:Ljava/lang/String;

    .line 1823
    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1300(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)Lcom/android/apksig/KeyConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1824
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1400(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mCertificates:Ljava/util/List;

    .line 1825
    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1500(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mDeterministicDsaSigning:Z

    .line 1826
    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1600(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mMinSdkVersion:I

    .line 1827
    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1700(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mSignerTargetsDevRelease:Z

    .line 1828
    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;->access$1800(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)Lcom/android/apksig/SigningCertificateLineage;

    move-result-object p1

    iput-object p1, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;Lcom/android/apksig/DefaultApkSignerEngine$1;)V
    .locals 0

    .line 1812
    invoke-direct {p0, p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;-><init>(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig$Builder;)V

    return-void
.end method

.method public static synthetic access$000(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)Ljava/util/List;
    .locals 0

    .line 1812
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mCertificates:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic access$2100(Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;)Lcom/android/apksig/KeyConfig;
    .locals 0

    .line 1812
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    return-object p0
.end method

.method private static synthetic lambda$getPrivateKey$0(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;
    .locals 0

    .line 1845
    iget-object p0, p0, Lcom/android/apksig/KeyConfig$Jca;->privateKey:Ljava/security/PrivateKey;

    return-object p0
.end method

.method private static synthetic lambda$getPrivateKey$1(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getCertificates()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation

    .line 1857
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mCertificates:Ljava/util/List;

    return-object p0
.end method

.method public getDeterministicDsaSigning()Z
    .locals 0

    .line 1864
    iget-boolean p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mDeterministicDsaSigning:Z

    return p0
.end method

.method public getKeyConfig()Lcom/android/apksig/KeyConfig;
    .locals 0

    .line 1849
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    return-object p0
.end method

.method public getMinSdkVersion()I
    .locals 0

    .line 1869
    iget p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mMinSdkVersion:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 1833
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getPrivateKey()Ljava/security/PrivateKey;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1845
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    new-instance v0, Lcom/android/apksig/ApkVerifier$5;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lcom/android/apksig/ApkVerifier$5;-><init>(I)V

    new-instance v1, Lcom/android/apksig/ApkVerifier$5;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lcom/android/apksig/ApkVerifier$5;-><init>(I)V

    invoke-virtual {p0, v0, v1}, Lcom/android/apksig/KeyConfig;->match(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/PrivateKey;

    return-object p0
.end method

.method public getSignerTargetsDevRelease()Z
    .locals 0

    .line 1874
    iget-boolean p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mSignerTargetsDevRelease:Z

    return p0
.end method

.method public getSigningCertificateLineage()Lcom/android/apksig/SigningCertificateLineage;
    .locals 0

    .line 1879
    iget-object p0, p0, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-object p0
.end method
