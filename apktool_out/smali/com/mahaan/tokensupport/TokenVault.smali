.class public final Lcom/mahaan/tokensupport/TokenVault;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/TokenVault$PullEvent;,
        Lcom/mahaan/tokensupport/TokenVault$ResolveResult;
    }
.end annotation


# static fields
.field public static final ACTION_PROVIDER_QUERIED:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_PROVIDER_QUERIED"

.field public static final ACTION_SERVER_STATE:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_SERVER_STATE"

.field public static final ACTION_TOKEN_CAPTURED:Ljava/lang/String; = "com.mahaan.tokensupport.ACTION_TOKEN_CAPTURED"

.field private static final ENC_PREFIX:Ljava/lang/String; = "MAHAAN_ENC_V1:"

.field private static final KEY_ACCOUNTS:Ljava/lang/String; = "accounts_json"

.field private static final KEY_ACTIVE_CLIENT_ID:Ljava/lang/String; = "active_client_id"

.field private static final KEY_ACTIVE_EMAIL:Ljava/lang/String; = "active_email"

.field private static final KEY_BINDINGS:Ljava/lang/String; = "bindings_json"

.field private static final KEY_CUSTOM_CLIENT_IDS:Ljava/lang/String; = "custom_client_ids"

.field public static final KEY_EMAIL:Ljava/lang/String; = "email"

.field public static final KEY_EXP:Ljava/lang/String; = "exp"

.field private static final KEY_FAVORITES:Ljava/lang/String; = "favorites_json"

.field private static final KEY_LAST_CAPTURE_SEQ:Ljava/lang/String; = "last_capture_seq"

.field private static final KEY_PULL_HISTORY:Ljava/lang/String; = "pull_history_json"

.field private static final KEY_SQLITE_MIGRATED:Ljava/lang/String; = "sqlite_migrated_v1"

.field public static final KEY_TOKEN:Ljava/lang/String; = "id_token"

.field public static final POOL_AUTO_ROTATE:I = 0x2

.field public static final POOL_FALLBACK_ON_EXPIRY:I = 0x1

.field public static final POOL_STRICT:I = 0x0

.field public static final PREFS_CAPTURE:Ljava/lang/String; = "capture"

.field public static final PREFS_SUPPORT:Ljava/lang/String; = "support"

.field public static final PREFS_VAULT:Ljava/lang/String; = "vault_v2"

.field public static final PREF_ACCENT_PRESET:Ljava/lang/String; = "accent_preset"

.field public static final PREF_APP_SORT:Ljava/lang/String; = "apps_sort_mode"

.field public static final PREF_AUTO_OPEN:Ljava/lang/String; = "auto_open"

.field public static final PREF_BLOCK_EXPIRED:Ljava/lang/String; = "block_expired"

.field public static final PREF_COMPACT_MODE:Ljava/lang/String; = "compact_mode"

.field public static final PREF_DEFAULT_BROWSER:Ljava/lang/String; = "default_browser_pkg"

.field public static final PREF_HIDE_SHIELDED:Ljava/lang/String; = "hide_shielded"

.field public static final PREF_KEEP_LISTENER:Ljava/lang/String; = "keep_listener"

.field public static final PREF_NOTIFY_EXPIRY:Ljava/lang/String; = "notify_expiry"

.field public static final PREF_SCAN_ALL:Ljava/lang/String; = "scan_all_apps"

.field public static final PREF_SUPPORTED_LIST:Ljava/lang/String; = "supported_list"

.field public static final PREF_THEME_MODE:Ljava/lang/String; = "theme_mode"

.field public static final PREF_USE_CUSTOM_TABS:Ljava/lang/String; = "use_custom_tabs"

.field public static final SORT_ALPHA:I = 0x2

.field public static final SORT_NEEDS_FIX:I = 0x3

.field public static final SORT_RECENT_PULL:I = 0x1

.field public static final SORT_SMART:I = 0x0

.field public static final THEME_AMOLED:I = 0x3

.field public static final THEME_DARK:I = 0x2

.field public static final THEME_LIGHT:I = 0x1

.field public static final THEME_SYSTEM:I = 0x0

.field private static volatile appsNeedRefresh:Z = false


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    .line 1180
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method public static declared-synchronized addCustomClientId(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-nez p1, :cond_0

    .line 814
    monitor-exit v0

    return-void

    .line 815
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 816
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 817
    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllClientIds(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 818
    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    .line 819
    :cond_2
    :goto_0
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 820
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 821
    const-string v3, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 823
    :cond_4
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "custom_client_ids"

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 824
    monitor-exit v0

    return-void

    .line 816
    :cond_5
    :goto_2
    monitor-exit v0

    return-void

    :goto_3
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized autoAssignUnpinnedClones(Landroid/content/Context;Ljava/util/List;)I
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)I"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 589
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 590
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 591
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v4, 0x0

    .line 592
    invoke-virtual {v3, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    .line 594
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_d

    if-nez p1, :cond_2

    goto/16 :goto_5

    .line 597
    :cond_2
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 598
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move v4, v3

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 599
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v7, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-eq v6, v7, :cond_4

    goto :goto_1

    .line 600
    :cond_4
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/TokenVault;->getPackagePoolMode(Landroid/content/Context;Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v7, :cond_5

    goto :goto_1

    .line 601
    :cond_5
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/TokenVault;->getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_3

    .line 602
    iget-object v6, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 603
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 604
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v9, v3

    :cond_6
    :goto_2
    if-ge v9, v8, :cond_8

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 605
    iget-object v11, v10, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_7

    invoke-virtual {v10, v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 606
    :cond_7
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 609
    :cond_8
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9

    move-object v8, v1

    goto :goto_3

    :cond_9
    move-object v8, v7

    .line 610
    :goto_3
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    const-string v6, "__all"

    .line 611
    :cond_a
    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_4

    :cond_b
    move v7, v3

    .line 612
    :goto_4
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v9

    rem-int v9, v7, v9

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    add-int/lit8 v7, v7, 0x1

    .line 613
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    iget-object v5, v5, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v8}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v5, v6}, Lcom/mahaan/tokensupport/TokenVault;->setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    .line 618
    :cond_c
    monitor-exit v0

    return v4

    .line 594
    :cond_d
    :goto_5
    monitor-exit v0

    return v3

    :goto_6
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized clearActiveOnly(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 357
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 358
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 359
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 360
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->removeAccount(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 362
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 364
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized clearAll(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 420
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->clearAccounts()V

    .line 421
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "active_email"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x0

    .line 422
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 423
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized clearPullHistory(Landroid/content/Context;)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 1176
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->clearPullEvents()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1177
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static consumeAppsNeedRefresh()Z
    .locals 2

    .line 638
    sget-boolean v0, Lcom/mahaan/tokensupport/TokenVault;->appsNeedRefresh:Z

    const/4 v1, 0x0

    .line 639
    sput-boolean v1, Lcom/mahaan/tokensupport/TokenVault;->appsNeedRefresh:Z

    return v0
.end method

.method public static declared-synchronized deleteCloneRecipe(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 848
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->deleteRecipe(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 849
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized deletePatchProfile(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 870
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 871
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->deletePatchProfile(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 872
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static deriveAesKey(Ljava/lang/String;[B)Ljavax/crypto/spec/SecretKeySpec;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1094
    new-instance v0, Ljavax/crypto/spec/PBEKeySpec;

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    const/high16 v1, 0x10000

    const/16 v2, 0x100

    invoke-direct {v0, p0, p1, v1, v2}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    .line 1095
    const-string p0, "PBKDF2WithHmacSHA256"

    invoke-static {p0}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/Key;->getEncoded()[B

    move-result-object p0

    .line 1096
    new-instance p1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v0, "AES"

    invoke-direct {p1, p0, v0}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    return-object p1
.end method

.method public static declared-synchronized ensureMigrated(Landroid/content/Context;)V
    .locals 12

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 149
    monitor-exit v0

    return-void

    .line 151
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    .line 152
    const-string v2, "vault_v2"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 153
    const-string v4, "sqlite_migrated_v1"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v4, :cond_1

    .line 154
    monitor-exit v0

    return-void

    .line 158
    :cond_1
    :try_start_1
    const-string v4, "accounts_json"

    const-string v5, "[]"

    invoke-interface {v2, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 160
    :try_start_2
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v4, v3

    .line 161
    :goto_0
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_3

    .line 162
    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 164
    invoke-virtual {v1, v6}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->upsertAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 171
    :catchall_0
    :cond_3
    :try_start_3
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_5

    .line 172
    const-string v4, "capture"

    invoke-virtual {p0, v4, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 173
    const-string v4, "id_token"

    const/4 v7, 0x0

    invoke-static {p0, v4, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 174
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    .line 175
    const-string v7, "Migrated"

    invoke-static {v4, v7}, Lcom/mahaan/tokensupport/JwtUtils;->decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v7

    if-nez v7, :cond_4

    .line 177
    new-instance v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {v7}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;-><init>()V

    .line 178
    iput-object v4, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    .line 179
    const-string v4, "email"

    const-string v8, ""

    invoke-static {p0, v4, v8}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    .line 180
    const-string v4, "exp"

    invoke-static {p0, v4, v5, v6}, Lcom/mahaan/tokensupport/TokenVault;->safeGetLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 181
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iput-wide v8, v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    .line 183
    :cond_4
    invoke-virtual {v1, v7}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->upsertAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    .line 184
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v4, "active_email"

    invoke-static {v7}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v4, v7}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 189
    :cond_5
    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 191
    :try_start_4
    new-instance v4, Lorg/json/JSONArray;

    const-string v7, "favorites_json"

    const-string v8, "[]"

    invoke-static {v2, v7, v8}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    move v7, v3

    .line 192
    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_7

    .line 193
    const-string v8, ""

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 194
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_6

    invoke-interface {p0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 199
    :catchall_1
    :cond_7
    :try_start_5
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 201
    :try_start_6
    new-instance v7, Lorg/json/JSONObject;

    const-string v8, "bindings_json"

    const-string v9, "{}"

    invoke-static {v2, v8, v9}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 202
    invoke-virtual {v7}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v8

    .line 203
    :cond_8
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    .line 204
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 205
    const-string v10, ""

    invoke-virtual {v7, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 206
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    invoke-interface {v4, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_2

    .line 211
    :catchall_2
    :cond_9
    :try_start_7
    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 212
    invoke-interface {v7, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 213
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 214
    invoke-virtual {v1, v8}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object v10

    .line 215
    invoke-interface {v4, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-virtual {v4, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    iput-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    .line 216
    :cond_a
    invoke-interface {p0, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    iput-boolean v9, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    .line 217
    :cond_b
    invoke-virtual {v1, v10}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_3

    .line 222
    :cond_c
    :try_start_8
    new-instance p0, Lorg/json/JSONArray;

    const-string v4, "pull_history_json"

    const-string v7, "[]"

    invoke-static {v2, v4, v7}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 223
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    sub-int/2addr v4, v9

    :goto_4
    if-ltz v4, :cond_e

    .line 224
    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_d

    goto :goto_5

    .line 226
    :cond_d
    new-instance v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    invoke-direct {v8}, Lcom/mahaan/tokensupport/TokenVault$PullEvent;-><init>()V

    .line 227
    const-string v10, "ts"

    invoke-virtual {v7, v10, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    iput-wide v10, v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    .line 228
    const-string v10, "caller"

    const-string v11, ""

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    .line 229
    const-string v10, "path"

    const-string v11, "/token"

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->uriPath:Ljava/lang/String;

    .line 230
    const-string v10, "email"

    const-string v11, ""

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    .line 231
    const-string v10, "outcome"

    const-string v11, ""

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 232
    const-string v10, "bound"

    invoke-virtual {v7, v10, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v7

    iput-boolean v7, v8, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->bound:Z

    .line 233
    invoke-virtual {v1, v8}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->insertPullEvent(Lcom/mahaan/tokensupport/TokenVault$PullEvent;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :goto_5
    add-int/lit8 v4, v4, -0x1

    goto :goto_4

    .line 238
    :catchall_3
    :cond_e
    :try_start_9
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "sqlite_migrated_v1"

    invoke-interface {p0, v1, v9}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 241
    :catchall_4
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized exportEncryptedVault(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "MAHAAN_ENC_V1:"

    const-class v1, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v1

    .line 1048
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->exportVaultJson(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_1

    .line 1049
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x10

    .line 1050
    new-array v3, v2, [B

    const/16 v4, 0xc

    .line 1051
    new-array v5, v4, [B

    .line 1052
    new-instance v6, Ljava/security/SecureRandom;

    invoke-direct {v6}, Ljava/security/SecureRandom;-><init>()V

    .line 1053
    invoke-virtual {v6, v3}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 1054
    invoke-virtual {v6, v5}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 1055
    invoke-static {p1, v3}, Lcom/mahaan/tokensupport/TokenVault;->deriveAesKey(Ljava/lang/String;[B)Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    .line 1056
    const-string v6, "AES/GCM/NoPadding"

    invoke-static {v6}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v6

    .line 1057
    new-instance v7, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v8, 0x80

    invoke-direct {v7, v8, v5}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v8, 0x1

    invoke-virtual {v6, v8, p1, v7}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 1058
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v6, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    .line 1059
    array-length p1, p0

    const/16 v6, 0x1c

    add-int/2addr p1, v6

    new-array p1, p1, [B

    const/4 v7, 0x0

    .line 1060
    invoke-static {v3, v7, p1, v7, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1061
    invoke-static {v5, v7, p1, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1062
    array-length v2, p0

    invoke-static {p0, v7, p1, v6, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1063
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 1049
    :cond_1
    :goto_0
    monitor-exit v1

    return-object p0

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized exportVaultJson(Landroid/content/Context;)Ljava/lang/String;
    .locals 11

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 880
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 881
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    .line 882
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 884
    :try_start_1
    const-string v3, "version"

    const/4 v4, 0x4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 885
    const-string v3, "exportedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 886
    const-string v3, "activeEmail"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 887
    const-string v3, "activeClientId"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 888
    const-string v3, "defaultBrowser"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getDefaultBrowser(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 890
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 891
    const-string v4, "themeMode"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getThemeMode(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 892
    const-string v4, "accentPreset"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAccentPreset(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 893
    const-string v4, "useCustomTabs"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isUseCustomTabsEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 894
    const-string v4, "autoOpen"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isAutoOpenEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 895
    const-string v4, "keepListener"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isKeepListenerEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 896
    const-string v4, "notifyExpiry"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isNotifyExpiryEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 897
    const-string v4, "blockExpired"

    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->isBlockExpiredEnabled(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 898
    const-string v4, "scanAll"

    const-string v5, "support"

    const/4 v6, 0x0

    invoke-virtual {p0, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v7, "scan_all_apps"

    invoke-static {v5, v7, v6}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 899
    const-string v4, "settings"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 901
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 902
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->toJson()Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 903
    :cond_0
    const-string v4, "accounts"

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 905
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 906
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 907
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 908
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAppConfigs()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    .line 909
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 910
    const-string v9, "pinnedEmail"

    iget-object v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 911
    const-string v9, "pinnedClientId"

    iget-object v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 912
    const-string v9, "workspaceTag"

    iget-object v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 913
    const-string v9, "askOnLaunch"

    iget-boolean v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 914
    const-string v9, "isFavorite"

    iget-boolean v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 915
    const-string v9, "fallbackOnExpiry"

    iget-boolean v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 916
    const-string v9, "poolMode"

    iget v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 917
    iget-object v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-virtual {v3, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 918
    iget-object v8, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    iget-object v8, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    iget-object v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {v4, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 919
    :cond_2
    iget-boolean v8, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    if-eqz v8, :cond_1

    iget-object v7, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 921
    :cond_3
    const-string v6, "appConfigs"

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 922
    const-string v3, "bindings"

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 923
    const-string v3, "favorites"

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 925
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3}, Lorg/json/JSONArray;-><init>()V

    .line 926
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllClientIds(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 927
    const-string v5, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_2

    .line 929
    :cond_5
    const-string p0, "customClientIds"

    invoke-virtual {v2, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 931
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 932
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllRecipes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-virtual {v4}, Lcom/mahaan/tokensupport/data/CloneRecipe;->toJson()Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_3

    .line 933
    :cond_6
    const-string v3, "recipes"

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 935
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 936
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllPatchProfiles()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/data/PatchProfile;

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/data/PatchProfile;->toJson()Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    .line 937
    :cond_7
    const-string v1, "patchProfiles"

    invoke-virtual {v2, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 940
    :catchall_0
    :try_start_2
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method private static findByKey(Ljava/util/List;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 1184
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1185
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 1186
    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_2
    :goto_0
    return-object v0
.end method

.method public static getAccentPreset(Landroid/content/Context;)I
    .locals 2

    .line 746
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "accent_preset"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static declared-synchronized getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 5

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 302
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 303
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v3, "active_email"

    const-string v4, ""

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 304
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 305
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAccountByKey(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 306
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 308
    :cond_0
    :try_start_1
    const-string v1, "capture"

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 309
    const-string v1, "id_token"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 310
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 311
    const-string v1, "Active"

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/JwtUtils;->decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    .line 312
    monitor-exit v0

    return-object p0

    .line 314
    :cond_1
    monitor-exit v0

    return-object v2

    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getActiveClientId(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 787
    :try_start_0
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "active_client_id"

    const-string v2, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-static {p0, v1, v2}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 789
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_1
    :goto_0
    const-string p0, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    monitor-exit v0

    return-object p0

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 297
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 298
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "active_email"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getAllAccounts(Landroid/content/Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 278
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 279
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v1

    .line 280
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 281
    new-instance v2, Lcom/mahaan/tokensupport/TokenVault$1;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/TokenVault$1;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getAllAppConfigs(Landroid/content/Context;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 559
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 560
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAppConfigs()Ljava/util/Map;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getAllClientIds(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 799
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 800
    const-string v2, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 801
    const-string v2, "vault_v2"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v2, "custom_client_ids"

    const-string v4, "[]"

    invoke-static {p0, v2, v4}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 803
    :try_start_1
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 804
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-ge v3, p0, :cond_1

    .line 805
    const-string p0, ""

    invoke-virtual {v2, v3, p0}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 806
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 810
    :catchall_0
    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static declared-synchronized getAllPatchProfiles(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/data/PatchProfile;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 875
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 876
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllPatchProfiles()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getAllWorkspaces(Landroid/content/Context;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 488
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 489
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllWorkspaces()Ljava/util/Set;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getBuildHistory(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/data/BuildRecord;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 856
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getBuildHistory()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getCloneRecipes(Landroid/content/Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/data/CloneRecipe;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 844
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllRecipes()Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getDefaultBrowser(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 762
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "default_browser_pkg"

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized getExpiringAccounts(Landroid/content/Context;J)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "J)",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 542
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 543
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 544
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v3, 0x0

    .line 545
    invoke-virtual {v2, v3, v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v5

    if-nez v5, :cond_1

    iget-wide v5, v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    cmp-long v3, v5, v3

    if-lez v3, :cond_0

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-gtz v3, :cond_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 546
    :cond_1
    :goto_1
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 549
    :cond_2
    new-instance p0, Lcom/mahaan/tokensupport/TokenVault$3;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenVault$3;-><init>()V

    invoke-static {v1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 555
    monitor-exit v0

    return-object v1

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getFavoritePackages(Landroid/content/Context;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 564
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 565
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 566
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAppConfigs()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    .line 567
    iget-boolean v3, v2, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    if-eqz v3, :cond_0

    iget-object v2, v2, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 569
    :cond_1
    monitor-exit v0

    return-object v1

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getLastCaptureSeq(Landroid/content/Context;)J
    .locals 4

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 274
    :try_start_0
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "last_capture_seq"

    const-wide/16 v2, 0x0

    invoke-interface {p0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-wide v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getLastPullMap(Landroid/content/Context;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/TokenVault$PullEvent;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 622
    :try_start_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 623
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getPullHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    .line 624
    iget-object v3, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 625
    iget-object v3, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 628
    :cond_1
    monitor-exit v0

    return-object v1

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 435
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 436
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 437
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p0

    iget-object p0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    if-eqz p0, :cond_2

    .line 438
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_2
    :goto_0
    monitor-exit v0

    return-object v1

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 435
    :cond_3
    :goto_2
    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized getPackageClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 452
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    .line 453
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 454
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p0

    iget-object p0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    if-eqz p0, :cond_2

    .line 455
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, p0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_2
    :goto_0
    monitor-exit v0

    return-object v1

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 452
    :cond_3
    :goto_2
    monitor-exit v0

    return-object v1
.end method

.method public static declared-synchronized getPackagePoolMode(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_2

    .line 516
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 517
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 518
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p0

    .line 519
    iget p1, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p1, :cond_1

    monitor-exit v0

    return p1

    .line 520
    :cond_1
    :try_start_1
    iget-boolean p0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 516
    :cond_2
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized getPackageWorkspace(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 473
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 474
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 475
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p0

    iget-object p0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 473
    :cond_1
    :goto_0
    :try_start_1
    const-string p0, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPackagesBoundToAccount(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 442
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_3

    .line 443
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 444
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 445
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAppConfigs()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    .line 446
    iget-object v3, v2, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v2, v2, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    .line 448
    :cond_2
    monitor-exit v0

    return-object v1

    .line 443
    :cond_3
    :goto_1
    monitor-exit v0

    return-object v1

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPatchProfile(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/data/PatchProfile;
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 865
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 866
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getPatchProfile(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/PatchProfile;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getPullHistory(Landroid/content/Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/TokenVault$PullEvent;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 1171
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 1172
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    const/16 v1, 0x64

    invoke-virtual {p0, v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getPullEvents(I)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static getThemeMode(Landroid/content/Context;)I
    .locals 2

    .line 738
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "theme_mode"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static declared-synchronized importEncryptedVault(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-nez p1, :cond_0

    .line 1071
    :try_start_0
    const-string p1, ""

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1072
    :goto_0
    const-string v1, "MAHAAN_ENC_V1:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1073
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->importVaultJson(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :cond_1
    if-eqz p2, :cond_3

    .line 1075
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    const/16 v1, 0xe

    .line 1078
    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 1079
    array-length v2, p1

    const/16 v3, 0x2c

    if-lt v2, v3, :cond_2

    const/16 v2, 0x10

    .line 1080
    new-array v3, v2, [B

    const/16 v4, 0xc

    .line 1081
    new-array v5, v4, [B

    .line 1082
    array-length v6, p1

    const/16 v7, 0x1c

    sub-int/2addr v6, v7

    new-array v8, v6, [B

    .line 1083
    invoke-static {p1, v1, v3, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1084
    invoke-static {p1, v2, v5, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1085
    invoke-static {p1, v7, v8, v1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1086
    invoke-static {p2, v3}, Lcom/mahaan/tokensupport/TokenVault;->deriveAesKey(Ljava/lang/String;[B)Ljavax/crypto/spec/SecretKeySpec;

    move-result-object p1

    .line 1087
    const-string p2, "AES/GCM/NoPadding"

    invoke-static {p2}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p2

    .line 1088
    new-instance v1, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v2, 0x80

    invoke-direct {v1, v2, v5}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v2, 0x2

    invoke-virtual {p2, v2, p1, v1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 1089
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p2, v8}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p2

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p2, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 1090
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->importVaultJson(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    .line 1079
    :cond_2
    :try_start_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Corrupt encrypted backup."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1076
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Password required for encrypted backup."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :goto_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized importVaultJson(Landroid/content/Context;Ljava/lang/String;)I
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 944
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 945
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    .line 946
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 949
    const-string p1, "accounts"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v3, 0x0

    if-eqz p1, :cond_1

    move v4, v3

    move v5, v4

    .line 951
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_2

    .line 952
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v6}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v6

    if-eqz v6, :cond_0

    .line 954
    invoke-virtual {v1, v6}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->upsertAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    goto/16 :goto_9

    :cond_0
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v5, v3

    .line 959
    :cond_2
    const-string p1, "activeEmail"

    const-string v4, ""

    invoke-virtual {v2, p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 960
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 961
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_2

    :cond_3
    if-lez v5, :cond_4

    .line 962
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1

    if-nez p1, :cond_4

    .line 963
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object p1

    .line 964
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    .line 965
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z

    .line 969
    :cond_4
    :goto_2
    const-string p1, "appConfigs"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v4, 0x1

    if-eqz p1, :cond_8

    .line 971
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v6

    .line 972
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    .line 973
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 974
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_5

    goto :goto_3

    .line 976
    :cond_5
    invoke-virtual {v1, v7}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object v7

    .line 977
    const-string v9, "pinnedEmail"

    iget-object v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    .line 978
    const-string v9, "pinnedClientId"

    iget-object v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    .line 979
    const-string v9, "workspaceTag"

    iget-object v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    .line 980
    const-string v9, "askOnLaunch"

    iget-boolean v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    .line 981
    const-string v9, "isFavorite"

    iget-boolean v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    .line 982
    const-string v9, "fallbackOnExpiry"

    iget-boolean v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    iput-boolean v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    .line 983
    const-string v9, "poolMode"

    iget v10, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-nez v8, :cond_6

    .line 984
    iget-boolean v9, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    if-eqz v9, :cond_6

    move v8, v4

    :cond_6
    iput v8, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    if-lez v8, :cond_7

    .line 985
    iput-boolean v4, v7, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    .line 986
    :cond_7
    invoke-virtual {v1, v7}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V

    goto :goto_3

    .line 990
    :cond_8
    const-string v6, "bindings"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_a

    if-nez p1, :cond_a

    .line 992
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 993
    :cond_9
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    .line 994
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 995
    const-string v9, ""

    invoke-virtual {v6, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 996
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_9

    invoke-static {p0, v8, v9}, Lcom/mahaan/tokensupport/TokenVault;->setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 999
    :cond_a
    const-string v6, "favorites"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_c

    if-nez p1, :cond_c

    move p1, v3

    .line 1001
    :goto_5
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge p1, v7, :cond_c

    .line 1002
    const-string v7, ""

    invoke-virtual {v6, p1, v7}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 1003
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_b

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/TokenVault;->isFavoritePackage(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_b

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/TokenVault;->toggleFavoritePackage(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_b
    add-int/lit8 p1, p1, 0x1

    goto :goto_5

    .line 1007
    :cond_c
    const-string p1, "customClientIds"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_d

    move v6, v3

    .line 1009
    :goto_6
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_d

    const-string v7, ""

    invoke-virtual {p1, v6, v7}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/TokenVault;->addCustomClientId(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 1011
    :cond_d
    const-string p1, "activeClientId"

    const-string v6, ""

    invoke-virtual {v2, p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1012
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_e

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 1014
    :cond_e
    const-string p1, "defaultBrowser"

    const-string v6, ""

    invoke-virtual {v2, p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1015
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_f

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setDefaultBrowser(Landroid/content/Context;Ljava/lang/String;)V

    .line 1017
    :cond_f
    const-string p1, "recipes"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_11

    move v6, v3

    .line 1019
    :goto_7
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_11

    .line 1020
    invoke-virtual {p1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v7}, Lcom/mahaan/tokensupport/data/CloneRecipe;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/CloneRecipe;

    move-result-object v7

    .line 1021
    iget-object v8, v7, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_10

    invoke-virtual {v1, v7}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveRecipe(Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    :cond_10
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 1024
    :cond_11
    const-string p1, "patchProfiles"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_13

    move v6, v3

    .line 1026
    :goto_8
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_13

    .line 1027
    invoke-virtual {p1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v7}, Lcom/mahaan/tokensupport/data/PatchProfile;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/PatchProfile;

    move-result-object v7

    .line 1028
    iget-object v8, v7, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    if-eqz v8, :cond_12

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_12

    invoke-virtual {v1, v7}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->savePatchProfile(Lcom/mahaan/tokensupport/data/PatchProfile;)V

    :cond_12
    add-int/lit8 v6, v6, 0x1

    goto :goto_8

    .line 1031
    :cond_13
    const-string p1, "settings"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 1033
    const-string v1, "support"

    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 1034
    const-string v1, "themeMode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "theme_mode"

    const-string v2, "themeMode"

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1035
    :cond_14
    const-string v1, "accentPreset"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v1, "accent_preset"

    const-string v2, "accentPreset"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1036
    :cond_15
    const-string v1, "useCustomTabs"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v1, "use_custom_tabs"

    const-string v2, "useCustomTabs"

    invoke-virtual {p1, v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1037
    :cond_16
    const-string v1, "autoOpen"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    const-string v1, "auto_open"

    const-string v2, "autoOpen"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1038
    :cond_17
    const-string v1, "keepListener"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v1, "keep_listener"

    const-string v2, "keepListener"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1039
    :cond_18
    const-string v1, "notifyExpiry"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v1, "notify_expiry"

    const-string v2, "notifyExpiry"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1040
    :cond_19
    const-string v1, "blockExpired"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    const-string v1, "block_expired"

    const-string v2, "blockExpired"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1041
    :cond_1a
    const-string v1, "scanAll"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "scan_all_apps"

    const-string v2, "scanAll"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1042
    :cond_1b
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1044
    :cond_1c
    monitor-exit v0

    return v5

    :goto_9
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized isAskOnLaunch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 493
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 494
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 495
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p0

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 493
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0
.end method

.method public static isAutoOpenEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 775
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "auto_open"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isBlockExpiredEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 771
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "block_expired"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized isEncryptedPayload(Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p0, :cond_0

    .line 1067
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "MAHAAN_ENC_V1:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0
.end method

.method public static declared-synchronized isFallbackOnExpiry(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 508
    :try_start_0
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->getPackagePoolMode(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized isFavoritePackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 573
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 575
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p0

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 573
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0
.end method

.method public static isKeepListenerEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 779
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "keep_listener"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isNotifyExpiryEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 783
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "notify_expiry"

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static isUseCustomTabsEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 754
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "use_custom_tabs"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized markAccountUsed(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 351
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 352
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->markAccountUsed(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 351
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 354
    :cond_0
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static markAppsNeedRefresh()V
    .locals 1

    const/4 v0, 0x1

    .line 634
    sput-boolean v0, Lcom/mahaan/tokensupport/TokenVault;->appsNeedRefresh:Z

    return-void
.end method

.method private static pickBestValidAccount(Ljava/util/List;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;"
        }
    .end annotation

    .line 703
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move-object v1, v0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v2, :cond_0

    const-wide/16 v3, 0x0

    .line 704
    invoke-virtual {v2, v3, v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 705
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_3

    :cond_2
    move-object v1, v2

    :cond_3
    if-eqz p1, :cond_0

    .line 708
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    if-eqz v0, :cond_4

    .line 709
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    :cond_4
    move-object v0, v2

    goto :goto_0

    :cond_5
    if-eqz v0, :cond_6

    return-object v0

    :cond_6
    return-object v1
.end method

.method private static pickLeastRecentlyUsedValidAccount(Ljava/util/List;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;"
        }
    .end annotation

    .line 721
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    move-object v1, v0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v2, :cond_0

    const-wide/16 v3, 0x0

    .line 722
    invoke-virtual {v2, v3, v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 723
    iget-wide v3, v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    iget-wide v5, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    cmp-long v7, v3, v5

    if-ltz v7, :cond_2

    cmp-long v3, v3, v5

    if-nez v3, :cond_3

    .line 724
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v3

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_3

    :cond_2
    move-object v1, v2

    :cond_3
    if-eqz p1, :cond_0

    .line 727
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    if-eqz v0, :cond_4

    .line 728
    iget-wide v3, v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    iget-wide v5, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    cmp-long v7, v3, v5

    if-ltz v7, :cond_4

    cmp-long v3, v3, v5

    if-nez v3, :cond_0

    .line 729
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    :cond_4
    move-object v0, v2

    goto :goto_0

    :cond_5
    if-eqz v0, :cond_6

    return-object v0

    :cond_6
    return-object v1
.end method

.method public static declared-synchronized pickNextReadyAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 7

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 329
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 330
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 331
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 332
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v4, 0x0

    .line 333
    invoke-virtual {v3, v4, v5}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 335
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 336
    :cond_2
    :try_start_1
    new-instance p0, Lcom/mahaan/tokensupport/TokenVault$2;

    invoke-direct {p0}, Lcom/mahaan/tokensupport/TokenVault$2;-><init>()V

    invoke-static {v2, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 342
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v3, 0x0

    move v4, v3

    :cond_3
    if-ge v4, p0, :cond_4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 343
    invoke-static {v5}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v6, :cond_3

    .line 344
    monitor-exit v0

    return-object v5

    .line 347
    :cond_4
    :try_start_2
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    :goto_1
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static poolModeLabel(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 536
    const-string p0, "Auto-Rotate Pool"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 537
    const-string p0, "Fallback on Expiry"

    return-object p0

    .line 538
    :cond_1
    const-string p0, "Strict Pinned/Global"

    return-object p0
.end method

.method public static declared-synchronized recordBuild(Landroid/content/Context;Lcom/mahaan/tokensupport/data/BuildRecord;)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 852
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->insertBuildRecord(Lcom/mahaan/tokensupport/data/BuildRecord;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 853
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized recordProviderQuery(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 9

    const-class v1, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v1

    .line 1141
    :try_start_0
    const-string v8, ""

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move v7, p5

    invoke-static/range {v2 .. v8}, Lcom/mahaan/tokensupport/TokenVault;->recordProviderQuery(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1142
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized recordProviderQuery(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 4

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 1146
    monitor-exit v0

    return-void

    .line 1147
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 1148
    new-instance v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/TokenVault$PullEvent;-><init>()V

    .line 1149
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    if-eqz p1, :cond_1

    goto :goto_0

    .line 1150
    :cond_1
    const-string p1, ""

    :goto_0
    iput-object p1, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    if-eqz p2, :cond_2

    goto :goto_1

    .line 1151
    :cond_2
    const-string p2, "/token"

    :goto_1
    iput-object p2, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->uriPath:Ljava/lang/String;

    if-eqz p3, :cond_3

    goto :goto_2

    .line 1152
    :cond_3
    const-string p3, ""

    :goto_2
    iput-object p3, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    if-eqz p4, :cond_4

    goto :goto_3

    .line 1153
    :cond_4
    const-string p4, ""

    :goto_3
    iput-object p4, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    .line 1154
    iput-boolean p5, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->bound:Z

    if-eqz p6, :cond_5

    goto :goto_4

    .line 1155
    :cond_5
    const-string p6, ""

    :goto_4
    iput-object p6, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1157
    :try_start_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->insertPullEvent(Lcom/mahaan/tokensupport/TokenVault$PullEvent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1160
    :catchall_0
    :try_start_2
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.mahaan.tokensupport.ACTION_PROVIDER_QUERIED"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1161
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1162
    const-string p2, "caller"

    iget-object p3, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1163
    const-string p2, "outcome"

    iget-object p3, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1164
    const-string p2, "email"

    iget-object p3, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1165
    const-string p2, "bound"

    invoke-virtual {p1, p2, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1166
    const-string p2, "detail"

    iget-object p3, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1167
    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1168
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static declared-synchronized removeAccount(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 377
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 378
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    .line 379
    invoke-virtual {v1, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->deleteAccount(Ljava/lang/String;)V

    .line 380
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 381
    invoke-virtual {v2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 382
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object p1

    .line 383
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 384
    const-string p1, "vault_v2"

    invoke-virtual {p0, p1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "active_email"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x0

    .line 385
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 387
    :cond_0
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized removeCustomClientId(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_4

    .line 827
    :try_start_0
    const-string v1, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 828
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAllClientIds(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 829
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 830
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 831
    const-string v4, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 833
    :cond_2
    const-string v1, "vault_v2"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 834
    const-string v3, "custom_client_ids"

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 835
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "active_client_id"

    const-string p1, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-interface {v1, p0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 836
    :cond_3
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 837
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 827
    :cond_4
    :goto_2
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized removeExpiredAccounts(Landroid/content/Context;)I
    .locals 10

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 393
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 394
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    .line 395
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v2

    .line 397
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveEmailKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 399
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    const-wide/16 v8, 0x0

    .line 400
    invoke-virtual {v7, v8, v9}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 401
    invoke-static {v7}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v7

    .line 402
    invoke-virtual {v1, v7}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->deleteAccount(Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    .line 404
    invoke-virtual {v7, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_1
    if-eqz v5, :cond_3

    .line 408
    invoke-virtual {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v1

    .line 409
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 410
    const-string v1, "vault_v2"

    invoke-virtual {p0, v1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "active_email"

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v1, 0x0

    .line 411
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    goto :goto_1

    .line 413
    :cond_2
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 416
    :cond_3
    :goto_1
    monitor-exit v0

    return v6

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 468
    :try_start_0
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->getPackageClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 469
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    const/4 v1, 0x0

    .line 644
    :try_start_0
    invoke-static {p0, p1, v1}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;Z)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;Z)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-class v2, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v2

    .line 649
    :try_start_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 653
    invoke-static/range {p0 .. p1}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 655
    invoke-static {v0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_5

    .line 656
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_5

    .line 657
    invoke-virtual {v4, v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object v1

    .line 658
    iget v8, v1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    if-lez v8, :cond_0

    goto :goto_0

    .line 659
    :cond_0
    iget-boolean v8, v1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    if-eqz v8, :cond_1

    move v8, v6

    goto :goto_0

    :cond_1
    move v8, v5

    :goto_0
    const/4 v9, 0x2

    if-ne v8, v9, :cond_3

    .line 661
    invoke-virtual {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v9

    invoke-static {v9, v3}, Lcom/mahaan/tokensupport/TokenVault;->pickLeastRecentlyUsedValidAccount(Ljava/util/List;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v11

    if-eqz v11, :cond_3

    if-eqz p2, :cond_2

    .line 663
    invoke-static {v11}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->markAccountUsed(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    .line 664
    :cond_2
    :goto_1
    new-instance v10, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    const/4 v14, 0x0

    const/4 v15, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v10 .. v15}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    return-object v10

    .line 667
    :cond_3
    :try_start_1
    iget-object v9, v1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    if-eqz v9, :cond_4

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    .line 668
    iget-object v1, v1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-virtual {v4, v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAccountByKey(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v7

    if-eqz v7, :cond_4

    move v10, v6

    :goto_2
    move v5, v8

    goto :goto_3

    :cond_4
    move v10, v5

    goto :goto_2

    :cond_5
    move v10, v5

    :goto_3
    if-nez v7, :cond_6

    .line 672
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v7

    :cond_6
    move-object v8, v7

    if-nez v8, :cond_8

    if-lt v5, v6, :cond_8

    .line 674
    invoke-virtual {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v3}, Lcom/mahaan/tokensupport/TokenVault;->pickBestValidAccount(Ljava/util/List;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v12

    if-eqz v12, :cond_8

    if-eqz p2, :cond_7

    .line 676
    invoke-static {v12}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->markAccountUsed(Landroid/content/Context;Ljava/lang/String;)V

    .line 677
    :cond_7
    new-instance v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    return-object v11

    :cond_8
    if-nez v8, :cond_9

    .line 680
    :try_start_2
    new-instance v7, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v2

    return-object v7

    .line 681
    :cond_9
    :try_start_3
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->isBlockExpiredEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_a

    if-lt v5, v6, :cond_d

    :cond_a
    const-wide/16 v11, 0x0

    .line 682
    invoke-virtual {v8, v11, v12}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v7

    if-eqz v7, :cond_d

    if-lt v5, v6, :cond_c

    .line 684
    invoke-virtual {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAllAccounts()Ljava/util/List;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/mahaan/tokensupport/TokenVault;->pickBestValidAccount(Ljava/util/List;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v12

    if-eqz v12, :cond_c

    if-eqz p2, :cond_b

    .line 686
    invoke-static {v12}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->markAccountUsed(Landroid/content/Context;Ljava/lang/String;)V

    .line 687
    :cond_b
    new-instance v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    const/4 v15, 0x1

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit v2

    return-object v11

    :cond_c
    if-eqz v1, :cond_d

    .line 691
    :try_start_4
    new-instance v7, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x1

    invoke-direct/range {v7 .. v12}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit v2

    return-object v7

    :cond_d
    if-eqz p2, :cond_e

    .line 695
    :try_start_5
    invoke-static {v8}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/TokenVault;->markAccountUsed(Landroid/content/Context;Ljava/lang/String;)V

    .line 697
    :cond_e
    new-instance v7, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit v2

    return-object v7

    :goto_4
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

.method public static safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z
    .locals 0

    .line 1133
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p2
.end method

.method public static safeGetInt(Landroid/content/SharedPreferences;Ljava/lang/String;I)I
    .locals 2

    .line 1121
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    int-to-long v0, p2

    .line 1124
    :try_start_1
    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    long-to-int p0, p0

    return p0

    :catchall_0
    return p2
.end method

.method public static safeGetLong(Landroid/content/SharedPreferences;Ljava/lang/String;J)J
    .locals 1

    .line 1109
    :try_start_0
    invoke-interface {p0, p1, p2, p3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    :catch_0
    long-to-int v0, p2

    .line 1112
    :try_start_1
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-long p0, p0

    return-wide p0

    :catchall_0
    return-wide p2
.end method

.method public static safeGetString(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1101
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object p2
.end method

.method public static declared-synchronized saveCloneRecipe(Landroid/content/Context;Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 840
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveRecipe(Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 841
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized saveOrUpdateAccount(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZ)J
    .locals 8

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    const-wide/16 v1, 0x0

    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    .line 245
    :try_start_0
    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_4

    .line 246
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 247
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v3

    .line 248
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v4

    .line 249
    invoke-virtual {v3, v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAccountByKey(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 251
    iget v6, v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    add-int/lit8 v6, v6, 0x1

    iput v6, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    .line 252
    iget-object v6, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_1
    :goto_0
    iget-object v6, v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    iput-object v6, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    .line 253
    :cond_2
    iget-wide v6, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    cmp-long v6, v6, v1

    if-gtz v6, :cond_3

    iget-wide v5, v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    iput-wide v5, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    .line 255
    :cond_3
    iget-wide v5, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    cmp-long v5, v5, v1

    if-gtz v5, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    .line 256
    :cond_4
    invoke-virtual {v3, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->upsertAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    .line 258
    const-string v3, "vault_v2"

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 259
    const-string v5, "last_capture_seq"

    invoke-interface {v3, v5, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    if-eqz p3, :cond_5

    const-wide/16 v5, 0x1

    add-long/2addr v1, v5

    .line 262
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v5, "last_capture_seq"

    invoke-interface {p3, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_5
    if-nez p2, :cond_7

    .line 265
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p2

    if-nez p2, :cond_6

    goto :goto_1

    .line 267
    :cond_6
    const-string p2, "active_email"

    const-string p3, ""

    invoke-interface {v3, p2, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 268
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    goto :goto_2

    .line 266
    :cond_7
    :goto_1
    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/TokenVault;->setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    :cond_8
    :goto_2
    monitor-exit v0

    return-wide v1

    .line 245
    :goto_3
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_9
    :goto_4
    monitor-exit v0

    return-wide v1
.end method

.method public static declared-synchronized savePatchProfile(Landroid/content/Context;Lcom/mahaan/tokensupport/data/PatchProfile;)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 860
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 861
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->savePatchProfile(Lcom/mahaan/tokensupport/data/PatchProfile;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 862
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static setAccentPreset(Landroid/content/Context;I)V
    .locals 2

    .line 750
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "accent_preset"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static declared-synchronized setAccountNickname(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 367
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 368
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 369
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAccountByKey(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 370
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-eqz p2, :cond_1

    .line 371
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    const-string p2, ""

    :goto_0
    iput-object p2, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    .line 372
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->upsertAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 373
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setActiveAccount(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 318
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 319
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAccountByKey(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 320
    monitor-exit v0

    return v1

    .line 321
    :cond_0
    :try_start_1
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v2

    .line 322
    const-string v3, "vault_v2"

    invoke-virtual {p0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 323
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "active_email"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 324
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 325
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 793
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_1
    :goto_0
    const-string p1, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    .line 794
    :goto_1
    const-string v1, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/TokenVault;->addCustomClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 795
    :cond_2
    const-string v1, "vault_v2"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "active_client_id"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 796
    monitor-exit v0

    return-void

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setAskOnLaunch(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 499
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 500
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 501
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 502
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p1

    .line 503
    iput-boolean p2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    .line 504
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 505
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 499
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method

.method public static setDefaultBrowser(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 766
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 767
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const-string v0, "default_browser_pkg"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static declared-synchronized setFallbackOnExpiry(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    .line 512
    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/TokenVault;->setPackagePoolMode(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 513
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setPackageAccountBinding(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_2

    .line 426
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 427
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 428
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 429
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p1

    if-nez p2, :cond_1

    .line 430
    const-string p2, ""

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    iput-object p2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    .line 431
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 432
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 426
    :cond_2
    :goto_2
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized setPackageClientId(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_2

    .line 459
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 460
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 461
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 462
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p1

    if-nez p2, :cond_1

    .line 463
    const-string p2, ""

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    iput-object p2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    .line 464
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 465
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 459
    :cond_2
    :goto_2
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized setPackagePoolMode(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 4

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_4

    .line 524
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 525
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p2, v2, :cond_1

    goto :goto_0

    :cond_1
    if-ne p2, v3, :cond_2

    move v2, v3

    goto :goto_0

    :cond_2
    move v2, v1

    .line 528
    :goto_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 529
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p1

    .line 530
    iput v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    if-lez v2, :cond_3

    move v1, v3

    .line 531
    :cond_3
    iput-boolean v1, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    .line 532
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 533
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 524
    :cond_4
    :goto_1
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized setPackageWorkspace(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_2

    .line 479
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 480
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 481
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 482
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p1

    if-nez p2, :cond_1

    .line 483
    const-string p2, ""

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    :goto_0
    iput-object p2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    .line 484
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 485
    monitor-exit v0

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 479
    :cond_2
    :goto_2
    monitor-exit v0

    return-void
.end method

.method public static setThemeMode(Landroid/content/Context;I)V
    .locals 2

    .line 742
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "theme_mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setUseCustomTabsEnabled(Landroid/content/Context;Z)V
    .locals 2

    .line 758
    const-string v0, "support"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "use_custom_tabs"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static syncLegacyCapturePrefs(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 4

    .line 1192
    const-string v0, "capture"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz p1, :cond_1

    .line 1193
    iget-object v1, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1196
    :cond_0
    const-string v1, "id_token"

    iget-object v2, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1197
    const-string v1, "email"

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1198
    const-string v1, "exp"

    iget-wide v2, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 1194
    :cond_1
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 1200
    :goto_1
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1201
    invoke-static {p0}, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;->reschedule(Landroid/content/Context;)V

    return-void
.end method

.method public static declared-synchronized toggleFavoritePackage(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lcom/mahaan/tokensupport/TokenVault;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 579
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 580
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->ensureMigrated(Landroid/content/Context;)V

    .line 581
    invoke-static {p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;

    move-result-object p0

    .line 582
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    move-result-object p1

    .line 583
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    .line 584
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V

    .line 585
    iget-boolean p0, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 579
    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return p0
.end method
