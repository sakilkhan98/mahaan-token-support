.class public Lcom/android/apksig/ApkSigner$SignerConfig$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkSigner$SignerConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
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

.field private mMinSdkVersion:I

.field private final mName:Ljava/lang/String;

.field private mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/android/apksig/KeyConfig;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/android/apksig/KeyConfig;",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1162
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;-><init>(Ljava/lang/String;Lcom/android/apksig/KeyConfig;Ljava/util/List;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/android/apksig/KeyConfig;Ljava/util/List;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/android/apksig/KeyConfig;",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;Z)V"
        }
    .end annotation

    .line 1180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1181
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1184
    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mName:Ljava/lang/String;

    .line 1185
    iput-object p2, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1186
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mCertificates:Ljava/util/List;

    .line 1187
    iput-boolean p4, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mDeterministicDsaSigning:Z

    return-void

    .line 1182
    :cond_0
    const-string p0, "Empty name"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/security/PrivateKey;",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 1122
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;-><init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/security/PrivateKey;Ljava/util/List;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/security/PrivateKey;",
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;Z)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1143
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1146
    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mName:Ljava/lang/String;

    .line 1147
    new-instance p1, Lcom/android/apksig/KeyConfig$Jca;

    invoke-direct {p1, p2}, Lcom/android/apksig/KeyConfig$Jca;-><init>(Ljava/security/PrivateKey;)V

    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1148
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mCertificates:Ljava/util/List;

    .line 1149
    iput-boolean p4, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mDeterministicDsaSigning:Z

    return-void

    .line 1144
    :cond_0
    const-string p0, "Empty name"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic access$000(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Ljava/lang/String;
    .locals 0

    .line 1101
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mName:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$100(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Lcom/android/apksig/KeyConfig;
    .locals 0

    .line 1101
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    return-object p0
.end method

.method public static synthetic access$200(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Ljava/util/List;
    .locals 0

    .line 1101
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mCertificates:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Z
    .locals 0

    .line 1101
    iget-boolean p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mDeterministicDsaSigning:Z

    return p0
.end method

.method public static synthetic access$400(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)I
    .locals 0

    .line 1101
    iget p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mMinSdkVersion:I

    return p0
.end method

.method public static synthetic access$500(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;)Lcom/android/apksig/SigningCertificateLineage;
    .locals 0

    .line 1101
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-object p0
.end method


# virtual methods
.method public build()Lcom/android/apksig/ApkSigner$SignerConfig;
    .locals 2

    .line 1254
    new-instance v0, Lcom/android/apksig/ApkSigner$SignerConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/apksig/ApkSigner$SignerConfig;-><init>(Lcom/android/apksig/ApkSigner$SignerConfig$Builder;Lcom/android/apksig/ApkSigner$1;)V

    return-object v0
.end method

.method public setLineageForMinSdkVersion(Lcom/android/apksig/SigningCertificateLineage;I)Lcom/android/apksig/ApkSigner$SignerConfig$Builder;
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x1c

    if-lt p2, v1, :cond_3

    const/16 v2, 0x21

    if-ge p2, v2, :cond_0

    move p2, v1

    .line 1235
    :cond_0
    iput p2, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mMinSdkVersion:I

    if-eqz p1, :cond_2

    .line 1239
    iget-object p2, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mCertificates:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/security/cert/X509Certificate;

    invoke-virtual {p1, p2}, Lcom/android/apksig/SigningCertificateLineage;->isCertificateInLineage(Ljava/security/cert/X509Certificate;)Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_0

    .line 1240
    :cond_1
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mCertificates:Ljava/util/List;

    .line 1242
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/security/cert/X509Certificate;

    invoke-virtual {p0}, Ljava/security/cert/X509Certificate;->getSubjectDN()Ljava/security/Principal;

    move-result-object p0

    const-string p1, ", for this SignerConfig"

    const-string p2, "The provided lineage does not contain the signing certificate, "

    invoke-static {p2, p0, p1}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    .line 1245
    :cond_2
    :goto_0
    iput-object p1, p0, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->mSigningCertificateLineage:Lcom/android/apksig/SigningCertificateLineage;

    return-object p0

    .line 1227
    :cond_3
    const-string p0, "SDK targeted signing config is only supported with the V3 signature scheme on Android P (SDK version 28) and later"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    return-object v0
.end method

.method public setMinSdkVersion(I)Lcom/android/apksig/ApkSigner$SignerConfig$Builder;
    .locals 1

    const/4 v0, 0x0

    .line 1192
    invoke-virtual {p0, v0, p1}, Lcom/android/apksig/ApkSigner$SignerConfig$Builder;->setLineageForMinSdkVersion(Lcom/android/apksig/SigningCertificateLineage;I)Lcom/android/apksig/ApkSigner$SignerConfig$Builder;

    move-result-object p0

    return-object p0
.end method
