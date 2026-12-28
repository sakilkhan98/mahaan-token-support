.class Lcom/mahaan/hook/x/a$16$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$16;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/hook/x/a$16;

.field final synthetic val$f:Lcom/mahaan/hook/x/a$FoundKey;

.field final synthetic val$netFail:Z


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$16;Lcom/mahaan/hook/x/a$FoundKey;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 820
    iput-object p1, p0, Lcom/mahaan/hook/x/a$16$1;->this$0:Lcom/mahaan/hook/x/a$16;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iput-boolean p3, p0, Lcom/mahaan/hook/x/a$16$1;->val$netFail:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 822
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_d8

    .line 823
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_d8

    .line 824
    :cond_e
    invoke-static {}, Lcom/mahaan/hook/x/a;->loginRequired()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_29

    .line 825
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-static {v0, v2}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 826
    :cond_1f
    invoke-static {}, Lcom/mahaan/hook/x/a;->releaseStarting()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->maybeWelcome(Landroid/app/Activity;)V

    return-void

    .line 829
    :cond_29
    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_aa

    .line 830
    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v6, "type"

    const-string v7, "full"

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v6, "trial"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4f

    .line 831
    iget-object v6, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iget-boolean v6, v6, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    if-nez v6, :cond_4f

    .line 833
    invoke-static {}, Lcom/mahaan/hook/x/a;->clearSession()V

    .line 834
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V

    return-void

    .line 837
    :cond_4f
    iget-object v6, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    invoke-static {v6, v3}, Lcom/mahaan/hook/x/a;->validateKey(Lcom/mahaan/hook/x/a$FoundKey;Z)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_aa

    if-nez v1, :cond_a1

    .line 838
    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/mahaan/hook/x/a;->keyBindsDevice(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_a1

    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v3, "deviceId"

    const-string v6, ""

    invoke-virtual {v1, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_a1

    .line 839
    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v3, "activatedAt"

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v1, v6, v4

    if-lez v1, :cond_8c

    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v1, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    goto :goto_90

    :cond_8c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 840
    :goto_90
    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    .line 841
    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/mahaan/hook/x/a$16$1$1;

    invoke-direct {v6, p0, v1, v3, v4}, Lcom/mahaan/hook/x/a$16$1$1;-><init>(Lcom/mahaan/hook/x/a$16$1;Ljava/lang/String;J)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 843
    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    .line 846
    :cond_a1
    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    invoke-static {v1}, Lcom/mahaan/hook/x/a;->saveSession(Lcom/mahaan/hook/x/a$FoundKey;)V

    .line 847
    invoke-static {v0, v2}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 851
    :cond_aa
    iget-object v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$f:Lcom/mahaan/hook/x/a$FoundKey;

    if-nez v1, :cond_d2

    iget-boolean v1, p0, Lcom/mahaan/hook/x/a$16$1;->val$netFail:Z

    if-eqz v1, :cond_d2

    .line 853
    sget-object v1, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v2, "session_expiresAt"

    invoke-interface {v1, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 854
    const-string v6, "allowOfflineGrace"

    invoke-static {v6, v3}, Lcom/mahaan/hook/x/a;->feat(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_d2

    cmp-long v6, v1, v4

    if-eqz v6, :cond_ce

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v6, v1, v4

    if-lez v6, :cond_d2

    .line 855
    :cond_ce
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 859
    :cond_d2
    invoke-static {}, Lcom/mahaan/hook/x/a;->clearSession()V

    .line 860
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V

    :cond_d8
    :goto_d8
    return-void
.end method
