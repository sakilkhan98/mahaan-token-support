.class public final Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BatchPatchCache"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;
    }
.end annotation


# instance fields
.field alreadyHasMahaanHook:Z

.field final dexEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;",
            ">;"
        }
    .end annotation
.end field

.field discoveryTemplate:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

.field optionsKey:Ljava/lang/String;

.field origSigDerHex:Ljava/lang/String;

.field srcLastModified:J

.field srcLength:J

.field totalOtherHooks:I

.field totalTokenHooks:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 154
    iput-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->srcLength:J

    .line 155
    iput-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->srcLastModified:J

    .line 156
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->optionsKey:Ljava/lang/String;

    .line 157
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->origSigDerHex:Ljava/lang/String;

    .line 159
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->dexEntries:Ljava/util/Map;

    const/4 v0, 0x0

    .line 160
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->alreadyHasMahaanHook:Z

    .line 161
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->totalTokenHooks:I

    .line 162
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->totalOtherHooks:I

    return-void
.end method

.method public static buildOptionsKey(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Ljava/lang/String;
    .locals 4

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    const-string v2, "0"

    const-string v3, "1"

    if-eqz v1, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    if-eqz v1, :cond_1

    move-object v1, v3

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    if-eqz v1, :cond_2

    move-object v1, v3

    goto :goto_2

    :cond_2
    move-object v1, v2

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 198
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    if-eqz v1, :cond_3

    move-object v1, v3

    goto :goto_3

    :cond_3
    move-object v1, v2

    :goto_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    if-eqz v1, :cond_4

    move-object v1, v3

    goto :goto_4

    :cond_4
    move-object v1, v2

    :goto_4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 200
    iget-boolean v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    if-eqz v1, :cond_5

    move-object v1, v3

    goto :goto_5

    :cond_5
    move-object v1, v2

    :goto_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    if-eqz p0, :cond_6

    move-object v2, v3

    :cond_6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public matches(Ljava/io/File;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 188
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->discoveryTemplate:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    if-nez v1, :cond_0

    goto :goto_0

    .line 189
    :cond_0
    iget-wide v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->srcLength:J

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    iget-wide v1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->srcLastModified:J

    .line 190
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    cmp-long p1, v1, v3

    if-nez p1, :cond_1

    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->optionsKey:Ljava/lang/String;

    .line 191
    invoke-static {p2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;->buildOptionsKey(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    return v0
.end method
