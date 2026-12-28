.class Lcom/mahaan/hook/x/a$42;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->tryUnlock(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$attTv:Landroid/widget/TextView;

.field final synthetic val$cfgPos:Ljava/lang/String;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$errTv:Landroid/widget/TextView;

.field final synthetic val$et:Landroid/widget/EditText;

.field final synthetic val$inputRow:Landroid/view/View;

.field final synthetic val$lockSeconds:I

.field final synthetic val$maxAttempts:I

.field final synthetic val$spinner:Landroid/widget/ProgressBar;

.field final synthetic val$successToast:Ljava/lang/String;

.field final synthetic val$unlockBtn:Landroid/widget/TextView;

.field final synthetic val$upper:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;IILandroid/widget/TextView;Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2081
    iput-object p1, p0, Lcom/mahaan/hook/x/a$42;->val$upper:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$42;->val$spinner:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/mahaan/hook/x/a$42;->val$cfgPos:Ljava/lang/String;

    iput-object p5, p0, Lcom/mahaan/hook/x/a$42;->val$errTv:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/mahaan/hook/x/a$42;->val$inputRow:Landroid/view/View;

    iput p7, p0, Lcom/mahaan/hook/x/a$42;->val$maxAttempts:I

    iput p8, p0, Lcom/mahaan/hook/x/a$42;->val$lockSeconds:I

    iput-object p9, p0, Lcom/mahaan/hook/x/a$42;->val$attTv:Landroid/widget/TextView;

    iput-object p10, p0, Lcom/mahaan/hook/x/a$42;->val$et:Landroid/widget/EditText;

    iput-object p11, p0, Lcom/mahaan/hook/x/a$42;->val$a:Landroid/app/Activity;

    iput-object p12, p0, Lcom/mahaan/hook/x/a$42;->val$d:Landroid/app/Dialog;

    iput-object p13, p0, Lcom/mahaan/hook/x/a$42;->val$successToast:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    .line 2083
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42;->val$upper:Ljava/lang/String;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->fetchKeyBlocking(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;

    move-result-object v0

    if-nez v0, :cond_14

    .line 2086
    sget-boolean v1, Lcom/mahaan/hook/x/a;->keyLookupNetFail:Z

    if-eqz v1, :cond_10

    const-string v1, "net"

    goto/16 :goto_151

    :cond_10
    const-string v1, "wrong"

    goto/16 :goto_151

    :cond_14
    const/4 v1, 0x1

    .line 2088
    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->validateKey(Lcom/mahaan/hook/x/a$FoundKey;Z)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_150

    .line 2090
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 2091
    iget-object v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v6, "type"

    const-string v7, "full"

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "trial"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    .line 2092
    iget-object v6, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-static {v6}, Lcom/mahaan/hook/x/a;->keyBindsDevice(Lorg/json/JSONObject;)Z

    move-result v6

    .line 2093
    const-string v7, "bindfail"

    const-string v8, "deviceId"

    const-string v9, "activatedAt"

    const-wide/16 v10, 0x0

    if-eqz v5, :cond_d3

    .line 2095
    iget-boolean v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    if-eqz v5, :cond_49

    iget-wide v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    cmp-long v12, v5, v10

    if-gtz v12, :cond_150

    .line 2097
    :cond_49
    :try_start_49
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 2098
    invoke-virtual {v2, v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 2099
    const-string v5, "key"

    iget-object v6, v0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2100
    sget-object v5, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2101
    const-string v5, "model"

    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2102
    const-string v5, "at"

    invoke-virtual {v2, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 2103
    const-string v5, "PUT"

    iget-object v6, v0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-static {v6}, Lcom/mahaan/hook/x/a;->trialRecordUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v8, 0x1f40

    invoke-static {v5, v6, v2, v8}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_83

    .line 2105
    iput-wide v3, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    .line 2106
    iput-boolean v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z
    :try_end_81
    .catchall {:try_start_49 .. :try_end_81} :catchall_82

    goto :goto_83

    :catchall_82
    nop

    .line 2110
    :cond_83
    :goto_83
    iget-boolean v2, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    if-nez v2, :cond_c6

    const/4 v2, 0x0

    :goto_88
    const/4 v3, 0x2

    if-ge v2, v3, :cond_c6

    .line 2112
    iget-boolean v3, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    if-nez v3, :cond_c6

    .line 2114
    :try_start_8f
    const-string v3, "GET"

    iget-object v4, v0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-static {v4}, Lcom/mahaan/hook/x/a;->trialRecordUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x1b58

    invoke-static {v3, v4, v5, v6}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c3

    .line 2116
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 2117
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_c3

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c3

    .line 2118
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v5, v3, v10

    if-lez v5, :cond_c3

    .line 2119
    iput-wide v3, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    iput-boolean v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z
    :try_end_c3
    .catchall {:try_start_8f .. :try_end_c3} :catchall_c3

    :catchall_c3
    :cond_c3
    add-int/lit8 v2, v2, 0x1

    goto :goto_88

    .line 2126
    :cond_c6
    iget-boolean v2, v0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    if-nez v2, :cond_cd

    :cond_ca
    move-object v1, v7

    goto/16 :goto_151

    .line 2127
    :cond_cd
    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->validateKey(Lcom/mahaan/hook/x/a$FoundKey;Z)Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_151

    :cond_d3
    if-eqz v6, :cond_150

    .line 2129
    iget-object v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v6, ""

    invoke-virtual {v5, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_150

    .line 2131
    iget-object v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v5, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v12

    cmp-long v5, v12, v10

    if-lez v5, :cond_f3

    iget-object v3, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v3, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 2132
    :cond_f3
    iget-object v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-static {v5, v3, v4, v1}, Lcom/mahaan/hook/x/a;->bindKeyBlockingSync(Ljava/lang/String;JZ)Z

    move-result v1

    .line 2133
    iget-object v5, v0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-static {v5}, Lcom/mahaan/hook/x/a;->fetchKeyBlocking(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;

    move-result-object v5

    if-nez v5, :cond_102

    goto :goto_108

    .line 2134
    :cond_102
    iget-object v12, v5, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v12, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2135
    :goto_108
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_12d

    sget-object v12, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_12d

    .line 2136
    :try_start_116
    iget-object v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    sget-object v5, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v1, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v1, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v1, v5, v10

    if-gtz v1, :cond_150

    iget-object v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v1, v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_12c
    .catchall {:try_start_116 .. :try_end_12c} :catchall_150

    goto :goto_150

    .line 2137
    :cond_12d
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_136

    .line 2138
    const-string v1, "deviceLocked"

    goto :goto_151

    :cond_136
    if-eqz v1, :cond_ca

    if-nez v5, :cond_ca

    .line 2141
    :try_start_13a
    iget-object v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    sget-object v5, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v1, v8, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v1, v9, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v1, v5, v10

    if-gtz v1, :cond_150

    iget-object v1, v0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v1, v9, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_150
    .catchall {:try_start_13a .. :try_end_150} :catchall_150

    :catchall_150
    :cond_150
    :goto_150
    move-object v1, v2

    .line 2150
    :goto_151
    sget-object v2, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v3, Lcom/mahaan/hook/x/a$42$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/mahaan/hook/x/a$42$1;-><init>(Lcom/mahaan/hook/x/a$42;Ljava/lang/String;Lcom/mahaan/hook/x/a$FoundKey;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
