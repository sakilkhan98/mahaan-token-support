.class public final Lcom/mahaan/tokensupport/data/CloneRecipe;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public alignSoStored:Z

.field public arm64Only:Z

.field public createdMs:J

.field public disableAds:Z

.field public disableAudioFocus:Z

.field public disableFlagSecure:Z

.field public iconBadgeColor:I

.field public iconBadgeShape:I

.field public iconBadgeText:Ljava/lang/String;

.field public iconTintColor:I

.field public injectQueryAll:Z

.field public name:Ljava/lang/String;

.field public patchToken:Z

.field public rewriteCollisions:Z

.field public showPullToast:Z

.field public spoofAndroidId:Z

.field public spoofInstaller:Z

.field public spoofSignature:Z

.field public stripDeepLinks:Z

.field public turboSignV2Only:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    const/4 v1, 0x1

    .line 10
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    const/4 v2, 0x0

    .line 11
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    .line 12
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    .line 13
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 14
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 15
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    .line 16
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    .line 17
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    .line 18
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    .line 19
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    .line 20
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    .line 21
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    .line 22
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    .line 23
    iput v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    const v1, -0x83b201

    .line 24
    iput v1, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    .line 25
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    .line 26
    iput v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    .line 27
    iput-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    const-wide/16 v0, 0x0

    .line 28
    iput-wide v0, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/CloneRecipe;
    .locals 5

    .line 59
    new-instance v0, Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/CloneRecipe;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    .line 61
    :cond_0
    const-string v1, "name"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    .line 62
    const-string v1, "patchToken"

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    .line 63
    const-string v1, "showPullToast"

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    .line 64
    const-string v1, "injectQueryAll"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    .line 65
    const-string v1, "arm64Only"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 66
    const-string v1, "spoofAndroidId"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 67
    const-string v1, "disableAudioFocus"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    .line 68
    const-string v1, "disableFlagSecure"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    .line 69
    const-string v1, "disableAds"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    .line 70
    const-string v1, "alignSoStored"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    .line 71
    const-string v1, "spoofInstaller"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    .line 72
    const-string v1, "spoofSignature"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    .line 73
    const-string v1, "stripDeepLinks"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    .line 74
    const-string v1, "rewriteCollisions"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    .line 75
    const-string v1, "iconTintColor"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    .line 76
    const-string v1, "iconBadgeColor"

    const v3, -0x83b201

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    .line 77
    const-string v1, "iconBadgeText"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    .line 78
    const-string v1, "iconBadgeShape"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    .line 79
    const-string v1, "turboSignV2Only"

    invoke-virtual {p0, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    .line 80
    const-string v1, "createdMs"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    return-object v0
.end method


# virtual methods
.method public toJson()Lorg/json/JSONObject;
    .locals 4

    .line 31
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 33
    :try_start_0
    const-string v1, "name"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 34
    const-string v1, "patchToken"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 35
    const-string v1, "showPullToast"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->showPullToast:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 36
    const-string v1, "injectQueryAll"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->injectQueryAll:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 37
    const-string v1, "arm64Only"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 38
    const-string v1, "spoofAndroidId"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 39
    const-string v1, "disableAudioFocus"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 40
    const-string v1, "disableFlagSecure"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableFlagSecure:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 41
    const-string v1, "disableAds"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 42
    const-string v1, "alignSoStored"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->alignSoStored:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 43
    const-string v1, "spoofInstaller"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofInstaller:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 44
    const-string v1, "spoofSignature"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofSignature:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 45
    const-string v1, "stripDeepLinks"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 46
    const-string v1, "rewriteCollisions"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 47
    const-string v1, "iconTintColor"

    iget v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconTintColor:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 48
    const-string v1, "iconBadgeColor"

    iget v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeColor:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 49
    const-string v1, "iconBadgeText"

    iget-object v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeText:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 50
    const-string v1, "iconBadgeShape"

    iget v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->iconBadgeShape:I

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 51
    const-string v1, "turboSignV2Only"

    iget-boolean v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->turboSignV2Only:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 52
    const-string v1, "createdMs"

    iget-wide v2, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method
