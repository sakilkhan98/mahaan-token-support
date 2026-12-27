.class public Lcom/android/apksig/ApkSigner$SignerConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkSigner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SignerConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/ApkSigner$SignerConfig$Builder;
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

.field private final mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;


# direct methods
.method public static synthetic $r8$lambda$-0CT6ve0B_yEDHqrZGPb3MsE0Ns(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;
    .locals 0

    invoke-static {p0}, Lcom/android/apksig/ApkSigner$SignerConfig;->lambda$getPrivateKey$0(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xtq72FlCcx2jCXbHba_FdYeN9CI(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;
    .locals 0

    invoke-static {p0}, Lcom/android/apksig/ApkSigner$SignerConfig;->lambda$getPrivateKey$1(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)V
    .locals 2

    .line 1045
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1046
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->access$000(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mName:Ljava/lang/String;

    .line 1047
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->access$100(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Lcom/android/apksig/KeyConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1048
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->access$200(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mCertificates:Ljava/util/List;

    .line 1049
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->access$300(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mDeterministicDsaSigning:Z

    .line 1050
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->access$400(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)I

    move-result v0

    iput v0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mMinSdkVersion:I

    .line 1051
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->access$500(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Lcom/android/apksig/SigningCertificateLineage;

    move-result-object p1

    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;Lcom/android/apksig/ApkSigner$1;)V
    .locals 0

    .line 1037
    invoke-direct {p0, p1}, Lcom/android/apksig/ApkSigner$SignerConfig;-><init>(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)V

    return-void
.end method

.method private static synthetic lambda$getPrivateKey$0(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;
    .locals 0

    .line 1068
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

    .line 1080
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mCertificates:Ljava/util/List;

    return-object p0
.end method

.method public getDeterministicDsaSigning()Z
    .locals 0

    .line 1087
    iget-boolean p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mDeterministicDsaSigning:Z

    return p0
.end method

.method public getKeyConfig()Lcom/android/apksig/KeyConfig;
    .locals 0

    .line 1072
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    return-object p0
.end method

.method public getMinSdkVersion()I
    .locals 0

    .line 1092
    iget p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mMinSdkVersion:I

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 1056
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public getPrivateKey()Ljava/security/PrivateKey;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1068
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    new-instance v0, Lcom/android/apksig/ApkVerifier$5;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/android/apksig/ApkVerifier$5;-><init>(I)V

    new-instance v1, Lcom/android/apksig/ApkVerifier$5;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcom/android/apksig/ApkVerifier$5;-><init>(I)V

    invoke-virtual {p0, v0, v1}, Lcom/android/apksig/KeyConfig;->match(Ljava/util/function/Function;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/PrivateKey;

    return-object p0
.end method

.method public getSigningCertificateLineage()Lcom/android/apksig/SigningCertificateLineage;
    .locals 0

    .line 1097
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-object p0
.end method
