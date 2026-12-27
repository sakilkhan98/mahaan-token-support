.class public final Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PatchConfig"
.end annotation


# instance fields
.field public alignSoStored:Z

.field public batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

.field public customIconPng:[B

.field public final dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

.field public enableSplitScreen:Z

.field public final extraCollisionPrefixes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public forceLargeHeapAndAccel:Z

.field public iconBadgeColor:I

.field public iconBadgeShape:I

.field public iconBadgeText:Ljava/lang/String;

.field public iconTintColor:I

.field public injectQueryAll:Z

.field public keepArm64Only:Z

.field public keepOnlyAbi:Ljava/lang/String;

.field public mergeSplitsToUniversalApk:Z

.field public newAppName:Ljava/lang/String;

.field public newPackageName:Ljava/lang/String;

.field public newVersionCode:Ljava/lang/Integer;

.field public newVersionName:Ljava/lang/String;

.field public rewriteOwnedAuthorities:Z

.field public stripDeepLinks:Z

.field public turboSignV2Only:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->injectQueryAll:Z

    .line 131
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->forceLargeHeapAndAccel:Z

    .line 132
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->enableSplitScreen:Z

    const/4 v1, 0x0

    .line 133
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->alignSoStored:Z

    .line 134
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepArm64Only:Z

    const/4 v2, 0x0

    .line 135
    iput-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->keepOnlyAbi:Ljava/lang/String;

    .line 136
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->mergeSplitsToUniversalApk:Z

    .line 137
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->stripDeepLinks:Z

    .line 138
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->rewriteOwnedAuthorities:Z

    .line 139
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->extraCollisionPrefixes:Ljava/util/Set;

    .line 140
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconTintColor:I

    .line 141
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeText:Ljava/lang/String;

    const v0, -0x83b201

    .line 142
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeColor:I

    .line 143
    iput v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->iconBadgeShape:I

    .line 144
    iput-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->customIconPng:[B

    .line 145
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->turboSignV2Only:Z

    .line 146
    iput-object v2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->batchCache:Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;

    .line 147
    new-instance v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;->dex:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    return-void
.end method
