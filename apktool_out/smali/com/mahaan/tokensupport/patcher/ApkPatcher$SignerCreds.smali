.class final Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SignerCreds"
.end annotation


# instance fields
.field certs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/security/cert/X509Certificate;",
            ">;"
        }
    .end annotation
.end field

.field key:Ljava/security/PrivateKey;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1618
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V
    .locals 0

    .line 1618
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$SignerCreds;-><init>()V

    return-void
.end method
