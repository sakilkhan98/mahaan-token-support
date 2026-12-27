.class public Lcom/mahaan/tokensupport/service/QuickTokenTileService;
.super Landroid/service/quicksettings/TileService;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    return-void
.end method

.method private openMainApp()V
    .locals 3

    .line 81
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 82
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 83
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_0

    const/16 v1, 0x4d

    const/high16 v2, 0xc000000

    .line 84
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 86
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService$1;->m(Lcom/mahaan/tokensupport/service/QuickTokenTileService;Landroid/app/PendingIntent;)V

    return-void

    .line 88
    :cond_0
    invoke-virtual {p0, v0}, Landroid/service/quicksettings/TileService;->startActivityAndCollapse(Landroid/content/Intent;)V

    return-void
.end method

.method private static setSubtitleCompat(Landroid/service/quicksettings/Tile;Ljava/lang/String;)V
    .locals 2

    .line 65
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_0

    .line 66
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity$7$3;->m(Landroid/service/quicksettings/Tile;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static shortName(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 72
    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 74
    :cond_0
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x40

    .line 75
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private updateTile()V
    .locals 6

    .line 42
    invoke-virtual {p0}, Landroid/service/quicksettings/TileService;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 45
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v1

    .line 46
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    if-nez v1, :cond_2

    .line 49
    invoke-virtual {v0, v3}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 50
    const-string p0, "Mahaan Token"

    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    .line 51
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Tap to add Gmail"

    goto :goto_0

    :cond_1
    const-string p0, "Expired \u2014 tap to renew"

    :goto_0
    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->setSubtitleCompat(Landroid/service/quicksettings/Tile;Ljava/lang/String;)V

    goto :goto_1

    .line 52
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isBlockExpiredEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 53
    invoke-virtual {v0, v3}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 54
    invoke-static {v1}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->shortName(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    .line 55
    const-string p0, "Expired \u2014 tap to rotate"

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->setSubtitleCompat(Landroid/service/quicksettings/Tile;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    const/4 p0, 0x2

    .line 57
    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 58
    invoke-static {v1}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->shortName(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setLabel(Ljava/lang/CharSequence;)V

    .line 59
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->setSubtitleCompat(Landroid/service/quicksettings/Tile;Ljava/lang/String;)V

    .line 61
    :goto_1
    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->updateTile()V

    return-void
.end method


# virtual methods
.method public onClick()V
    .locals 3

    .line 30
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onClick()V

    .line 31
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->pickNextReadyAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 33
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 34
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->updateTile()V

    .line 35
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Active Gmail: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 38
    :cond_0
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->openMainApp()V

    return-void
.end method

.method public onStartListening()V
    .locals 0

    .line 24
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onStartListening()V

    .line 25
    invoke-direct {p0}, Lcom/mahaan/tokensupport/service/QuickTokenTileService;->updateTile()V

    return-void
.end method
