.class public Lcom/mahaan/tokensupport/ExpiryAlertReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# static fields
.field private static final ACTION_ALERT:Ljava/lang/String; = "com.mahaan.tokensupport.EXPIRY_ALERT"

.field public static final ACTION_NEXT_GMAIL:Ljava/lang/String; = "com.mahaan.tokensupport.EXPIRY_NEXT_GMAIL"

.field private static final ALERT_NOTIF_ID:I = 0xca

.field private static final CHANNEL_ID:Ljava/lang/String; = "expiry_alert"

.field private static final LEAD_TIME_MS:J = 0x493e0L


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private static handleRotateGmailBroadcast(Landroid/content/Context;)V
    .locals 5

    .line 94
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    const/16 v1, 0xca

    .line 95
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 97
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->pickNextReadyAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 99
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 100
    invoke-static {p0}, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;->reschedule(Landroid/content/Context;)V

    .line 102
    :try_start_0
    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/mahaan/tokensupport/service/QuickTokenTileService;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v2}, Landroid/service/quicksettings/TileService;->requestListeningState(Landroid/content/Context;Landroid/content/ComponentName;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 105
    :catchall_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Switched to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->isServerListening()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 108
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/mahaan/tokensupport/TokenServerService;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 109
    const-string v3, "com.mahaan.tokensupport.ACTION_REFRESH_NOTIF"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 110
    invoke-virtual {p0, v2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 114
    :catchall_1
    :cond_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.mahaan.tokensupport.ACTION_SERVER_STATE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    const-string v3, "active"

    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->isServerListening()Z

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 117
    const-string v3, "message"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 118
    invoke-virtual {p0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 119
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 121
    :cond_2
    const-string v0, "No other valid Gmail saved \u2014 tap Login"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static reschedule(Landroid/content/Context;)V
    .locals 8

    if-nez p0, :cond_0

    goto :goto_0

    .line 130
    :cond_0
    :try_start_0
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    if-nez v0, :cond_1

    goto :goto_0

    .line 134
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 135
    const-string v2, "com.mahaan.tokensupport.EXPIRY_ALERT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v2, 0xca

    const/high16 v3, 0xc000000

    .line 136
    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 139
    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 141
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isNotifyExpiryEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    .line 144
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 145
    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-gtz v2, :cond_3

    goto :goto_0

    .line 148
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 149
    iget-wide v4, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    cmp-long p0, v4, v2

    if-gtz p0, :cond_4

    goto :goto_0

    :cond_4
    const-wide/32 v6, 0x493e0

    sub-long v6, v4, v6

    cmp-long p0, v6, v2

    if-gtz p0, :cond_6

    const-wide/32 v6, 0xea60

    sub-long v6, v4, v6

    cmp-long p0, v6, v2

    if-lez p0, :cond_5

    move-wide v4, v6

    :cond_5
    move-wide v6, v4

    :cond_6
    const/4 p0, 0x0

    .line 158
    invoke-virtual {v0, p0, v6, v7, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_7
    :goto_0
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 11

    .line 31
    const-string p0, "expiry_alert"

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 32
    :cond_0
    const-string v0, "com.mahaan.tokensupport.EXPIRY_NEXT_GMAIL"

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 33
    invoke-static {p1}, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;->handleRotateGmailBroadcast(Landroid/content/Context;)V

    return-void

    .line 36
    :cond_1
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->isNotifyExpiryEnabled(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_2

    goto/16 :goto_1

    .line 39
    :cond_2
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p2

    if-eqz p2, :cond_8

    .line 40
    iget-wide v1, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_3

    goto/16 :goto_1

    .line 43
    :cond_3
    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v1

    const-wide/16 v5, 0x168

    cmp-long v5, v1, v5

    if-lez v5, :cond_4

    goto/16 :goto_1

    .line 49
    :cond_4
    :try_start_0
    const-string v5, "notification"

    invoke-virtual {p1, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    if-nez v5, :cond_5

    goto/16 :goto_1

    .line 53
    :cond_5
    new-instance v6, Landroid/app/NotificationChannel;

    const-string v7, "Token Expiry Alerts"

    const/4 v8, 0x3

    invoke-direct {v6, p0, v7, v8}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 55
    const-string v7, "Alerts 5 minutes before the active Gmail token expires"

    invoke-virtual {v6, v7}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 56
    invoke-virtual {v5, v6}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 58
    new-instance v6, Landroid/content/Intent;

    const-class v7, Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {v6, p1, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    const-string v7, "com.mahaan.tokensupport.ACTION_QUICK_LOGIN"

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 60
    iget-object v7, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 61
    const-string v7, "login_hint"

    iget-object v8, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    invoke-virtual {v6, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_6
    const/high16 v7, 0x30000000

    .line 63
    invoke-virtual {v6, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v7, 0xc000000

    const/16 v8, 0xca

    .line 64
    invoke-static {p1, v8, v6, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 68
    new-instance v9, Landroid/content/Intent;

    const-class v10, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;

    invoke-direct {v9, p1, v10}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 69
    invoke-virtual {v9, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0xcb

    .line 70
    invoke-static {p1, v0, v9, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_7

    .line 74
    const-string v1, "Gmail Token Expired"

    goto :goto_0

    :cond_7
    const-string v1, "Gmail Token Expiring Soon"

    .line 75
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") \u2014 refresh or switch"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 77
    new-instance v2, Landroid/app/Notification$Builder;

    invoke-direct {v2, p1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 79
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    const p2, 0x7f010017

    .line 80
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 81
    invoke-virtual {p0, v6}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p2, Landroid/app/Notification$Action$Builder;

    const v1, 0x7f010010

    .line 83
    invoke-static {p1, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v1

    const-string v2, "Refresh Login"

    invoke-direct {p2, v1, v2, v6}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p2

    .line 82
    invoke-virtual {p0, p2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance p2, Landroid/app/Notification$Action$Builder;

    const v1, 0x7f010016

    .line 85
    invoke-static {p1, v1}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object p1

    const-string v1, "Next Gmail"

    invoke-direct {p2, p1, v1, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    .line 84
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    const/4 p1, 0x1

    .line 86
    invoke-virtual {p0, p1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 87
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 88
    invoke-virtual {v5, v8, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_8
    :goto_1
    return-void
.end method
