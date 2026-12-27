.class public Lcom/mahaan/tokensupport/TokenServerService;
.super Landroid/app/Service;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;
    }
.end annotation


# static fields
.field public static final ACTION_NEXT_ACCOUNT:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_TILE_NEXT"

.field public static final ACTION_REFRESH_NOTIFICATION:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_REFRESH_NOTIF"

.field public static final ACTION_START:Ljava/lang/String; = "com.mahaan.tokensupport.SERVER_START"

.field public static final ACTION_STOP:Ljava/lang/String; = "com.mahaan.tokensupport.SERVER_STOP"

.field public static final CHANNEL_ID:Ljava/lang/String; = "capture"

.field public static final EXTRA_KEEP_ALIVE:Ljava/lang/String; = "keep_alive"

.field private static final MAX_BODY_BYTES:I = 0x40000

.field private static final MAX_HEADER_BYTES:I = 0x8000

.field private static final NOTIF_ID:I = 0x1

.field public static final PORT:I = 0xa8cd

.field private static volatile isListening:Z = false


# instance fields
.field private acceptThread:Ljava/lang/Thread;

.field private clientPool:Ljava/util/concurrent/ExecutorService;

.field private volatile keepAlive:Z

.field private final mainHandler:Landroid/os/Handler;

.field private volatile running:Z

.field private serverSocket:Ljava/net/ServerSocket;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->running:Z

    .line 58
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    return-void
.end method

.method public static synthetic access$000(Lcom/mahaan/tokensupport/TokenServerService;)Z
    .locals 0

    .line 41
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/TokenServerService;->running:Z

    return p0
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/TokenServerService;)Ljava/net/ServerSocket;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenServerService;->serverSocket:Ljava/net/ServerSocket;

    return-object p0
.end method

.method public static synthetic access$200(Lcom/mahaan/tokensupport/TokenServerService;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenServerService;->clientPool:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method public static synthetic access$300(Lcom/mahaan/tokensupport/TokenServerService;Ljava/net/Socket;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->handleClient(Ljava/net/Socket;)V

    return-void
.end method

.method public static synthetic access$400(Lcom/mahaan/tokensupport/TokenServerService;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->stopServerAndService(Ljava/lang/String;)V

    return-void
.end method

.method private broadcastCaptureError(Ljava/lang/String;)V
    .locals 3

    .line 394
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_TOKEN_CAPTURED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 395
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 396
    const-string v1, "ok"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 397
    const-string v1, "error"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 398
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private broadcastCaptured(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;J)V
    .locals 3

    .line 385
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_TOKEN_CAPTURED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 386
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 387
    const-string v1, "ok"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 388
    const-string v1, "email"

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 389
    const-string p1, "seq"

    invoke-virtual {v0, p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 390
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private broadcastState(ZLjava/lang/String;)V
    .locals 2

    .line 402
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mahaan.tokensupport.ACTION_SERVER_STATE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 403
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 404
    const-string v1, "active"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 405
    const-string p1, "message"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 406
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private buildActiveSummary(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 183
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p0

    if-nez p0, :cond_0

    return-object p1

    .line 185
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 186
    sget-boolean p1, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    if-eqz p1, :cond_1

    const-string p1, " \u00b7 :43213 ready"

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static buildCaptureHtml()Ljava/lang/String;
    .locals 1

    .line 527
    const-string v0, "<!doctype html><html><head><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width,initial-scale=1\"><title>Mahaan Token Support</title><style>:root{--bg:#F5F2FA;--card:#fff;--fg:#1B1335;--sub:#6B6B7B;--bd:#E2DBF3;}@media(prefers-color-scheme:dark){:root{--bg:#0E0B1A;--card:#19142B;--fg:#F3EFFD;--sub:#A9A0C4;--bd:#2C2347;}}body{margin:0;background:var(--bg);font-family:system-ui,-apple-system,sans-serif;color:var(--fg);padding:20px;}.card{max-width:460px;margin:28px auto;background:var(--card);border:1px solid var(--bd);border-radius:18px;overflow:hidden;box-shadow:0 8px 24px rgba(42,20,144,.16);}.hdr{background:linear-gradient(135deg,#2A1490,#7C4DFF);color:#fff;padding:20px;}.hdr h2{margin:0;font-size:20px;}.hdr p{margin:4px 0 0;font-size:12px;color:#E0D7FF;}.body{padding:18px 20px;}#status{font-size:15px;font-weight:700;margin-bottom:6px;}#detail{font-size:13px;color:var(--sub);word-break:break-word;margin-bottom:16px;}.btn{display:block;text-align:center;background:#7C4DFF;color:#fff;text-decoration:none;font-weight:700;padding:12px 16px;border-radius:14px;font-size:14px;border:none;width:100%;box-sizing:border-box;cursor:pointer;}.btn2{display:none;margin-top:10px;background:transparent;color:#7C4DFF;border:1px solid var(--bd);}</style></head><body><div class=\"card\"><div class=\"hdr\"><h2>Mahaan Token Support</h2><p>No-Shizuku OAuth Capture</p></div><div class=\"body\"><div id=\"status\">Capturing Google sign-in...</div><div id=\"detail\">Please wait a moment.</div><a class=\"btn\" id=\"ret\" href=\"mahaantoken://captured\">Return to Mahaan Token Support</a><button type=\"button\" class=\"btn btn2\" id=\"copyBtn\">Copy Captured Token</button></div></div><script>(function(){var st=document.getElementById(\'status\');var dt=document.getElementById(\'detail\');var ret=document.getElementById(\'ret\');var copyBtn=document.getElementById(\'copyBtn\');var data=location.hash||location.search||\'\';var retUrl=\'mahaantoken://captured?ok=1\';var rawParam=data.replace(/^[#?]/,\'\');var tokenVal=\'\';try{var sp=new URLSearchParams(rawParam);tokenVal=sp.get(\'id_token\')||sp.get(\'credential\')||data;}catch(_e){tokenVal=data;}if(!data){st.textContent=\'No token in URL\';st.style.color=\'#D32F2F\';dt.textContent=\'Please sign in from Mahaan Token Support.\';return;}copyBtn.onclick=function(){var clipVal=tokenVal||data;if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(clipVal).then(function(){copyBtn.textContent=\'Copied Token \u2713 (Paste in App)\';}).catch(function(){copyBtn.textContent=\'Copy Failed\';});}else{copyBtn.textContent=\'Select URL & Copy\';}};fetch(\'/capture\',{method:\'POST\',headers:{\'Content-Type\':\'text/plain\'},body:data}).then(function(r){return r.json();}).then(function(j){if(j&&j.ok){st.textContent=\'Captured: \'+j.email;st.style.color=\'#1B984B\';dt.textContent=\'Valid until \'+j.expText+\' (\'+j.ttl+\'). Returning to app...\';ret.href=retUrl;copyBtn.style.display=\'block\';setTimeout(function(){location.href=retUrl;},350);}else{st.textContent=\'Capture failed\';st.style.color=\'#D32F2F\';dt.textContent=(j&&j.error)?j.error:\'Unknown OAuth error.\';}}).catch(function(e){st.textContent=\'Capture request failed\';st.style.color=\'#D32F2F\';dt.textContent=String(e);});})();</script></body></html>"

    return-object v0
.end method

.method private buildNotification(Ljava/lang/String;)Landroid/app/Notification;
    .locals 10

    .line 145
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x24000000

    .line 146
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v2, 0x0

    const/high16 v3, 0xc000000

    .line 147
    invoke-static {p0, v2, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 150
    new-instance v2, Landroid/content/Intent;

    const-class v4, Lcom/mahaan/tokensupport/TokenServerService;

    invoke-direct {v2, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 151
    const-string v5, "com.mahaan.tokensupport.ACTION_TILE_NEXT"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v5, 0x2

    .line 152
    invoke-static {p0, v5, v2, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 155
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 156
    const-string v1, "com.mahaan.tokensupport.ACTION_QUICK_LOGIN"

    invoke-virtual {v5, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x14000000

    .line 157
    invoke-virtual {v5, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v1, 0x3

    .line 158
    invoke-static {p0, v1, v5, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 161
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 162
    const-string v4, "com.mahaan.tokensupport.SERVER_STOP"

    invoke-virtual {v5, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v4, 0x1

    .line 163
    invoke-static {p0, v4, v5, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    const v5, 0x7f010016

    .line 166
    invoke-static {p0, v5}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v5

    const/high16 v6, 0x7f010000

    .line 167
    invoke-static {p0, v6}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v6

    const v7, 0x7f010003

    .line 168
    invoke-static {p0, v7}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v7

    .line 169
    new-instance v8, Landroid/app/Notification$Builder;

    const-string v9, "capture"

    invoke-direct {v8, p0, v9}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string p0, "Mahaan Token Studio"

    .line 170
    invoke-virtual {v8, p0}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 171
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    const p1, 0x7f010017

    .line 172
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 173
    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p1, Landroid/app/Notification$Action$Builder;

    const-string v0, "Next Gmail"

    invoke-direct {p1, v5, v0, v2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 174
    invoke-virtual {p1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p1, Landroid/app/Notification$Action$Builder;

    const-string v0, "Login"

    invoke-direct {p1, v6, v0, v1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 175
    invoke-virtual {p1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p1, Landroid/app/Notification$Action$Builder;

    const-string v0, "Stop"

    invoke-direct {p1, v7, v0, v3}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 176
    invoke-virtual {p1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 177
    invoke-virtual {p0, v4}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 178
    invoke-virtual {p0, v4}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 179
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method private ensureChannel()V
    .locals 4

    .line 123
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    .line 125
    new-instance v0, Landroid/app/NotificationChannel;

    const-string v1, "Token capture"

    const/4 v2, 0x2

    const-string v3, "capture"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 127
    const-string v1, "Captures Google OAuth sign-in redirect on localhost:43213"

    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

.method private handleClient(Ljava/net/Socket;)V
    .locals 7

    .line 291
    const-string v0, "GET"

    const/16 v1, 0x3a98

    :try_start_0
    invoke-virtual {p1, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 292
    invoke-virtual {p1}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 293
    invoke-virtual {v1}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v1

    if-nez v1, :cond_0

    .line 294
    invoke-virtual {p1}, Ljava/net/Socket;->close()V

    goto :goto_0

    .line 298
    :cond_0
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 299
    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenServerService;->readHttpRequest(Ljava/io/InputStream;)Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;

    move-result-object v1

    if-nez v1, :cond_1

    .line 301
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 336
    :goto_0
    :try_start_1
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void

    .line 305
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 306
    iget-object v3, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->method:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "/favicon.ico"

    iget-object v4, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->pathOnly:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 307
    const-string p0, "204 No Content"

    const-string v0, "text/plain"

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-static {v2, p0, v0, v1}, Lcom/mahaan/tokensupport/TokenServerService;->writeResponse(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;[B)V

    goto/16 :goto_2

    .line 308
    :cond_2
    iget-object v3, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->method:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v3, "application/json; charset=utf-8"

    const-string v4, "200 OK"

    if-eqz v0, :cond_4

    :try_start_3
    const-string v0, "/health"

    iget-object v5, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->pathOnly:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 309
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0

    .line 310
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 312
    :try_start_4
    const-string v5, "running"

    const/4 v6, 0x1

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 313
    const-string v5, "port"

    const v6, 0xa8cd

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 314
    const-string v5, "keepAlive"

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    invoke-virtual {v1, v5, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 315
    const-string p0, "activeEmail"

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_3
    const-string v0, ""

    :goto_1
    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 319
    :catchall_0
    :try_start_5
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 318
    invoke-static {v2, v4, v3, p0}, Lcom/mahaan/tokensupport/TokenServerService;->writeResponse(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;[B)V

    goto :goto_2

    .line 320
    :cond_4
    const-string v0, "POST"

    iget-object v5, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->method:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->pathOnly:Ljava/lang/String;

    const-string v5, "/capture"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 321
    iget-object v0, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->body:Ljava/lang/String;

    const-string v1, "OAuth Capture"

    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenServerService;->processCapturePayload(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 323
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 322
    invoke-static {v2, v4, v3, p0}, Lcom/mahaan/tokensupport/TokenServerService;->writeResponse(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;[B)V

    goto :goto_2

    .line 326
    :cond_5
    iget-object v0, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->fullTarget:Ljava/lang/String;

    const-string v3, "id_token="

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 327
    iget-object v0, v1, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->fullTarget:Ljava/lang/String;

    const-string v1, "OAuth Redirect Query"

    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenServerService;->processCapturePayload(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 329
    :cond_6
    const-string p0, "text/html; charset=utf-8"

    .line 330
    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->buildCaptureHtml()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 329
    invoke-static {v2, v4, p0, v0}, Lcom/mahaan/tokensupport/TokenServerService;->writeResponse(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;[B)V

    .line 332
    :goto_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 336
    :catchall_1
    :try_start_6
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    :catch_1
    return-void
.end method

.method private handleRotateAccountAction()V
    .locals 3

    .line 190
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService;->ensureChannel()V

    .line 191
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->pickNextReadyAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 193
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 194
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Switched to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 195
    sget-boolean v1, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    invoke-direct {p0, v1, v0}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    .line 196
    sget-boolean v1, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    if-eqz v1, :cond_0

    .line 197
    const-string v1, "Active Gmail updated"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/TokenServerService;->buildActiveSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/TokenServerService;->updateNotification(Ljava/lang/String;)V

    .line 200
    :cond_0
    :try_start_0
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/mahaan/tokensupport/service/QuickTokenTileService;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v1}, Landroid/service/quicksettings/TileService;->requestListeningState(Landroid/content/Context;Landroid/content/ComponentName;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    :catchall_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/tokensupport/TokenServerService$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/TokenServerService$1;-><init>(Lcom/mahaan/tokensupport/TokenServerService;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 210
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/TokenServerService$2;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/TokenServerService$2;-><init>(Lcom/mahaan/tokensupport/TokenServerService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 218
    :goto_0
    sget-boolean v0, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    if-nez v0, :cond_2

    .line 219
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    :cond_2
    return-void
.end method

.method public static isServerListening()Z
    .locals 1

    .line 64
    sget-boolean v0, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    return v0
.end method

.method private processCapturePayload(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 6

    .line 343
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 344
    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/JwtUtils;->parseOAuthPayload(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p1

    .line 345
    iget-object p2, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-string v1, "ok"

    if-nez p2, :cond_1

    .line 346
    iget-object p1, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->error:Ljava/lang/String;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Token capture failed"

    :goto_0
    const/4 p2, 0x0

    .line 348
    :try_start_0
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 349
    const-string p2, "error"

    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 352
    :catchall_0
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastCaptureError(Ljava/lang/String;)V

    return-object v0

    :cond_1
    const/4 p1, 0x1

    .line 357
    invoke-static {p0, p2, p1, p1}, Lcom/mahaan/tokensupport/TokenVault;->saveOrUpdateAccount(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZ)J

    move-result-wide v2

    .line 359
    :try_start_1
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 360
    const-string p1, "email"

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 361
    const-string p1, "name"

    iget-object v1, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 362
    const-string p1, "exp"

    iget-wide v4, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    invoke-virtual {v0, p1, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 363
    const-string p1, "expText"

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatExpiryClock()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 364
    const-string p1, "ttl"

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 368
    :catchall_1
    invoke-direct {p0, p2, v2, v3}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastCaptured(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;J)V

    .line 370
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    if-nez p1, :cond_3

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 373
    :cond_2
    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p1

    .line 374
    iget-object p2, p0, Lcom/mahaan/tokensupport/TokenServerService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/tokensupport/TokenServerService$4;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/TokenServerService$4;-><init>(Lcom/mahaan/tokensupport/TokenServerService;Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 371
    :cond_3
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Captured: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->buildActiveSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->updateNotification(Ljava/lang/String;)V

    :goto_2
    return-object v0
.end method

.method private static readHttpRequest(Ljava/io/InputStream;)Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 456
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/4 v1, 0x0

    :cond_0
    move v2, v1

    .line 459
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eq v3, v4, :cond_6

    .line 460
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 461
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    const v7, 0x8000

    if-le v4, v7, :cond_1

    return-object v5

    :cond_1
    const/16 v4, 0xd

    if-nez v2, :cond_2

    if-ne v3, v4, :cond_2

    :goto_1
    move v2, v6

    goto :goto_0

    :cond_2
    const/4 v7, 0x2

    const/16 v8, 0xa

    if-ne v2, v6, :cond_3

    if-ne v3, v8, :cond_3

    move v2, v7

    goto :goto_0

    :cond_3
    const/4 v9, 0x3

    if-ne v2, v7, :cond_4

    if-ne v3, v4, :cond_4

    move v2, v9

    goto :goto_0

    :cond_4
    if-ne v2, v9, :cond_5

    if-ne v3, v8, :cond_5

    goto :goto_2

    :cond_5
    if-ne v3, v4, :cond_0

    goto :goto_1

    .line 470
    :cond_6
    :goto_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    if-nez v2, :cond_7

    return-object v5

    .line 474
    :cond_7
    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 475
    const-string v0, "\r\n"

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 476
    array-length v2, v0

    if-nez v2, :cond_8

    return-object v5

    .line 479
    :cond_8
    aget-object v2, v0, v1

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 480
    new-instance v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;

    invoke-direct {v3, v5}, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;-><init>(Lcom/mahaan/tokensupport/TokenServerService$1;)V

    .line 481
    array-length v4, v2

    if-lez v4, :cond_9

    aget-object v4, v2, v1

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->method:Ljava/lang/String;

    .line 482
    :cond_9
    array-length v4, v2

    if-le v4, v6, :cond_a

    aget-object v2, v2, v6

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->fullTarget:Ljava/lang/String;

    .line 483
    :cond_a
    iget-object v2, v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->fullTarget:Ljava/lang/String;

    const/16 v4, 0x3f

    invoke-virtual {v2, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    .line 484
    iget-object v4, v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->fullTarget:Ljava/lang/String;

    if-ltz v2, :cond_b

    invoke-virtual {v4, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :cond_b
    iput-object v4, v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->pathOnly:Ljava/lang/String;

    move v2, v1

    .line 487
    :goto_3
    array-length v4, v0

    if-ge v6, v4, :cond_d

    .line 488
    aget-object v4, v0, v6

    .line 489
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "content-length:"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c

    const/16 v5, 0xf

    .line 491
    :try_start_0
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_d
    if-lez v2, :cond_10

    const/high16 v0, 0x40000

    .line 497
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 498
    new-array v2, v0, [B

    move v4, v1

    :goto_4
    if-ge v4, v0, :cond_f

    sub-int v5, v0, v4

    .line 501
    invoke-virtual {p0, v2, v4, v5}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    if-gez v5, :cond_e

    goto :goto_5

    :cond_e
    add-int/2addr v4, v5

    goto :goto_4

    .line 507
    :cond_f
    :goto_5
    new-instance p0, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v2, v1, v4, v0}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object p0, v3, Lcom/mahaan/tokensupport/TokenServerService$HttpRequest;->body:Ljava/lang/String;

    :cond_10
    return-object v3
.end method

.method private startForegroundCompat(Landroid/app/Notification;)V
    .locals 3

    const/4 v0, 0x1

    .line 134
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_0

    .line 135
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m(Lcom/mahaan/tokensupport/TokenServerService;Landroid/app/Notification;)V

    return-void

    .line 137
    :cond_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 140
    :catchall_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private startServer()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    new-instance v0, Ljava/net/ServerSocket;

    invoke-direct {v0}, Ljava/net/ServerSocket;-><init>()V

    const/4 v1, 0x1

    .line 242
    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setReuseAddress(Z)V

    const v2, 0xa8cd

    .line 245
    :try_start_0
    new-instance v3, Ljava/net/InetSocketAddress;

    invoke-direct {v3, v2}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v0, v3}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 248
    :catch_0
    :try_start_1
    new-instance v3, Ljava/net/InetSocketAddress;

    const-string v4, "127.0.0.1"

    invoke-direct {v3, v4, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v3}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 257
    :goto_0
    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->serverSocket:Ljava/net/ServerSocket;

    .line 258
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->clientPool:Ljava/util/concurrent/ExecutorService;

    .line 259
    iput-boolean v1, p0, Lcom/mahaan/tokensupport/TokenServerService;->running:Z

    .line 260
    sput-boolean v1, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    .line 262
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcom/mahaan/tokensupport/TokenServerService$3;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/TokenServerService$3;-><init>(Lcom/mahaan/tokensupport/TokenServerService;)V

    const-string v3, "mahaan-oauth-accept"

    invoke-direct {v0, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->acceptThread:Ljava/lang/Thread;

    .line 285
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 286
    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenServerService;->acceptThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void

    :catch_1
    move-exception p0

    .line 251
    :try_start_2
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 254
    :catch_2
    throw p0
.end method

.method private stopForegroundCompat()V
    .locals 1

    const/4 v0, 0x1

    .line 235
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private stopServerAndService(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 410
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->running:Z

    .line 411
    sput-boolean v0, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    .line 412
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v1, :cond_0

    .line 414
    :try_start_0
    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 418
    :catch_0
    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService;->clientPool:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_1

    .line 419
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 421
    :cond_1
    invoke-direct {p0, v0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    const/4 p1, 0x1

    .line 422
    invoke-virtual {p0, p1}, Landroid/app/Service;->stopForeground(I)V

    .line 423
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method

.method private updateNotification(Ljava/lang/String;)V
    .locals 1

    .line 225
    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    .line 227
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->buildNotification(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {v0, p1, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static writeResponse(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 514
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP/1.1 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 515
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\r\nContent-Type: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\r\nContent-Length: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 517
    array-length p1, p3

    const-string p2, "\r\nCache-Control: no-store\r\nConnection: close\r\n\r\n"

    .line 0
    invoke-static {v0, p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 520
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 521
    array-length p1, p3

    if-lez p1, :cond_0

    .line 522
    invoke-virtual {p0, p3}, Ljava/io/OutputStream;->write([B)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onDestroy()V
    .locals 2

    .line 433
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const/4 v0, 0x0

    .line 434
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/TokenServerService;->running:Z

    .line 435
    sput-boolean v0, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    .line 436
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService;->serverSocket:Ljava/net/ServerSocket;

    if-eqz v1, :cond_0

    .line 438
    :try_start_0
    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 442
    :catch_0
    :cond_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenServerService;->clientPool:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_1

    .line 443
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 445
    :cond_1
    const-string v1, "Capture server stopped"

    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    const/4 p2, 0x2

    if-eqz p1, :cond_0

    .line 69
    const-string p3, "com.mahaan.tokensupport.SERVER_STOP"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 70
    const-string p1, "Listener stopped."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->stopServerAndService(Ljava/lang/String;)V

    return p2

    :cond_0
    const/4 p3, 0x1

    if-eqz p1, :cond_3

    .line 73
    const-string v0, "com.mahaan.tokensupport.ACTION_TILE_NEXT"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 74
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService;->handleRotateAccountAction()V

    .line 75
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    if-nez p1, :cond_2

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return p2

    :cond_2
    :goto_0
    return p3

    .line 77
    :cond_3
    const-string v0, "Listening on localhost:43213"

    if-eqz p1, :cond_7

    const-string v1, "com.mahaan.tokensupport.ACTION_REFRESH_NOTIF"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 78
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService;->ensureChannel()V

    .line 79
    sget-boolean p1, Lcom/mahaan/tokensupport/TokenServerService;->isListening:Z

    if-eqz p1, :cond_4

    .line 80
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/TokenServerService;->buildActiveSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->updateNotification(Ljava/lang/String;)V

    .line 82
    :cond_4
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    if-nez p1, :cond_6

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    return p2

    :cond_6
    :goto_1
    return p3

    :cond_7
    const/4 v1, 0x0

    if-eqz p1, :cond_8

    .line 85
    const-string v2, "keep_alive"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 86
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    goto :goto_2

    .line 88
    :cond_8
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    .line 92
    :goto_2
    :try_start_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService;->ensureChannel()V

    .line 93
    const-string p1, "Waiting for Google sign-in on localhost:43213..."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->buildNotification(Ljava/lang/String;)Landroid/app/Notification;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->startForegroundCompat(Landroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/TokenServerService;->running:Z

    if-nez p1, :cond_9

    .line 102
    :try_start_1
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService;->startServer()V

    .line 103
    invoke-direct {p0, p3, v0}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    .line 104
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/TokenServerService;->buildActiveSummary(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->updateNotification(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 106
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Bind failed on :43213 ("

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    .line 107
    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenServerService;->stopForegroundCompat()V

    .line 108
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return p2

    .line 112
    :cond_9
    invoke-direct {p0, p3, v0}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    .line 114
    :goto_3
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/TokenServerService;->keepAlive:Z

    if-eqz p0, :cond_a

    return p3

    :cond_a
    return p2

    :catchall_0
    move-exception p1

    .line 95
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Notification/Foreground error: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, p3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 95
    invoke-direct {p0, v1, p1}, Lcom/mahaan/tokensupport/TokenServerService;->broadcastState(ZLjava/lang/String;)V

    .line 96
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return p2
.end method

.method public onTimeout(II)V
    .locals 0

    .line 119
    const-string p1, "Foreground service limit reached; stopped cleanly."

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/TokenServerService;->stopServerAndService(Ljava/lang/String;)V

    return-void
.end method
