.class public final Lcom/mahaan/tokensupport/data/PatchProfile;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public appLabel:Ljava/lang/String;

.field public cloneMode:Z

.field public iconBadgeColor:I

.field public iconBadgeShape:I

.field public iconBadgeText:Ljava/lang/String;

.field public iconTintColor:I

.field public mergeSplitsToUniversal:Z

.field public final recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

.field public sourcePkg:Ljava/lang/String;

.field public targetClientId:Ljava/lang/String;

.field public targetPkg:Ljava/lang/String;

.field public updatedMs:J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    const/4 v1, 0x0

    .line 11
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->cloneMode:Z

    .line 12
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    .line 13
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->appLabel:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    .line 15
    iput v1, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconTintColor:I

    const v2, -0x83b201

    .line 16
    iput v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeColor:I

    .line 17
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeText:Ljava/lang/String;

    .line 18
    iput v1, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeShape:I

    .line 19
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->mergeSplitsToUniversal:Z

    .line 20
    new-instance v0, Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/CloneRecipe;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    const-wide/16 v0, 0x0

    .line 21
    iput-wide v0, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->updatedMs:J

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/PatchProfile;
    .locals 5

    .line 44
    new-instance v0, Lcom/mahaan/tokensupport/data/PatchProfile;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/PatchProfile;-><init>()V

    if-nez p0, :cond_0

    goto/16 :goto_0

    .line 46
    :cond_0
    const-string v1, "sourcePkg"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    .line 47
    const-string v1, "cloneMode"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->cloneMode:Z

    .line 48
    const-string v1, "targetPkg"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    .line 49
    const-string v1, "appLabel"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->appLabel:Ljava/lang/String;

    .line 50
    const-string v1, "targetClientId"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    .line 51
    const-string v1, "iconTintColor"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconTintColor:I

    .line 52
    const-string v1, "iconBadgeColor"

    const v4, -0x83b201

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeColor:I

    .line 53
    const-string v1, "iconBadgeText"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeText:Ljava/lang/String;

    .line 54
    const-string v1, "iconBadgeShape"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeShape:I

    .line 55
    const-string v1, "mergeSplitsToUniversal"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->mergeSplitsToUniversal:Z

    .line 56
    const-string v1, "updatedMs"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->updatedMs:J

    .line 57
    const-string v1, "recipe"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 59
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/CloneRecipe;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/CloneRecipe;

    move-result-object p0

    .line 60
    iget-object v1, v0, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    iput-object v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    .line 61
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    .line 62
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    .line 63
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    .line 64
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 65
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 66
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    .line 67
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    .line 68
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    .line 69
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    .line 70
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    .line 71
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    .line 72
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    .line 73
    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    iput-boolean v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    .line 74
    iget v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    iput v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    .line 75
    iget v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    iput v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    .line 76
    iget-object v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    iput-object v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    .line 77
    iget v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    iput v2, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    .line 78
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    iput-boolean p0, v1, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    :cond_1
    :goto_0
    return-object v0
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 4

    .line 24
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 26
    :try_start_0
    const-string v1, "sourcePkg"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 27
    const-string v1, "cloneMode"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->cloneMode:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 28
    const-string v1, "targetPkg"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetPkg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 29
    const-string v1, "appLabel"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->appLabel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    const-string v1, "targetClientId"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->targetClientId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 31
    const-string v1, "iconTintColor"

    iget v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconTintColor:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 32
    const-string v1, "iconBadgeColor"

    iget v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeColor:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 33
    const-string v1, "iconBadgeText"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeText:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 34
    const-string v1, "iconBadgeShape"

    iget v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->iconBadgeShape:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 35
    const-string v1, "mergeSplitsToUniversal"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->mergeSplitsToUniversal:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 36
    const-string v1, "recipe"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->recipe:Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/data/CloneRecipe;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 37
    const-string v1, "updatedMs"

    iget-wide v2, p0, Lcom/mahaan/tokensupport/data/PatchProfile;->updatedMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method
