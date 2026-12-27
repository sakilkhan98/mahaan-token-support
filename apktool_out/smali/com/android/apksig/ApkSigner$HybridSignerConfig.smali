.class public Lcom/android/apksig/ApkSigner$HybridSignerConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkSigner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HybridSignerConfig"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;
    }
.end annotation


# instance fields
.field private final mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

.field private final mMinSdkVersion:I

.field private final mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;


# direct methods
.method private constructor <init>(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)V
    .locals 1

    .line 1269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1270
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->access$700(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)Lcom/android/apksig/ApkSigner$SignerConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;->mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    .line 1271
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->access$800(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)Lcom/android/apksig/ApkSigner$SignerConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;->mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    .line 1272
    invoke-static {p1}, Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;->access$900(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;->mMinSdkVersion:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;Lcom/android/apksig/ApkSigner$1;)V
    .locals 0

    .line 1264
    invoke-direct {p0, p1}, Lcom/android/apksig/ApkSigner$HybridSignerConfig;-><init>(Lcom/android/apksig/ApkSigner$HybridSignerConfig$Builder;)V

    return-void
.end method


# virtual methods
.method public getClassicalSignerConfig()Lcom/android/apksig/ApkSigner$SignerConfig;
    .locals 0

    .line 1277
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;->mClassicalSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    return-object p0
.end method

.method public getMinSdkVersion()I
    .locals 0

    .line 1287
    iget p0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;->mMinSdkVersion:I

    return p0
.end method

.method public getPqcSignerConfig()Lcom/android/apksig/ApkSigner$SignerConfig;
    .locals 0

    .line 1282
    iget-object p0, p0, Lcom/android/apksig/ApkSigner$HybridSignerConfig;->mPqcSignerConfig:Lcom/android/apksig/ApkSigner$SignerConfig;

    return-object p0
.end method
