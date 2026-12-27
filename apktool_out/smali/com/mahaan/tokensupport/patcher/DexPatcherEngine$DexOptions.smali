.class public final Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DexOptions"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;
    }
.end annotation


# instance fields
.field public final contractCandidateCallees:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final detectedAuthStacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public disableAds:Z

.field public disableAudioFocus:Z

.field public disableFlagSecure:Z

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

.field public dialogKiller:Z

.field public protectionBypass:Z

.field public patchToken:Z

.field public showPullToast:Z

.field public skipDiscoveryScan:Z

.field public spoofAndroidId:Z

.field public spoofInstaller:Z

.field public spoofSeed:Ljava/lang/String;

.field public spoofSignature:Z

.field public targetClientId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->dialogKiller:Z

    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->protectionBypass:Z

    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    .line 112
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    .line 113
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    .line 114
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    .line 115
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    .line 116
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    .line 117
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->showPullToast:Z

    .line 118
    const-string v1, ""

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->targetClientId:Ljava/lang/String;

    .line 119
    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSeed:Ljava/lang/String;

    .line 120
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->skipDiscoveryScan:Z

    .line 123
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    .line 124
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    .line 125
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    .line 126
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    .line 127
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    .line 130
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->resetDiscoveredDefaults()V

    return-void
.end method


# virtual methods
.method public anyEnabled()Z
    .locals 1

    .line 181
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->dialogKiller:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->protectionBypass:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    if-nez v0, :cond_1

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public finalizeContracts()V
    .locals 5

    .line 167
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 168
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 169
    iget-object v4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 170
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 175
    :cond_2
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 176
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    const-string v0, "ActivityResultContract"

    invoke-interface {p0, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method public declared-synchronized mergeDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;)V
    .locals 4

    monitor-enter p0

    if-nez p1, :cond_0

    .line 142
    monitor-exit p0

    return-void

    .line 143
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    iget-object v1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->zbnClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 144
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    iget-object v1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->signInClasses:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 145
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    iget-object v1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 146
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 147
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_1

    .line 149
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 150
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    .line 152
    :cond_1
    :goto_1
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 154
    :cond_2
    monitor-exit p0

    return-void

    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public resetDiscoveredDefaults()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 158
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    const-string v1, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 159
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 160
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    const-string v1, "Lcom/google/android/gms/auth/api/signin/GoogleSignIn;"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 161
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 162
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 163
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    return-void
.end method
