.class public final Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/service/PatchBuildService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BuildJobSpec"
.end annotation


# instance fields
.field public alignSoStored:Z

.field public appLabel:Ljava/lang/String;

.field public batchIsLast:Z

.field public batchKey:Ljava/lang/String;

.field public customIconPath:Ljava/lang/String;

.field public deleteCustomIconAfter:Z

.field public disableAds:Z

.field public disableAudioFocus:Z

.field public disableFlagSecure:Z

.field public estimatedHooks:I

.field public final extraCollisionPrefixes:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public hasPreDiscoveredAuth:Z

.field public iconBadgeColor:I

.field public iconBadgeShape:I

.field public iconBadgeText:Ljava/lang/String;

.field public iconTintColor:I

.field public injectQueryAll:Z

.field public isTempSrc:Z

.field public jobId:Ljava/lang/String;

.field public jobSeq:J

.field public keepOnlyAbi:Ljava/lang/String;

.field public mergeSplitsToUniversal:Z

.field public newVersionCode:I

.field public newVersionName:Ljava/lang/String;

.field public outPath:Ljava/lang/String;

.field public patchToken:Z

.field public final preDiscoveredContracts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final preDiscoveredSignIn:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final preDiscoveredZbn:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public rewriteOwnedAuthorities:Z

.field public showPullToast:Z

.field public sourcePkg:Ljava/lang/String;

.field public sourceVersionCode:J

.field public final splitPaths:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public spoofAndroidId:Z

.field public spoofInstaller:Z

.field public spoofSeed:Ljava/lang/String;

.field public spoofSignature:Z

.field public srcPath:Ljava/lang/String;

.field public stripDeepLinks:Z

.field public targetClientId:Ljava/lang/String;

.field public targetPkg:Ljava/lang/String;

.field public tempCleanupDir:Ljava/lang/String;

.field public turboSignV2Only:Z


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 181
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 182
    iput-wide v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    .line 183
    const-string v2, ""

    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    .line 184
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->splitPaths:Ljava/util/ArrayList;

    .line 185
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->tempCleanupDir:Ljava/lang/String;

    const/4 v3, 0x0

    .line 186
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->isTempSrc:Z

    .line 187
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->outPath:Ljava/lang/String;

    .line 188
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    .line 189
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    .line 190
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    .line 191
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionName:Ljava/lang/String;

    const/4 v4, -0x1

    .line 192
    iput v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionCode:I

    const/4 v4, 0x1

    .line 193
    iput-boolean v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->injectQueryAll:Z

    .line 194
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->alignSoStored:Z

    .line 195
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    .line 196
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->stripDeepLinks:Z

    .line 197
    iput-boolean v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->rewriteOwnedAuthorities:Z

    .line 198
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->extraCollisionPrefixes:Ljava/util/ArrayList;

    .line 199
    iput v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconTintColor:I

    .line 200
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeText:Ljava/lang/String;

    const v5, -0x83b201

    .line 201
    iput v5, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeColor:I

    .line 202
    iput v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeShape:I

    .line 203
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    .line 204
    iput-wide v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourceVersionCode:J

    .line 205
    iput-boolean v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->deleteCustomIconAfter:Z

    .line 206
    iput-boolean v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->patchToken:Z

    .line 207
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->showPullToast:Z

    .line 208
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetClientId:Ljava/lang/String;

    .line 209
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofAndroidId:Z

    .line 210
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSeed:Ljava/lang/String;

    .line 211
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAudioFocus:Z

    .line 212
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableFlagSecure:Z

    .line 213
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAds:Z

    .line 214
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofInstaller:Z

    .line 215
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSignature:Z

    .line 216
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->turboSignV2Only:Z

    .line 217
    iput-object v2, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    .line 218
    iput-boolean v4, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchIsLast:Z

    .line 219
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->mergeSplitsToUniversal:Z

    .line 220
    iput v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->estimatedHooks:I

    .line 221
    iput-boolean v3, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->hasPreDiscoveredAuth:Z

    .line 222
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredZbn:Ljava/util/ArrayList;

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredSignIn:Ljava/util/ArrayList;

    .line 224
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredContracts:Ljava/util/ArrayList;

    return-void
.end method

.method public static fromIntent(Landroid/content/Intent;)Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;
    .locals 7

    .line 277
    new-instance v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;-><init>()V

    if-nez p0, :cond_0

    goto/16 :goto_0

    .line 279
    :cond_0
    const-string v1, "job_id"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 280
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    .line 281
    :cond_1
    const-string v1, "job_seq"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    .line 282
    const-string v1, "src_path"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    .line 283
    const-string v1, "split_paths"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 284
    iget-object v4, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->splitPaths:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 285
    :cond_2
    const-string v1, "temp_cleanup_dir"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->tempCleanupDir:Ljava/lang/String;

    .line 286
    const-string v1, "is_temp_src"

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->isTempSrc:Z

    .line 287
    const-string v1, "out_path"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->outPath:Ljava/lang/String;

    .line 288
    const-string v1, "source_pkg"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    .line 289
    const-string v1, "target_pkg"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    .line 290
    const-string v1, "app_label"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    .line 291
    const-string v1, "version_name"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionName:Ljava/lang/String;

    .line 292
    const-string v1, "version_code"

    const/4 v5, -0x1

    invoke-virtual {p0, v1, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionCode:I

    .line 293
    const-string v1, "inject_query_all"

    const/4 v5, 0x1

    invoke-virtual {p0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->injectQueryAll:Z

    .line 294
    const-string v1, "align_so"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->alignSoStored:Z

    .line 295
    const-string v1, "keep_abi"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    .line 296
    const-string v1, "strip_deep_links"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->stripDeepLinks:Z

    .line 297
    const-string v1, "rewrite_authorities"

    invoke-virtual {p0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->rewriteOwnedAuthorities:Z

    .line 298
    const-string v1, "extra_collisions"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 299
    iget-object v6, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->extraCollisionPrefixes:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 300
    :cond_3
    const-string v1, "icon_tint"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconTintColor:I

    .line 301
    const-string v1, "icon_badge"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeText:Ljava/lang/String;

    .line 302
    const-string v1, "icon_badge_color"

    const v6, -0x83b201

    invoke-virtual {p0, v1, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeColor:I

    .line 304
    const-string v1, "icon_badge_shape"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeShape:I

    .line 306
    const-string v1, "custom_icon_path"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    .line 307
    const-string v1, "source_version_code"

    invoke-virtual {p0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourceVersionCode:J

    .line 308
    const-string v1, "delete_custom_icon"

    invoke-virtual {p0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->deleteCustomIconAfter:Z

    .line 309
    const-string v1, "patch_token"

    invoke-virtual {p0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->patchToken:Z

    .line 310
    const-string v1, "show_pull_toast"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->showPullToast:Z

    .line 311
    const-string v1, "target_client_id"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetClientId:Ljava/lang/String;

    .line 312
    const-string v1, "spoof_android_id"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofAndroidId:Z

    .line 313
    const-string v1, "spoof_seed"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSeed:Ljava/lang/String;

    .line 314
    const-string v1, "disable_audio"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAudioFocus:Z

    .line 315
    const-string v1, "disable_flag_secure"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableFlagSecure:Z

    .line 316
    const-string v1, "disable_ads"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAds:Z

    .line 317
    const-string v1, "spoof_installer"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofInstaller:Z

    .line 318
    const-string v1, "spoof_signature"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSignature:Z

    .line 319
    const-string v1, "turbo_sign"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->turboSignV2Only:Z

    .line 320
    const-string v1, "batch_key"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    .line 321
    const-string v1, "batch_is_last"

    invoke-virtual {p0, v1, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchIsLast:Z

    .line 322
    const-string v1, "merge_splits"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->mergeSplitsToUniversal:Z

    .line 323
    const-string v1, "estimated_hooks"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->estimatedHooks:I

    .line 324
    const-string v1, "has_pre_disc"

    invoke-virtual {p0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->hasPreDiscoveredAuth:Z

    .line 325
    const-string v1, "pre_zbn"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 326
    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredZbn:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 327
    :cond_4
    const-string v1, "pre_signin"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 328
    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredSignIn:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 329
    :cond_5
    const-string v1, "pre_contracts"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 330
    iget-object v1, v0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredContracts:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_6
    :goto_0
    return-object v0
.end method


# virtual methods
.method public toIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 3

    .line 227
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/service/PatchBuildService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 228
    const-string p1, "com.mahaan.tokensupport.ACTION_ENQUEUE_BUILD"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 229
    const-string p1, "job_id"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobId:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 230
    const-string p1, "job_seq"

    iget-wide v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->jobSeq:J

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 231
    const-string p1, "src_path"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->srcPath:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 232
    const-string p1, "split_paths"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->splitPaths:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 233
    const-string p1, "temp_cleanup_dir"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->tempCleanupDir:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 234
    const-string p1, "is_temp_src"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->isTempSrc:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 235
    const-string p1, "out_path"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->outPath:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 236
    const-string p1, "source_pkg"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourcePkg:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 237
    const-string p1, "target_pkg"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetPkg:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    const-string p1, "app_label"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->appLabel:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 239
    const-string p1, "version_name"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionName:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 240
    const-string p1, "version_code"

    iget v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->newVersionCode:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 241
    const-string p1, "inject_query_all"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->injectQueryAll:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 242
    const-string p1, "align_so"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->alignSoStored:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 243
    const-string p1, "keep_abi"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->keepOnlyAbi:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 244
    const-string p1, "strip_deep_links"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->stripDeepLinks:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 245
    const-string p1, "rewrite_authorities"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->rewriteOwnedAuthorities:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 246
    const-string p1, "extra_collisions"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->extraCollisionPrefixes:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 247
    const-string p1, "icon_tint"

    iget v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconTintColor:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 248
    const-string p1, "icon_badge"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeText:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 249
    const-string p1, "icon_badge_color"

    iget v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeColor:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 250
    const-string p1, "icon_badge_shape"

    iget v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->iconBadgeShape:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 251
    const-string p1, "custom_icon_path"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->customIconPath:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 252
    const-string p1, "source_version_code"

    iget-wide v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->sourceVersionCode:J

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 253
    const-string p1, "delete_custom_icon"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->deleteCustomIconAfter:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 254
    const-string p1, "patch_token"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->patchToken:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 255
    const-string p1, "show_pull_toast"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->showPullToast:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 256
    const-string p1, "target_client_id"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->targetClientId:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 257
    const-string p1, "spoof_android_id"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofAndroidId:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 258
    const-string p1, "spoof_seed"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSeed:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    const-string p1, "disable_audio"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAudioFocus:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 260
    const-string p1, "disable_flag_secure"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableFlagSecure:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 261
    const-string p1, "disable_ads"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->disableAds:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 262
    const-string p1, "spoof_installer"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofInstaller:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 263
    const-string p1, "spoof_signature"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->spoofSignature:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 264
    const-string p1, "turbo_sign"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->turboSignV2Only:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 265
    const-string p1, "batch_key"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchKey:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 266
    const-string p1, "batch_is_last"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->batchIsLast:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 267
    const-string p1, "merge_splits"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->mergeSplitsToUniversal:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 268
    const-string p1, "estimated_hooks"

    iget v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->estimatedHooks:I

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 269
    const-string p1, "has_pre_disc"

    iget-boolean v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->hasPreDiscoveredAuth:Z

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 270
    const-string p1, "pre_zbn"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredZbn:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 271
    const-string p1, "pre_signin"

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredSignIn:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 272
    const-string p1, "pre_contracts"

    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PatchBuildService$BuildJobSpec;->preDiscoveredContracts:Ljava/util/ArrayList;

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    return-object v0
.end method
