.class public Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/SigningCertificateLineage$SignerConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final mCertificate:Ljava/security/cert/X509Certificate;

.field private final mKeyConfig:Lcom/android/apksig/KeyConfig;


# direct methods
.method public constructor <init>(Lcom/android/apksig/KeyConfig;Ljava/security/cert/X509Certificate;)V
    .locals 0

    .line 1246
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1247
    iput-object p1, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1248
    iput-object p2, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->mCertificate:Ljava/security/cert/X509Certificate;

    return-void
.end method

.method public constructor <init>(Ljava/security/PrivateKey;Ljava/security/cert/X509Certificate;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1235
    new-instance v0, Lcom/android/apksig/KeyConfig$Jca;

    invoke-direct {v0, p1}, Lcom/android/apksig/KeyConfig$Jca;-><init>(Ljava/security/PrivateKey;)V

    iput-object v0, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    .line 1236
    iput-object p2, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->mCertificate:Ljava/security/cert/X509Certificate;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/apksig/SigningCertificateLineage$SignerConfig;
    .locals 3

    .line 1256
    new-instance v0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;

    iget-object v1, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->mKeyConfig:Lcom/android/apksig/KeyConfig;

    iget-object p0, p0, Lcom/android/apksig/SigningCertificateLineage$SignerConfig$Builder;->mCertificate:Ljava/security/cert/X509Certificate;

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;-><init>(Lcom/android/apksig/KeyConfig;Ljava/security/cert/X509Certificate;Lcom/android/apksig/SigningCertificateLineage$1;)V

    return-object v0
.end method
