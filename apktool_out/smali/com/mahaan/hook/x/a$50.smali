.class Lcom/mahaan/hook/x/a$50;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->streamRunnable(Ljava/lang/String;Z)Ljava/lang/Runnable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isKey:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2554
    iput-object p1, p0, Lcom/mahaan/hook/x/a$50;->val$url:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/mahaan/hook/x/a$50;->val$isKey:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 2556
    :cond_0
    :goto_0
    sget-boolean v0, Lcom/mahaan/hook/x/a;->syncActive:Z

    if-eqz v0, :cond_129

    const-wide/16 v0, 0x7d0

    const/4 v2, 0x0

    .line 2559
    :try_start_7
    new-instance v3, Ljava/net/URL;

    iget-object v4, p0, Lcom/mahaan/hook/x/a$50;->val$url:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_103

    const/16 v4, 0x2710

    .line 2560
    :try_start_16
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/4 v4, 0x0

    .line 2561
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 2562
    const-string v5, "GET"

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 2563
    const-string v5, "Accept"

    const-string v6, "text/event-stream"

    invoke-virtual {v3, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2564
    const-string v5, "User-Agent"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/mahaan/hook/x/a;->P_UA:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 2565
    iget-boolean v5, p0, Lcom/mahaan/hook/x/a$50;->val$isKey:Z

    if-eqz v5, :cond_4a

    sput-object v3, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    goto :goto_4c

    :cond_4a
    sput-object v3, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    .line 2566
    :goto_4c
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5
    :try_end_50
    .catchall {:try_start_16 .. :try_end_50} :catchall_101

    const/16 v6, 0xc8

    if-eq v5, v6, :cond_73

    .line 2567
    :try_start_54
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_57

    .line 2568
    :catchall_57
    :try_start_57
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_101

    if-eqz v3, :cond_61

    .line 2595
    :try_start_5c
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5f
    .catchall {:try_start_5c .. :try_end_5f} :catchall_60

    goto :goto_61

    :catchall_60
    nop

    .line 2596
    :cond_61
    :goto_61
    iget-boolean v0, p0, Lcom/mahaan/hook/x/a$50;->val$isKey:Z

    if-eqz v0, :cond_6c

    sget-object v0, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    if-ne v0, v3, :cond_0

    sput-object v2, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    goto :goto_0

    .line 2597
    :cond_6c
    sget-object v0, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    if-ne v0, v3, :cond_0

    sput-object v2, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    goto :goto_0

    .line 2571
    :cond_73
    :try_start_73
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    const-string v8, "UTF-8"

    invoke-direct {v6, v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2573
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    :goto_88
    move-object v7, v2

    .line 2575
    :cond_89
    :goto_89
    sget-boolean v8, Lcom/mahaan/hook/x/a;->syncActive:Z

    if-eqz v8, :cond_ec

    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_ec

    .line 2576
    const-string v9, "event:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a5

    const/4 v7, 0x6

    .line 2577
    invoke-virtual {v8, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    goto :goto_89

    .line 2578
    :cond_a5
    const-string v9, "data:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_ba

    const/4 v9, 0x5

    .line 2579
    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_89

    .line 2580
    :cond_ba
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_89

    .line 2581
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_e8

    if-eqz v7, :cond_e8

    const-string v8, "put"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d8

    const-string v8, "patch"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_e8

    .line 2582
    :cond_d8
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2584
    iget-boolean v9, p0, Lcom/mahaan/hook/x/a$50;->val$isKey:Z

    .line 2585
    sget-object v10, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v11, Lcom/mahaan/hook/x/a$50$1;

    invoke-direct {v11, p0, v7, v8, v9}, Lcom/mahaan/hook/x/a$50$1;-><init>(Lcom/mahaan/hook/x/a$50;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v10, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2590
    :cond_e8
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_eb
    .catchall {:try_start_73 .. :try_end_eb} :catchall_101

    goto :goto_88

    :cond_ec
    if-eqz v3, :cond_f3

    .line 2595
    :try_start_ee
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_f1
    .catchall {:try_start_ee .. :try_end_f1} :catchall_f2

    goto :goto_f3

    :catchall_f2
    nop

    .line 2596
    :cond_f3
    :goto_f3
    iget-boolean v4, p0, Lcom/mahaan/hook/x/a$50;->val$isKey:Z

    if-eqz v4, :cond_fc

    sget-object v4, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    if-ne v4, v3, :cond_11d

    goto :goto_114

    .line 2597
    :cond_fc
    sget-object v4, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    if-ne v4, v3, :cond_11d

    goto :goto_11b

    :catchall_101
    nop

    goto :goto_105

    :catchall_103
    nop

    move-object v3, v2

    :goto_105
    if-eqz v3, :cond_10c

    .line 2595
    :try_start_107
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_10a
    .catchall {:try_start_107 .. :try_end_10a} :catchall_10b

    goto :goto_10c

    :catchall_10b
    nop

    .line 2596
    :cond_10c
    :goto_10c
    iget-boolean v4, p0, Lcom/mahaan/hook/x/a$50;->val$isKey:Z

    if-eqz v4, :cond_117

    sget-object v4, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    if-ne v4, v3, :cond_11d

    :goto_114
    sput-object v2, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    goto :goto_11d

    .line 2597
    :cond_117
    sget-object v4, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    if-ne v4, v3, :cond_11d

    :goto_11b
    sput-object v2, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    .line 2599
    :cond_11d
    :goto_11d
    sget-boolean v2, Lcom/mahaan/hook/x/a;->syncActive:Z

    if-eqz v2, :cond_0

    .line 2600
    :try_start_121
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_124
    .catchall {:try_start_121 .. :try_end_124} :catchall_126

    goto/16 :goto_0

    :catchall_126
    nop

    goto/16 :goto_0

    :cond_129
    return-void
.end method
