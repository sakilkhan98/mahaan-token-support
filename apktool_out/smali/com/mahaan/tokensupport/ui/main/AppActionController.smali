.class public final Lcom/mahaan/tokensupport/ui/main/AppActionController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static batchPinGmailSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 177
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 178
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 179
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Pin Gmail to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 181
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Apps"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v6, Lcom/mahaan/tokensupport/ui/main/AppActionController$4;

    invoke-direct {v6, p1, v0, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$4;-><init>(Ljava/util/List;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V

    .line 179
    const-string v2, "Applies selected Gmail to all checked apps"

    const/4 v3, 0x1

    const-string v4, ""

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    return-void
.end method

.method public static openAppBottomSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 9

    .line 75
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 76
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 77
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 78
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageWorkspace(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 79
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->isAskOnLaunch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    .line 80
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackagePoolMode(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    .line 81
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->isFavoritePackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v7

    .line 83
    new-instance v8, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;

    invoke-direct {v8, p0, p1, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$1;-><init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Landroid/app/Activity;)V

    move-object v1, p1

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->showAppActions(Landroid/content/Context;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIZLcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    return-void
.end method

.method public static openAppInfoSettings(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 4

    .line 202
    const-string v0, "package:"

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    .line 203
    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 204
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cannot open App Info: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, v0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 206
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static pinCloneShortcut(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 10

    .line 211
    const-string v0, "clone_"

    const-string v1, "mahaanshortcut://"

    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v2

    .line 213
    :try_start_0
    const-class v3, Landroid/content/pm/ShortcutManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ShortcutManager;

    if-eqz v3, :cond_2

    .line 214
    invoke-virtual {v3}, Landroid/content/pm/ShortcutManager;->isRequestPinShortcutSupported()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v4, :cond_0

    goto/16 :goto_2

    .line 220
    :cond_0
    :try_start_1
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v5, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    .line 221
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v6, 0xc0

    invoke-static {v6, v6, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 222
    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 223
    invoke-virtual {v6}, Landroid/graphics/Canvas;->getWidth()I

    move-result v7

    invoke-virtual {v6}, Landroid/graphics/Canvas;->getHeight()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v4, v9, v9, v7, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 224
    invoke-virtual {v4, v6}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 225
    invoke-static {v5}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    const v4, 0x7f010014

    .line 227
    :try_start_2
    invoke-static {v2, v4}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v4

    .line 230
    :goto_0
    new-instance v5, Landroid/content/Intent;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-direct {v5, v2, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 231
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->shortcutOpenAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 232
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 233
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->shortcutPkgExtra()Ljava/lang/String;

    move-result-object p0

    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v5, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 235
    new-instance p0, Landroid/content/pm/ShortcutInfo$Builder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v2, v0}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 236
    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_3

    :cond_1
    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    :goto_1
    invoke-virtual {p0, v0}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " (Mahaan Auto-Login)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 237
    invoke-virtual {p0, p1}, Landroid/content/pm/ShortcutInfo$Builder;->setLongLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p0

    .line 238
    invoke-virtual {p0, v4}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p0

    .line 239
    invoke-virtual {p0, v5}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object p0

    .line 240
    invoke-virtual {p0}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object p0

    const/4 p1, 0x0

    .line 241
    invoke-virtual {v3, p0, p1}, Landroid/content/pm/ShortcutManager;->requestPinShortcut(Landroid/content/pm/ShortcutInfo;Landroid/content/IntentSender;)Z

    .line 242
    const-string p0, "Shortcut prompt sent to launcher"

    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    goto :goto_4

    .line 215
    :cond_2
    :goto_2
    const-string p0, "Home screen shortcuts not supported by current launcher."

    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    .line 244
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Shortcut error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p0, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    .line 244
    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :goto_4
    return-void
.end method

.method public static showAppBindingSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 7

    .line 127
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 128
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 129
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 130
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Gmail for "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_0

    :goto_0
    move-object v4, v1

    goto :goto_1

    .line 135
    :cond_0
    const-string v1, ""

    goto :goto_0

    :goto_1
    new-instance v6, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;

    invoke-direct {v6, v0, p1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$2;-><init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V

    move-object v1, v2

    .line 130
    const-string v2, "Choose which Gmail token this app receives"

    const/4 v3, 0x1

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    return-void
.end method

.method public static showAppDetailsDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 10

    .line 320
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v2

    .line 321
    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v0}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 322
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object v1

    .line 323
    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 324
    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    .line 325
    invoke-interface {p0, v5}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 327
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "App: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 328
    iget-object v7, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\nPackage: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 329
    iget-object v7, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\nVersion: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    iget-object v7, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v8, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionCode:J

    invoke-virtual {v6, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ")\nSigning Key: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_0

    .line 331
    const-string v4, "Mahaan Signer OK"

    goto :goto_0

    :cond_0
    const-string v4, "Original / External Key"

    :goto_0
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nHook Status: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    iget-boolean v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV12:Z

    if-eqz v4, :cond_1

    const-string v4, "MAHAAN_HOOK_V12 Ready \u2713"

    goto :goto_1

    .line 333
    :cond_1
    iget-boolean v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV11:Z

    if-eqz v4, :cond_2

    const-string v4, "MAHAAN_HOOK_V11 (V12 update available)"

    goto :goto_1

    .line 334
    :cond_2
    iget-boolean v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV10:Z

    if-eqz v4, :cond_3

    const-string v4, "MAHAAN_HOOK_V10 (V12 update available)"

    goto :goto_1

    .line 335
    :cond_3
    iget-boolean v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV9:Z

    if-eqz v4, :cond_4

    const-string v4, "MAHAAN_HOOK_V9 (V12 update available)"

    goto :goto_1

    .line 336
    :cond_4
    iget-boolean v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV8:Z

    if-eqz v4, :cond_5

    const-string v4, "MAHAAN_HOOK_V8 (V12 update available)"

    goto :goto_1

    .line 337
    :cond_5
    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v8, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v4, v8, :cond_6

    const-string v4, "Update Recommended"

    goto :goto_1

    :cond_6
    const-string v4, "Not Patched"

    .line 332
    :goto_1
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nRouting Policy: "

    .line 337
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 338
    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/mahaan/tokensupport/TokenVault;->getPackagePoolMode(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lcom/mahaan/tokensupport/TokenVault;->poolModeLabel(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nPackaging: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    if-eqz v4, :cond_7

    array-length v4, v4

    goto :goto_2

    :cond_7
    const/4 v4, 0x0

    :goto_2
    if-lez v4, :cond_8

    .line 340
    const-string v8, "Split Bundle (base + "

    const-string v9, " splits)"

    .line 0
    invoke-static {v8, v4, v9}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 340
    :cond_8
    const-string v4, "Standalone APK"

    :goto_3
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\nAssigned Gmail: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_9

    .line 341
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_9

    goto :goto_4

    :cond_9
    const-string v0, "Follow Global Active"

    :goto_4
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0xa

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 342
    iget-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v4, :cond_a

    .line 343
    const-string v0, "Token Status: EMPTY (Sign in on Gmail tab)\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 344
    :cond_a
    iget-boolean v4, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->expiredBlocked:Z

    if-eqz v4, :cond_b

    .line 345
    const-string v0, "Token Status: EXPIRED & BLOCKED ("

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")\n"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 347
    :cond_b
    const-string v4, "Token Status: READY \u00b7 "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")\nOAuth Client ID Match: "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 349
    iget-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v4, v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 350
    const-string v1, "MATCH \u2713"

    goto :goto_5

    :cond_c
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "MISMATCH ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v1, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_5
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 351
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 353
    :goto_6
    const-string v0, "Provider IPC Check: "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 355
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 356
    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v6

    .line 357
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "APK Doctor \u2014 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 358
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\n\nInspecting APK internals..."

    invoke-virtual {v5, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 359
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/AppActionController$9;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$9;-><init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    .line 360
    const-string v3, "Open App"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;

    invoke-direct {v1, p0, v6, v2}, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;-><init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;[Ljava/lang/String;Landroid/app/Activity;)V

    .line 366
    const-string v3, "Copy Report"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/AppActionController$7;

    invoke-direct {v1, v2, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$7;-><init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    .line 373
    const-string v3, "App Settings"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 379
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 380
    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    .line 382
    invoke-interface {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->resolveApkPath(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 384
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/ui/main/AppActionController$10;-><init>(Ljava/lang/String;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Landroid/app/AlertDialog;Ljava/lang/String;[Ljava/lang/String;)V

    const-string p0, "mahaan-inspect-details"

    invoke-direct {p1, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 421
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_d
    return-void
.end method

.method public static showCloneMatrixDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V
    .locals 10

    .line 426
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 427
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAppConfigs(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    .line 428
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getLastPullMap(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v2

    .line 429
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 430
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->currentApps()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 431
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v7, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v6, v7, :cond_0

    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    .line 432
    :cond_0
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    .line 433
    iget-object v7, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    .line 434
    const-string v8, "\u2022 "

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ")\n   Hook: "

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    iget-boolean v9, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV12:Z

    if-eqz v9, :cond_1

    const-string v5, "v12 \u2713"

    goto :goto_1

    :cond_1
    iget-boolean v5, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHook:Z

    if-eqz v5, :cond_2

    const-string v5, "upgrade"

    goto :goto_1

    :cond_2
    const-string v5, "unpatched"

    :goto_1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 436
    const-string v5, "  |  Gmail: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_3

    iget v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    const/4 v9, 0x2

    if-ne v5, v9, :cond_3

    .line 437
    const-string v5, "Auto-Rotate Pool"

    goto :goto_2

    :cond_3
    if-eqz v6, :cond_4

    .line 438
    iget-object v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    iget-object v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    goto :goto_2

    :cond_4
    const-string v5, "Global"

    .line 436
    :goto_2
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_5

    .line 439
    iget-object v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "  |  #"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz v6, :cond_6

    .line 440
    iget-boolean v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    if-eqz v5, :cond_6

    const-string v5, "  |  Ask-On-Launch"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-eqz v6, :cond_7

    .line 441
    iget-object v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, "\n   ClientID: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    if-eqz v7, :cond_8

    .line 442
    const-string v5, "\n   Last Pull: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v7, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v7, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 443
    :cond_8
    const-string v5, "\n\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 445
    :cond_9
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "No clones configured yet."

    goto :goto_3

    :cond_a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 446
    :goto_3
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Clone & Account Matrix"

    .line 447
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 448
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;

    invoke-direct {v3, p0, v1, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$11;-><init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/lang/String;Landroid/app/Activity;)V

    .line 449
    const-string p0, "Copy"

    invoke-virtual {v2, p0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Close"

    const/4 v1, 0x0

    .line 456
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 457
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showPackageClientIdPicker(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 9

    .line 249
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 250
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllClientIds(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 251
    iget-object v2, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/TokenVault;->getPackageClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 252
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 253
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u2713 "

    const-string v6, "   "

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    move-object v7, v6

    goto :goto_1

    :cond_1
    :goto_0
    move-object v7, v5

    :goto_1
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "Use Global Default ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 254
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->shortenText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 253
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 255
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 256
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move-object v8, v5

    goto :goto_3

    :cond_2
    move-object v8, v6

    :goto_3
    invoke-virtual {v8, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 258
    :cond_3
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "OAuth Client ID for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 259
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    .line 260
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/CharSequence;

    new-instance v4, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;

    invoke-direct {v4, v0, p1, v1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$5;-><init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Ljava/util/List;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 267
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 268
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showSwitchAndOpenSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 7

    .line 148
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 149
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 150
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 151
    const-string p1, "Connect a Gmail account first."

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 152
    invoke-interface {p0, p1, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->startLogin(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 155
    :cond_0
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 156
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Switch Gmail & Open "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_1

    :goto_0
    move-object v4, v1

    goto :goto_1

    .line 161
    :cond_1
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :goto_1
    new-instance v6, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;

    invoke-direct {v6, v0, p1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$3;-><init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V

    move-object v1, v2

    .line 156
    const-string v2, "Select account to pin, activate, and launch immediately"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    return-void
.end method

.method public static showWorkspacePickerDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 12

    .line 272
    invoke-interface {p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v1

    .line 273
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->getAllWorkspaces(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 274
    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/TokenVault;->getPackageWorkspace(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 275
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 276
    const-string v3, "\u2713 "

    const-string v4, "   "

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    move-object v6, v4

    goto :goto_1

    :cond_1
    :goto_0
    move-object v6, v3

    :goto_1
    const-string v7, "None (Default)"

    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 277
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x0

    move v8, v7

    :goto_2
    if-ge v8, v6, :cond_3

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Ljava/lang/String;

    .line 278
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    move-object v11, v3

    goto :goto_3

    :cond_2
    move-object v11, v4

    :goto_3
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "#"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 280
    :cond_3
    const-string v0, "+ New Workspace Tag..."

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 281
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    .line 282
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Workspace for "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 283
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-array v0, v7, [Ljava/lang/String;

    .line 284
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, [Ljava/lang/CharSequence;

    new-instance v0, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;

    move-object v3, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/ui/main/AppActionController$6;-><init>(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;ILjava/util/List;)V

    invoke-virtual {v6, v7, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 315
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 316
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showWorkspaceRunnerSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/lang/String;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 461
    invoke-interface {v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->activity()Landroid/app/Activity;

    move-result-object v2

    if-eqz v1, :cond_16

    .line 462
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_13

    .line 463
    :cond_0
    invoke-static {v2}, Lcom/mahaan/tokensupport/TokenVault;->getAllAppConfigs(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v3

    .line 464
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 465
    invoke-interface {v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->currentApps()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 466
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    if-eqz v6, :cond_1

    .line 467
    iget-object v6, v6, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    invoke-virtual {v1, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 468
    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 471
    :cond_2
    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 472
    const-string v0, "No clones tagged #"

    const-string v3, " yet."

    .line 0
    invoke-static {v0, v1, v3}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 472
    invoke-static {v2, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 476
    :cond_3
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 477
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 481
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v10, 0x0

    move v5, v10

    move v6, v5

    move v7, v6

    :goto_1
    const-wide/16 v11, 0x0

    if-ge v7, v4, :cond_7

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v7, v7, 0x1

    check-cast v13, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 482
    iget-object v14, v13, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v14}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object v14

    .line 483
    iget-object v15, v13, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v15}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 484
    iget-object v9, v14, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v9, :cond_5

    iget-object v9, v9, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v9, :cond_5

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    iget-object v9, v14, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 485
    invoke-virtual {v9, v15}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_2

    :cond_4
    move v9, v10

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v9, 0x1

    .line 486
    :goto_3
    invoke-virtual {v14}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v15

    if-eqz v15, :cond_6

    iget-object v14, v14, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v14, v11, v12}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v11

    if-nez v11, :cond_6

    if-eqz v9, :cond_6

    iget-object v9, v13, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v11, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v9, v11, :cond_6

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_6
    add-int/lit8 v6, v6, 0x1

    :goto_4
    const/4 v9, 0x1

    goto :goto_1

    .line 493
    :cond_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 494
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " clone(s) \u00b7 "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " ready"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    const-string v9, " \u00b7 "

    if-lez v6, :cond_8

    const-string v5, " need attention"

    .line 0
    invoke-static {v9, v6, v5}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_5

    .line 495
    :cond_8
    const-string v5, " \u2713 All healthy"

    :goto_5
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-lez v6, :cond_9

    .line 496
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    :goto_6
    move v6, v5

    goto :goto_7

    :cond_9
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v5

    goto :goto_6

    :goto_7
    const/4 v7, 0x1

    const/high16 v5, 0x41400000    # 12.0f

    .line 493
    invoke-static/range {v2 .. v7}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    move-object v13, v3

    const/16 v14, 0x8

    .line 497
    invoke-static {v2, v14}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v4, v10, v10, v10, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v3, 0x1

    .line 499
    new-array v15, v3, [Landroid/app/Dialog;

    .line 501
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 502
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    invoke-static {v2, v14}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v10, v10, v10, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 504
    invoke-virtual {v13, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 506
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    const-string v6, "Auto-Assign Pool"

    invoke-static {v2, v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;

    invoke-direct {v5, v2, v8, v15, v0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$12;-><init>(Landroid/app/Activity;Ljava/util/List;[Landroid/app/Dialog;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;)V

    .line 507
    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 517
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Open First ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v5, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v5

    const/4 v6, -0x1

    invoke-static {v2, v3, v4, v5, v6}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;

    invoke-direct {v4, v15, v0, v8}, Lcom/mahaan/tokensupport/ui/main/AppActionController$13;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/util/List;)V

    .line 518
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 526
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v4, v10

    :goto_8
    if-ge v4, v3, :cond_15

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v16, v4, 0x1

    check-cast v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 527
    iget-object v4, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object v4

    .line 528
    iget-object v7, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v2, v7}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 529
    iget-object v6, v4, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v6, :cond_b

    iget-object v6, v6, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    iget-object v6, v4, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 530
    invoke-virtual {v6, v7}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    goto :goto_9

    :cond_a
    move/from16 v18, v10

    goto :goto_a

    :cond_b
    :goto_9
    const/16 v18, 0x1

    .line 531
    :goto_a
    invoke-virtual {v4}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v6

    if-eqz v6, :cond_c

    iget-object v6, v4, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v6, v11, v12}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v6

    if-nez v6, :cond_c

    if-eqz v18, :cond_c

    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v7, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v6, v7, :cond_c

    const/16 v19, 0x1

    goto :goto_b

    :cond_c
    move/from16 v19, v10

    .line 534
    :goto_b
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 535
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 536
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 537
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v7

    const/16 v11, 0xc

    invoke-static {v2, v11}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v11

    const/16 v12, 0x1a

    invoke-static {v2, v12}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v7, v11, v12}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, 0xa

    .line 538
    invoke-static {v2, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v2, v14}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v2, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v2, v14}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v6, v11, v12, v10, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 539
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v11, -0x1

    invoke-direct {v10, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v12, 0x2

    .line 541
    invoke-static {v2, v12}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v2, v12}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v12

    const/4 v14, 0x0

    invoke-virtual {v10, v14, v11, v14, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 542
    new-instance v11, Lcom/mahaan/tokensupport/ui/main/AppActionController$14;

    invoke-direct {v11, v15, v0, v5}, Lcom/mahaan/tokensupport/ui/main/AppActionController$14;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    invoke-virtual {v6, v11}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 550
    iget-object v11, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    const/16 v12, 0x22

    invoke-static {v2, v11, v12}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v11

    .line 551
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2, v12}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v2, v12}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-direct {v14, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xa

    .line 552
    invoke-static {v2, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v12, 0x0

    invoke-virtual {v14, v12, v12, v7, v12}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 553
    invoke-virtual {v6, v11, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v7, v3

    .line 555
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 556
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 557
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v0, -0x2

    invoke-direct {v14, v12, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v14}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 558
    iget-object v0, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    move-object v5, v6

    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    move v11, v7

    const/4 v7, 0x1

    move-object v12, v5

    const/high16 v5, 0x41500000    # 13.0f

    move-object/from16 v17, v4

    move-object v4, v0

    move-object/from16 v0, v17

    const/16 v17, -0x1

    invoke-static/range {v2 .. v7}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 559
    iget-object v4, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v4, :cond_d

    const-string v0, "No Gmail token"

    move-object v4, v0

    const-wide/16 v5, 0x0

    goto :goto_e

    :cond_d
    const-wide/16 v5, 0x0

    .line 560
    invoke-virtual {v4, v5, v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v4

    if-eqz v4, :cond_e

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (Expired)"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_c
    move-object v4, v0

    goto :goto_e

    :cond_e
    if-nez v18, :cond_f

    .line 561
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (AUD mismatch)"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 562
    :cond_f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v7, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromAutoPool:Z

    if-eqz v7, :cond_10

    const-string v7, "Auto-Pool \u00b7 "

    goto :goto_d

    :cond_10
    const-string v7, ""

    :goto_d
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v7}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :goto_e
    if-eqz v19, :cond_11

    .line 563
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v0

    goto :goto_f

    :cond_11
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v0

    :goto_f
    const/4 v7, 0x0

    move-wide/from16 v20, v5

    const/high16 v5, 0x41300000    # 11.0f

    move v6, v0

    invoke-static/range {v2 .. v7}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 564
    invoke-virtual {v12, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v19, :cond_12

    .line 566
    const-string v0, "Launch"

    goto :goto_10

    :cond_12
    const-string v0, "Fix"

    :goto_10
    if-eqz v19, :cond_13

    .line 567
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v3

    goto :goto_11

    :cond_13
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v3

    :goto_11
    if-eqz v19, :cond_14

    .line 568
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    goto :goto_12

    :cond_14
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    .line 566
    :goto_12
    invoke-static {v2, v0, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 569
    invoke-virtual {v13, v12, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v0, p0

    move v3, v11

    move/from16 v4, v16

    move/from16 v6, v17

    move-wide/from16 v11, v20

    const/4 v10, 0x0

    const/16 v14, 0x8

    goto/16 :goto_8

    .line 572
    :cond_15
    const-string v0, "Workspace #"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Pre-flight token check & 1-tap launch"

    invoke-static {v2, v0, v1, v13}, Lcom/mahaan/tokensupport/UiKit;->showBottomSheet(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    const/16 v22, 0x0

    aput-object v0, v15, v22

    :cond_16
    :goto_13
    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 576
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
