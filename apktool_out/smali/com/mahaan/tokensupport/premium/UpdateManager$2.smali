.class Lcom/mahaan/tokensupport/premium/UpdateManager$2;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager;->downloadAndInstall(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

.field final synthetic val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;Landroid/app/Activity;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 276
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    iput-object p3, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    iput-object p4, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 19

    .line 279
    move-object/from16 v1, p0

    .line 280
    nop

    .line 281
    nop

    .line 282
    nop

    .line 283
    nop

    .line 285
    :try_start_6
    new-instance v0, Ljava/io/File;

    iget-object v2, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$app:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "updates"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 286
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_28

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_28

    .line 287
    :cond_20
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Cannot create update folder"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 289
    :cond_28
    :goto_28
    new-instance v8, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mahaan-update-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    iget-object v3, v3, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    # invokes: Lcom/mahaan/tokensupport/premium/UpdateManager;->safeName(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v3}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$300(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 290
    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    const-string v2, "application/octet-stream"

    # invokes: Lcom/mahaan/tokensupport/premium/UpdateManager;->openFollow(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$000(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v9
    :try_end_58
    .catchall {:try_start_6 .. :try_end_58} :catchall_105

    .line 291
    :try_start_58
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 292
    const/16 v2, 0xc8

    if-ne v0, v2, :cond_ea

    .line 295
    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    iget-wide v2, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkSize:J

    const-wide/16 v10, 0x0

    cmp-long v0, v2, v10

    if-lez v0, :cond_6f

    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$info:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    iget-wide v2, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkSize:J

    goto :goto_73

    :cond_6f
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2

    :goto_73
    move-wide v5, v2

    .line 296
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12
    :try_end_78
    .catchall {:try_start_58 .. :try_end_78} :catchall_103

    .line 297
    :try_start_78
    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7d
    .catchall {:try_start_78 .. :try_end_7d} :catchall_e8

    .line 298
    const/16 v0, 0x4000

    :try_start_7f
    new-array v14, v0, [B

    .line 299
    nop

    .line 300
    const/4 v15, -0x1

    move-wide v2, v10

    move v0, v15

    .line 302
    :goto_85
    invoke-virtual {v12, v14}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_ba

    .line 303
    const/4 v7, 0x0

    invoke-virtual {v13, v14, v7, v4}, Ljava/io/FileOutputStream;->write([BII)V

    .line 304
    move-wide/from16 v16, v10

    int-to-long v10, v4

    add-long v3, v2, v10

    .line 305
    cmp-long v2, v5, v16

    if-lez v2, :cond_9e

    const-wide/16 v10, 0x64

    mul-long/2addr v10, v3

    div-long/2addr v10, v5

    long-to-int v2, v10

    goto :goto_9f

    :cond_9e
    move v2, v15

    .line 306
    :goto_9f
    if-eq v2, v0, :cond_b6

    .line 307
    nop

    .line 308
    iget-object v0, v1, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    if-eqz v0, :cond_b5

    .line 309
    nop

    .line 310
    nop

    .line 311
    nop

    .line 312
    # getter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$200()Landroid/os/Handler;

    move-result-object v7

    new-instance v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/UpdateManager$2$1;-><init>(Lcom/mahaan/tokensupport/premium/UpdateManager$2;IJJ)V

    invoke-virtual {v7, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 323
    :cond_b5
    move v0, v2

    :cond_b6
    move-wide v2, v3

    move-wide/from16 v10, v16

    goto :goto_85

    .line 324
    :cond_ba
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->flush()V

    .line 325
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v2
    :try_end_c1
    .catchall {:try_start_7f .. :try_end_c1} :catchall_e6

    const-wide/16 v4, 0x2710

    cmp-long v0, v2, v4

    if-ltz v0, :cond_de

    .line 333
    nop

    .line 334
    :try_start_c8
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_cb
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_cc

    .line 337
    goto :goto_cd

    .line 336
    :catchall_cc
    move-exception v0

    .line 339
    :goto_cd
    if-eqz v12, :cond_d5

    .line 340
    :try_start_cf
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_d2
    .catchall {:try_start_cf .. :try_end_d2} :catchall_d3

    goto :goto_d5

    .line 342
    :catchall_d3
    move-exception v0

    goto :goto_d6

    .line 343
    :cond_d5
    :goto_d5
    nop

    .line 344
    :goto_d6
    if-eqz v9, :cond_db

    .line 345
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 348
    :cond_db
    move-object v7, v8

    const/4 v2, 0x0

    goto :goto_12a

    .line 326
    :cond_de
    :try_start_de
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Downloaded APK is invalid"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e6
    .catchall {:try_start_de .. :try_end_e6} :catchall_e6

    .line 328
    :catchall_e6
    move-exception v0

    goto :goto_109

    :catchall_e8
    move-exception v0

    goto :goto_108

    .line 293
    :cond_ea
    :try_start_ea
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Download HTTP "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_103
    .catchall {:try_start_ea .. :try_end_103} :catchall_103

    .line 328
    :catchall_103
    move-exception v0

    goto :goto_107

    :catchall_105
    move-exception v0

    const/4 v9, 0x0

    :goto_107
    const/4 v12, 0x0

    :goto_108
    const/4 v13, 0x0

    .line 329
    :goto_109
    :try_start_109
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2
    :try_end_111
    .catchall {:try_start_109 .. :try_end_111} :catchall_138

    .line 330
    nop

    .line 333
    if-eqz v13, :cond_11a

    .line 334
    :try_start_114
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_117
    .catchall {:try_start_114 .. :try_end_117} :catchall_118

    goto :goto_11a

    .line 336
    :catchall_118
    move-exception v0

    goto :goto_11b

    .line 337
    :cond_11a
    :goto_11a
    nop

    .line 339
    :goto_11b
    if-eqz v12, :cond_123

    .line 340
    :try_start_11d
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_120
    .catchall {:try_start_11d .. :try_end_120} :catchall_121

    goto :goto_123

    .line 342
    :catchall_121
    move-exception v0

    goto :goto_124

    .line 343
    :cond_123
    :goto_123
    nop

    .line 344
    :goto_124
    if-eqz v9, :cond_129

    .line 345
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 348
    :cond_129
    const/4 v7, 0x0

    .line 349
    :goto_12a
    nop

    .line 350
    # getter for: Lcom/mahaan/tokensupport/premium/UpdateManager;->MAIN:Landroid/os/Handler;
    invoke-static {}, Lcom/mahaan/tokensupport/premium/UpdateManager;->access$200()Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;

    invoke-direct {v3, v1, v2, v7}, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;-><init>(Lcom/mahaan/tokensupport/premium/UpdateManager$2;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 372
    return-void

    .line 332
    :catchall_138
    move-exception v0

    move-object v2, v0

    .line 333
    if-eqz v13, :cond_142

    .line 334
    :try_start_13c
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_13f
    .catchall {:try_start_13c .. :try_end_13f} :catchall_140

    goto :goto_142

    .line 336
    :catchall_140
    move-exception v0

    goto :goto_143

    .line 337
    :cond_142
    :goto_142
    nop

    .line 339
    :goto_143
    if-eqz v12, :cond_14b

    .line 340
    :try_start_145
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_148
    .catchall {:try_start_145 .. :try_end_148} :catchall_149

    goto :goto_14b

    .line 342
    :catchall_149
    move-exception v0

    goto :goto_14c

    .line 343
    :cond_14b
    :goto_14b
    nop

    .line 344
    :goto_14c
    if-eqz v9, :cond_151

    .line 345
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 347
    :cond_151
    throw v2
.end method
