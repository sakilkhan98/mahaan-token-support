.class public final Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InspectionResult"
.end annotation


# instance fields
.field public final abiSizes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final abis:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public assetsBytes:J

.field public authStackSummary:Ljava/lang/String;

.field public final authorities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final clientIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final collisionPrefixes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final customPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final deepLinkHosts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public dexBytes:J

.field public dexCount:I

.field public final discoveredSignInClasses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final discoveredSignInContractClasses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final discoveredZbnClasses:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public estimatedHookTargets:I

.field public fileSizeBytes:J

.field public hasMahaanHelper:Z

.field public hasMahaanHook:Z

.field public hasMahaanHookV10:Z

.field public hasMahaanHookV11:Z

.field public hasMahaanHookV12:Z

.field public hasMahaanHookV8:Z

.field public hasMahaanHookV9:Z

.field public hasPreDiscoveredAuth:Z

.field public hasProviderMarker:Z

.field public hasQueryAllPackages:Z

.field public hasVmpProtection:Z

.field public final installedConflicts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public libBytes:J

.field public minSdkVersion:I

.field public origCertSha256:Ljava/lang/String;

.field public otherBytes:J

.field public packageName:Ljava/lang/String;

.field public protectionReason:Ljava/lang/String;

.field public resBytes:J

.field public targetSdkVersion:I

.field public versionCode:I

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    const/4 v1, 0x0

    .line 70
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionCode:I

    .line 71
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->minSdkVersion:I

    .line 72
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->targetSdkVersion:I

    .line 73
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexCount:I

    const-wide/16 v2, 0x0

    .line 74
    iput-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->fileSizeBytes:J

    .line 75
    iput-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexBytes:J

    .line 76
    iput-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    .line 77
    iput-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->resBytes:J

    .line 78
    iput-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->assetsBytes:J

    .line 79
    iput-wide v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->otherBytes:J

    .line 80
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    .line 81
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasQueryAllPackages:Z

    .line 82
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHook:Z

    .line 83
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV8:Z

    .line 84
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV9:Z

    .line 85
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV10:Z

    .line 86
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV11:Z

    .line 87
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV12:Z

    .line 88
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHelper:Z

    .line 89
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasProviderMarker:Z

    .line 90
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    .line 91
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    .line 92
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    .line 93
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    .line 94
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abis:Ljava/util/Set;

    .line 95
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abiSizes:Ljava/util/Map;

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authorities:Ljava/util/List;

    .line 98
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->customPermissions:Ljava/util/List;

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->deepLinkHosts:Ljava/util/List;

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    .line 101
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->collisionPrefixes:Ljava/util/Set;

    .line 102
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasPreDiscoveredAuth:Z

    .line 103
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredZbnClasses:Ljava/util/Set;

    .line 104
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInClasses:Ljava/util/Set;

    .line 105
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->discoveredSignInContractClasses:Ljava/util/Set;

    return-void
.end method
