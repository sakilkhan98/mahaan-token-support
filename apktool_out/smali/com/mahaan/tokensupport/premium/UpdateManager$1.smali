.class Lcom/mahaan/tokensupport/premium/UpdateManager$1;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager;->check(Landroid/content/Context;Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;

.field final synthetic val$current:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 188
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1;->val$current:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 16

    .line 191
    const-string v0, ""

    new-instance v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;-><init>()V

    .line 192
    nop

    .line 194
    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_a
    const-string v4, "https://api.github.com/repos/sakilkhan98/mahaan-token-support/releases/latest"

    const-string v5, "application/vnd.github+json"

    # invokes: Lcom/mahaan/tokensupport/premium/UpdateManager;->openFollow(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v3

    .line 195
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 196
    const/16 v5, 0x194

    if-ne v4, v5, :cond_1e

    .line 197
    iput-boolean v2, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->noRelease:Z

    goto/16 :goto_dc

    .line 198
    :cond_1e
    const/16 v5, 0xc8

    if-ne v4, v5, :cond_df

    .line 201
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    # invokes: Lcom/mahaan/tokensupport/premium/UpdateManager;->readAll(Ljava/io/InputStream;)Ljava/lang/String;
    invoke-static {v4}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$100(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    .line 202
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 203
    const-string v4, "tag_name"

    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    .line 204
    const-string v4, "body"

    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->notes:Ljava/lang/String;

    .line 205
    const-string v4, "html_url"

    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->htmlUrl:Ljava/lang/String;

    .line 206
    const-string v4, "assets"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 207
    const/4 v5, 0x0

    if-eqz v4, :cond_bf

    .line 208
    nop

    .line 209
    move-object v7, v0

    move v6, v5

    :goto_53
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v6, v8, :cond_b5

    .line 210
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 211
    const-string v9, "name"

    invoke-virtual {v8, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 212
    const-string v10, "browser_download_url"

    invoke-virtual {v8, v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 213
    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v9, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    .line 214
    const-string v11, ".apk"

    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_b2

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_b2

    .line 215
    const-string v11, "tokensupport"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11
    :try_end_83
    .catchall {:try_start_a .. :try_end_83} :catchall_f8

    const-wide/16 v12, 0x0

    const-string v14, "size"

    if-nez v11, :cond_a9

    :try_start_89
    const-string v11, "gmailclone"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_a9

    const-string v11, "mahaan"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_9a

    goto :goto_a9

    .line 220
    :cond_9a
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_b2

    .line 221
    nop

    .line 222
    invoke-virtual {v8, v14, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v7

    iput-wide v7, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkSize:J

    move-object v7, v10

    goto :goto_b2

    .line 216
    :cond_a9
    :goto_a9
    iput-object v10, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    .line 217
    invoke-virtual {v8, v14, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkSize:J

    .line 218
    goto :goto_b5

    .line 209
    :cond_b2
    :goto_b2
    add-int/lit8 v6, v6, 0x1

    goto :goto_53

    .line 226
    :cond_b5
    :goto_b5
    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_bf

    .line 227
    iput-object v7, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    .line 230
    :cond_bf
    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_da

    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_da

    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    iget-object v4, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$1;->val$current:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/mahaan/tokensupport/premium/UpdateManager;->isNewer(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_da

    move v5, v2

    :cond_da
    iput-boolean v5, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->available:Z

    .line 236
    :goto_dc
    if-eqz v3, :cond_10a

    .line 237
    goto :goto_107

    .line 199
    :cond_df
    new-instance v0, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "GitHub HTTP "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f8
    .catchall {:try_start_89 .. :try_end_f8} :catchall_f8

    .line 232
    :catchall_f8
    move-exception v0

    .line 233
    :try_start_f9
    iput-boolean v2, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->error:Z

    .line 234
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->errorMessage:Ljava/lang/String;
    :try_end_105
    .catchall {:try_start_f9 .. :try_end_105} :catchall_117

    .line 236
    if-eqz v3, :cond_10a

    .line 237
    :goto_107
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 240
    :cond_10a
    # getter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;

    invoke-direct {v2, p0, v1}, Lcom/mahaan/tokensupport/premium/UpdateManager$1$1;-><init>(Lcom/mahaan/tokensupport/premium/UpdateManager$1;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 251
    return-void

    .line 236
    :catchall_117
    move-exception v0

    if-eqz v3, :cond_11d

    .line 237
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 239
    :cond_11d
    throw v0
.end method
