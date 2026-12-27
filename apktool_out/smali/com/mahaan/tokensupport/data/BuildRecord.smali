.class public final Lcom/mahaan/tokensupport/data/BuildRecord;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public appLabel:Ljava/lang/String;

.field public createdMs:J

.field public fileName:Ljava/lang/String;

.field public filePath:Ljava/lang/String;

.field public hooksCount:I

.field public id:J

.field public sizeBytes:J

.field public sourcePkg:Ljava/lang/String;

.field public sourceVersionCode:J

.field public targetPkg:Ljava/lang/String;

.field public verified:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->filePath:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    .line 12
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 13
    iput-wide v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->sizeBytes:J

    const/4 v2, 0x0

    .line 14
    iput v2, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    .line 15
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    .line 16
    iput-wide v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->createdMs:J

    .line 17
    iput-wide v0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->sourceVersionCode:J

    return-void
.end method
