.class public final Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VerifyReport"
.end annotation


# instance fields
.field public error:Ljava/lang/String;

.field public hasHookDex:Z

.field public hasQueryAll:Z

.field public manifestValid:Z

.field public packageName:Ljava/lang/String;

.field public sigV2:Z

.field public sigV3:Z

.field public sigVerified:Z

.field public zipReadable:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 109
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->zipReadable:Z

    .line 110
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->manifestValid:Z

    .line 111
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->hasHookDex:Z

    .line 112
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->hasQueryAll:Z

    .line 113
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigVerified:Z

    .line 114
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV2:Z

    .line 115
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV3:Z

    .line 116
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->packageName:Ljava/lang/String;

    .line 117
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->error:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public isOk()Z
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->zipReadable:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->manifestValid:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigVerified:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
