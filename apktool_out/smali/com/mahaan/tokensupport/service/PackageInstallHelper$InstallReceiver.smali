.class public final Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/service/PackageInstallHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InstallReceiver"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 601
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 9

    if-nez p2, :cond_0

    return-void

    .line 606
    :cond_0
    const-string v0, "android.content.pm.extra.STATUS"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 607
    const-string v0, "android.content.pm.extra.SESSION_ID"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    .line 608
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$400()Ljava/util/Map;

    move-result-object v0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;

    .line 610
    const-string v2, "android.content.pm.extra.PACKAGE_NAME"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 611
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    const-string v4, "internal_pkg"

    invoke-virtual {p2, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 612
    invoke-virtual {p2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    if-eqz v2, :cond_3

    .line 614
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    if-eqz v0, :cond_4

    .line 615
    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;->expectedPkg:Ljava/lang/String;

    :cond_4
    move-object v4, v2

    .line 617
    const-string v2, "internal_path"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 618
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    :cond_5
    if-eqz v0, :cond_6

    .line 619
    iget-object v2, v0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;->filePath:Ljava/lang/String;

    :cond_6
    move-object v5, v2

    .line 621
    const-string v0, "android.content.pm.extra.STATUS_MESSAGE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-ne v3, v1, :cond_c

    .line 624
    const-string p0, "android.intent.extra.INTENT"

    invoke-virtual {p2, p0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p0

    check-cast p0, Landroid/content/Intent;

    if-eqz p0, :cond_8

    if-ltz v7, :cond_7

    .line 627
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$500()Ljava/util/Map;

    move-result-object p2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    :cond_7
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$000()Landroid/app/Activity;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p2, v0, v7, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$600(Landroid/app/Activity;Landroid/content/Context;ILandroid/content/Intent;)V

    .line 631
    :cond_8
    new-instance p2, Landroid/content/Intent;

    const-string v0, "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 632
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 633
    const-string v0, "install_status"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 634
    const-string v0, ""

    if-nez v4, :cond_9

    move-object v4, v0

    :cond_9
    const-string v1, "install_pkg"

    invoke-virtual {p2, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-nez v5, :cond_a

    move-object v5, v0

    .line 635
    :cond_a
    const-string v0, "install_file_path"

    invoke-virtual {p2, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 636
    const-string v0, "install_msg"

    const-string v1, "Confirm install prompt on screen..."

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 637
    const-string v0, "install_session_id"

    invoke-virtual {p2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 638
    const-string v0, "install_is_conflict"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-eqz p0, :cond_b

    .line 640
    const-string v0, "install_confirm_intent"

    invoke-virtual {p2, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 642
    :cond_b
    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :cond_c
    if-ltz v7, :cond_d

    .line 647
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$400()Ljava/util/Map;

    move-result-object p2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$500()Ljava/util/Map;

    move-result-object p2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 649
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$100()Ljava/util/Set;

    move-result-object p2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_d
    if-nez v3, :cond_f

    .line 653
    invoke-static {}, Lcom/mahaan/tokensupport/TokenVault;->markAppsNeedRefresh()V

    if-eqz v4, :cond_e

    .line 654
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_e

    .line 655
    invoke-static {v4}, Lcom/mahaan/tokensupport/UiKit;->clearIconCacheFor(Ljava/lang/String;)V

    .line 657
    :cond_e
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 659
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$700()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;

    invoke-direct {v1, p0, v4, p2}, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;-><init>(Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 666
    const-string v6, "Installed successfully!"

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v8}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$200(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    return-void

    :cond_f
    move p0, v2

    move-object v2, p1

    const/4 p1, 0x5

    if-eq v3, p1, :cond_11

    if-eqz v0, :cond_10

    .line 671
    const-string p1, "INSTALL_FAILED_UPDATE_INCOMPATIBLE"

    .line 672
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_11

    const-string p1, "INSTALL_FAILED_VERSION_DOWNGRADE"

    .line 673
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_11

    const-string p1, "INSTALL_FAILED_CONFLICTING_PROVIDER"

    .line 674
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_11

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 675
    invoke-virtual {v0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "conflict"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_10

    goto :goto_1

    :cond_10
    :goto_0
    move v8, p0

    goto :goto_2

    :cond_11
    :goto_1
    const/4 p0, 0x1

    goto :goto_0

    :goto_2
    const/4 p0, 0x3

    if-ne v3, p0, :cond_12

    .line 679
    const-string v0, "Install cancelled by user."

    :goto_3
    move-object v6, v0

    goto :goto_4

    :cond_12
    if-eqz v8, :cond_13

    .line 681
    const-string v0, "Package signature or authority conflicts with existing install. Use \'Uninstall & Install\'."

    goto :goto_3

    :cond_13
    const/4 p0, 0x6

    if-ne v3, p0, :cond_14

    .line 683
    const-string v0, "Not enough storage space to install APK."

    goto :goto_3

    :cond_14
    if-eqz v0, :cond_15

    .line 684
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_15

    goto :goto_3

    .line 687
    :cond_15
    const-string p0, "Install failed (code "

    const-string p1, ")."

    .line 0
    invoke-static {p0, v3, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 690
    :goto_4
    invoke-static/range {v2 .. v8}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$200(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    return-void
.end method
