.class public Lcom/android/apksig/ApkVerifier$Result$V32SchemeSignerInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkVerifier$Result;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "V32SchemeSignerInfo"
.end annotation


# instance fields
.field private final mClassicalSignerInfo:Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;

.field private final mPqcSignerInfo:Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;


# direct methods
.method private constructor <init>(Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;)V
    .locals 0

    .line 2169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2170
    iput-object p1, p0, Lcom/android/apksig/ApkVerifier$Result$V32SchemeSignerInfo;->mClassicalSignerInfo:Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;

    .line 2171
    iput-object p2, p0, Lcom/android/apksig/ApkVerifier$Result$V32SchemeSignerInfo;->mPqcSignerInfo:Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;Lcom/android/apksig/ApkVerifier$1;)V
    .locals 0

    .line 2164
    invoke-direct {p0, p1, p2}, Lcom/android/apksig/ApkVerifier$Result$V32SchemeSignerInfo;-><init>(Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;)V

    return-void
.end method


# virtual methods
.method public getClassicalSignerInfo()Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;
    .locals 0

    .line 2186
    iget-object p0, p0, Lcom/android/apksig/ApkVerifier$Result$V32SchemeSignerInfo;->mClassicalSignerInfo:Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;

    return-object p0
.end method

.method public getPqcSignerInfo()Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;
    .locals 0

    .line 2201
    iget-object p0, p0, Lcom/android/apksig/ApkVerifier$Result$V32SchemeSignerInfo;->mPqcSignerInfo:Lcom/android/apksig/ApkVerifier$Result$V3SchemeSignerInfo;

    return-object p0
.end method
