.class public final Lcom/mahaan/hook/x/a;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/hook/x/a$FoundKey;
    }
.end annotation


# static fields
.field public static FIREBASE_URL:Ljava/lang/String; = null

.field static final H:Landroid/os/Handler;

.field static final K_ACT:Ljava/lang/String; = "session_activatedAt"

.field static final K_EXP:Ljava/lang/String; = "session_expiresAt"

.field static final K_KEY:Ljava/lang/String; = "session_key"

.field static final K_LABEL:Ljava/lang/String; = "session_label"

.field static final K_OPEN:Ljava/lang/String; = "session_open"

.field static final K_ROLE:Ljava/lang/String; = "session_role"

.field static final K_SEEN_ANN:Ljava/lang/String; = "seen_announcement"

.field static final K_SEEN_COMMAND:Ljava/lang/String; = "seen_command"

.field static final K_SEEN_WELCOME:Ljava/lang/String; = "seen_welcome"

.field static final K_TYPE:Ljava/lang/String; = "session_type"

.field static final K_URL_OVERRIDE:Ljava/lang/String;

.field static final K_UUID:Ljava/lang/String; = "device_uuid"

.field public static MOD_ID:Ljava/lang/String;

.field public static final PREF:Ljava/lang/String;

.field static final P_APPS:Ljava/lang/String;

.field static final P_BANNED:Ljava/lang/String;

.field static final P_CONFIG:Ljava/lang/String;

.field static final P_DEVICES:Ljava/lang/String;

.field static final P_DOTJSON:Ljava/lang/String;

.field static final P_HINT_URL:Ljava/lang/String;

.field static final P_KEYS:Ljava/lang/String;

.field static final P_KEY_PREFIX:Ljava/lang/String;

.field static final P_LEGACY_CFG:Ljava/lang/String;

.field static final P_TRIALS:Ljava/lang/String;

.field static final P_UA:Ljava/lang/String;

.field static final P_YOUR_FB:Ljava/lang/String;

.field static final P_YOUR_PRJ:Ljava/lang/String;

.field static final SHOT_GUARD:Ljava/lang/Runnable;

.field static final SHOT_LOCK:Ljava/lang/Object;

.field static actRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field static app:Landroid/content/Context;

.field static appId:Ljava/lang/String;

.field static config:Lorg/json/JSONObject;

.field static deviceId:Ljava/lang/String;

.field static volatile keyLookupNetFail:Z

.field static lcRegistered:Z

.field static lockUntil:J

.field static loginEtRef:Landroid/widget/EditText;

.field static loginShowing:Z

.field static shotApp:Landroid/app/Application;

.field static shotGuardRunning:Z

.field static shotLifecycleRegistered:Z

.field static final shotWindows:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/Window;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field static showing:Landroid/app/Dialog;

.field static sp:Landroid/content/SharedPreferences;

.field static starting:Z

.field static volatile syncActive:Z

.field static syncConn:Ljava/net/HttpURLConnection;

.field static volatile syncKeyActive:Z

.field static syncKeyConn:Ljava/net/HttpURLConnection;

.field static syncKeyObj:Lorg/json/JSONObject;

.field static syncKeyThread:Ljava/lang/Thread;

.field static syncKeyUpper:Ljava/lang/String;

.field static syncThread:Ljava/lang/Thread;

.field static typedRestore:Ljava/lang/String;

.field static wrongCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/16 v0, 0x17

    .line 86
    new-array v0, v0, [I

    fill-array-data v0, :array_104

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->P_LEGACY_CFG:Ljava/lang/String;

    const/16 v0, 0xd

    .line 87
    new-array v1, v0, [I

    fill-array-data v1, :array_136

    invoke-static {v1}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/mahaan/hook/x/a;->P_APPS:Ljava/lang/String;

    const/16 v1, 0xc

    .line 88
    new-array v2, v1, [I

    fill-array-data v2, :array_154

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_CONFIG:Ljava/lang/String;

    const/16 v2, 0xa

    .line 89
    new-array v2, v2, [I

    fill-array-data v2, :array_170

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_KEYS:Ljava/lang/String;

    const/16 v2, 0xb

    .line 90
    new-array v2, v2, [I

    fill-array-data v2, :array_188

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_KEY_PREFIX:Ljava/lang/String;

    const/16 v2, 0x14

    .line 91
    new-array v2, v2, [I

    fill-array-data v2, :array_1a2

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_BANNED:Ljava/lang/String;

    const/16 v2, 0x8

    .line 92
    new-array v2, v2, [I

    fill-array-data v2, :array_1ce

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_TRIALS:Ljava/lang/String;

    const/16 v2, 0x9

    .line 93
    new-array v2, v2, [I

    fill-array-data v2, :array_1e2

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_DEVICES:Ljava/lang/String;

    const/16 v2, 0xe

    const/4 v3, 0x0

    const/16 v4, 0x74

    const/4 v5, 0x7

    .line 94
    filled-new-array {v4, v0, v5, v2, v3}, [I

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_DOTJSON:Ljava/lang/String;

    .line 95
    new-array v2, v0, [I

    fill-array-data v2, :array_1f8

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_YOUR_FB:Ljava/lang/String;

    .line 96
    new-array v2, v1, [I

    fill-array-data v2, :array_216

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_YOUR_PRJ:Ljava/lang/String;

    const/16 v2, 0x29

    .line 97
    new-array v2, v2, [I

    fill-array-data v2, :array_232

    invoke-static {v2}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/mahaan/hook/x/a;->P_HINT_URL:Ljava/lang/String;

    .line 98
    new-array v0, v0, [I

    fill-array-data v0, :array_288

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->P_UA:Ljava/lang/String;

    const/16 v0, 0x34

    .line 102
    new-array v0, v0, [I

    fill-array-data v0, :array_2a6

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->FIREBASE_URL:Ljava/lang/String;

    .line 105
    const-string v0, ""

    sput-object v0, Lcom/mahaan/hook/x/a;->MOD_ID:Ljava/lang/String;

    .line 108
    new-array v0, v1, [I

    fill-array-data v0, :array_312

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->PREF:Ljava/lang/String;

    const/16 v0, 0x11

    .line 120
    new-array v0, v0, [I

    fill-array-data v0, :array_32e

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->sd([I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->K_URL_OVERRIDE:Ljava/lang/String;

    .line 122
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    .line 123
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/mahaan/hook/x/a;->actRef:Ljava/lang/ref/WeakReference;

    .line 126
    const-string v0, ""

    sput-object v0, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    .line 127
    const-string v0, ""

    sput-object v0, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    .line 133
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/mahaan/hook/x/a;->SHOT_LOCK:Ljava/lang/Object;

    .line 134
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/mahaan/hook/x/a;->shotWindows:Ljava/util/WeakHashMap;

    .line 146
    const-string v0, ""

    sput-object v0, Lcom/mahaan/hook/x/a;->syncKeyUpper:Ljava/lang/String;

    .line 1172
    new-instance v0, Lcom/mahaan/hook/x/a$20;

    invoke-direct {v0}, Lcom/mahaan/hook/x/a$20;-><init>()V

    sput-object v0, Lcom/mahaan/hook/x/a;->SHOT_GUARD:Ljava/lang/Runnable;

    return-void

    :array_104
    .array-data 4
        0x75
        0x9
        0x7
        0xc
        0x1
        0x3f
        0x1b
        0x2a
        0x3
        0x1f
        0x2c
        0x36
        0x15
        0xc
        0x1e
        0x3b
        0x3
        0x10
        0x4a
        0x1b
        0x2d
        0x4
        0x16
    .end array-data

    :array_136
    .array-data 4
        0x75
        0x9
        0x7
        0xc
        0x1
        0x3f
        0x1b
        0x2a
        0x3
        0x1f
        0x2c
        0x1a
        0x59
    .end array-data

    :array_154
    .array-data 4
        0x75
        0x4
        0x1b
        0xf
        0x8
        0x32
        0xf
        0x5b
        0x8
        0x1c
        0x33
        0x7
    .end array-data

    :array_170
    .array-data 4
        0x75
        0xc
        0x11
        0x18
        0x1d
        0x75
        0x2
        0x6
        0xd
        0x1
    .end array-data

    :array_188
    .array-data 4
        0x75
        0xc
        0x11
        0x18
        0x1d
        0x74
        0x3
        0x10
        0x1b
        0x1c
        0x73
    .end array-data

    :array_1a2
    .array-data 4
        0x75
        0xc
        0x11
        0x18
        0x1d
        0x74
        0xa
        0x14
        0xc
        0x1
        0x39
        0xd
        0x32
        0x6
        0x6
        0x34
        0x9
        0x12
        0x17
        0x5e
    .end array-data

    :array_1ce
    .array-data 4
        0x75
        0x13
        0x6
        0x8
        0xf
        0x37
        0x1b
        0x5a
    .end array-data

    :array_1e2
    .array-data 4
        0x75
        0x3
        0x11
        0x17
        0x7
        0x38
        0xd
        0x6
        0x4d
    .end array-data

    :array_1f8
    .array-data 4
        0x3
        0x28
        0x21
        0x33
        0x43
        0x1d
        0x21
        0x27
        0x27
        0x2d
        0x1d
        0x3a
        0x33
    .end array-data

    :array_216
    .array-data 4
        0x23
        0x8
        0x1
        0x13
        0x43
        0x2b
        0x1a
        0x1a
        0x8
        0xa
        0x3f
        0x1d
    .end array-data

    :array_232
    .array-data 4
        0x32
        0x13
        0x0
        0x11
        0x1d
        0x61
        0x47
        0x5a
        0x1b
        0x0
        0x29
        0x1b
        0x5b
        0x13
        0x2
        0x32
        0x0
        0x12
        0x7
        0x5
        0x70
        0xd
        0x11
        0x17
        0x17
        0x3d
        0xd
        0xa
        0x3
        0x17
        0x1
        0x19
        0x3b
        0x5
        0x15
        0x12
        0xb
        0x75
        0x9
        0x5
        0x12
    .end array-data

    :array_288
    .array-data 4
        0x14
        0x34
        0x39
        0x2e
        0x2a
        0x8
        0x45
        0x39
        0xd
        0x8
        0x35
        0x7
        0x59
    .end array-data

    :array_2a6
    .array-data 4
        0x32
        0x13
        0x0
        0x11
        0x1d
        0x61
        0x47
        0x5a
        0xc
        0x1c
        0x31
        0x6
        0x12
        0x10
        0x5d
        0x36
        0xf
        0xe
        0x49
        0x1d
        0x31
        0xc
        0x11
        0xb
        0x5f
        0x3b
        0x9
        0x1f
        0x7
        0x6
        0xc
        0x19
        0x77
        0x15
        0x0
        0x5
        0xc
        0x75
        0xe
        0x1c
        0x10
        0xa
        0x3e
        0x8
        0x5
        0x6
        0x19
        0x32
        0x44
        0x14
        0xb
        0x1c
    .end array-data

    :array_312
    .array-data 4
        0x34
        0x14
        0x19
        0xe
        0xa
        0x28
        0x37
        0x19
        0xd
        0x8
        0x35
        0x7
    .end array-data

    :array_32e
    .array-data 4
        0x3c
        0xe
        0x6
        0x4
        0xc
        0x3a
        0x1b
        0x10
        0x3d
        0x0
        0x2a
        0xc
        0x4
        0x11
        0x19
        0x39
        0xf
    .end array-data
.end method

.method public constructor <init>()V
    .registers 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static act()Landroid/app/Activity;
    .registers 1

    .line 183
    sget-object v0, Lcom/mahaan/hook/x/a;->actRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0
.end method

.method static afterAnnouncement(Landroid/app/Activity;)V
    .registers 4

    .line 797
    invoke-static {}, Lcom/mahaan/hook/x/a;->loginRequired()Z

    move-result v0

    if-nez v0, :cond_24

    .line 799
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    .line 800
    invoke-static {p0, v0}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 802
    :cond_11
    invoke-static {}, Lcom/mahaan/hook/x/a;->releaseStarting()V

    .line 803
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    .line 804
    sget-object p0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v0, Lcom/mahaan/hook/x/a$15;

    invoke-direct {v0}, Lcom/mahaan/hook/x/a$15;-><init>()V

    const-wide/16 v1, 0x12c

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 813
    :cond_24
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v1, "session_key"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4d

    .line 814
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4d

    .line 815
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 816
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/hook/x/a$16;

    invoke-direct {v1, p0}, Lcom/mahaan/hook/x/a$16;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 864
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 867
    :cond_4d
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V

    return-void
.end method

.method static afterBannedCheck(Landroid/app/Activity;)V
    .registers 20

    .line 691
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "maintenance"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_b4

    .line 692
    :goto_c
    const-string v1, "imageUrl"

    const-string v2, "button"

    const-string v3, "message"

    const-string v4, "title"

    const-string v5, "enabled"

    const-string v6, ""

    const/4 v7, 0x0

    if-eqz v0, :cond_55

    :try_start_1b
    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_55

    .line 693
    const-string v10, "!"

    const-string v5, "MAINTENANCE"

    .line 694
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v4, "Ektu pore abar try koro."

    .line 695
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 696
    invoke-virtual {v0, v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "OK"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lcom/mahaan/hook/x/a$8;

    invoke-direct {v14, v0}, Lcom/mahaan/hook/x/a$8;-><init>(Lorg/json/JSONObject;)V

    const-string v15, "EXIT"

    new-instance v16, Lcom/mahaan/hook/x/a$9;

    invoke-direct/range {v16 .. v16}, Lcom/mahaan/hook/x/a$9;-><init>()V

    .line 705
    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const/16 v17, 0x1

    move-object/from16 v9, p0

    .line 693
    invoke-static/range {v9 .. v18}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void

    .line 708
    :cond_55
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v8, "forceUpdate"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_b0

    .line 709
    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_b0

    .line 710
    const-string v5, "versionCode"

    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 711
    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionCode()I

    move-result v7

    if-le v5, v7, :cond_b0

    .line 712
    const-string v5, "mandatory"

    const/4 v7, 0x1

    invoke-virtual {v0, v5, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 713
    const-string v5, "\u2191"

    const-string v7, "FORCE UPDATE"

    .line 714
    invoke-virtual {v0, v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v7, "New version available. Update korlei chalbe."

    .line 715
    invoke-virtual {v0, v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "UPDATE NOW"

    .line 716
    invoke-virtual {v0, v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v7, v5

    new-instance v5, Lcom/mahaan/hook/x/a$10;

    invoke-direct {v5, v0}, Lcom/mahaan/hook/x/a$10;-><init>(Lorg/json/JSONObject;)V

    if-eqz v8, :cond_97

    .line 721
    const-string v9, "EXIT"

    goto :goto_99

    :cond_97
    const-string v9, "LATER"

    :goto_99
    move-object v10, v7

    new-instance v7, Lcom/mahaan/hook/x/a$11;

    move-object/from16 v11, p0

    invoke-direct {v7, v8, v11}, Lcom/mahaan/hook/x/a$11;-><init>(ZLandroid/app/Activity;)V

    .line 726
    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v1, v4

    move-object v4, v2

    move-object v2, v1

    move-object v6, v9

    move-object v1, v10

    move-object v9, v0

    move-object v0, v11

    .line 713
    invoke-static/range {v0 .. v9}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void

    .line 730
    :cond_b0
    invoke-static/range {p0 .. p0}, Lcom/mahaan/hook/x/a;->proceedAfterUpdate(Landroid/app/Activity;)V
    :try_end_b3
    .catchall {:try_start_1b .. :try_end_b3} :catchall_b4

    return-void

    .line 732
    :catchall_b4
    invoke-static/range {p0 .. p0}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V

    return-void
.end method

.method static afterCommand(Landroid/app/Activity;)V
    .registers 16

    .line 772
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "announcement"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 773
    :goto_c
    sget-object v1, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v2, "seen_announcement"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_79

    .line 774
    const-string v4, "enabled"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_79

    .line 775
    const-string v4, "id"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 776
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_79

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_79

    .line 777
    sget-object v1, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 778
    const-string v1, "link"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 779
    const-string v2, "title"

    const-string v4, "NOTICE"

    .line 780
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "message"

    .line 781
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v2, "button"

    .line 782
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "OK"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/mahaan/hook/x/a$14;

    invoke-direct {v10, v1, p0}, Lcom/mahaan/hook/x/a$14;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    const-string v1, "imageUrl"

    .line 789
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 779
    const-string v6, "\u25ce"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v14}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void

    :cond_79
    move-object v5, p0

    .line 793
    invoke-static {v5}, Lcom/mahaan/hook/x/a;->afterAnnouncement(Landroid/app/Activity;)V

    return-void
.end method

.method static afterConfig(Landroid/app/Activity;)V
    .registers 11

    .line 644
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v1, "active"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_47

    .line 645
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v1, "appOff"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 646
    const-string v2, "\u2715"
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_56

    .line 647
    const-string v1, "APP IS OFF"

    if-nez v0, :cond_1b

    :goto_19
    move-object v3, v1

    goto :goto_22

    :cond_1b
    :try_start_1b
    const-string v3, "title"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_19

    :goto_22
    if-nez v0, :cond_28

    .line 648
    const-string v0, "Admin app ta ekhn off kore rekheche.\nEktu pore abar try koro, othoba admin-er sathe contact koro."

    :goto_26
    move-object v4, v0

    goto :goto_31

    .line 649
    :cond_28
    const-string v1, "message"

    const-string v4, "Admin app ta ekhn off kore rekheche."

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_26

    .line 650
    :goto_31
    invoke-static {}, Lcom/mahaan/hook/x/a;->contactButtonText()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/mahaan/hook/x/a$5;

    invoke-direct {v6}, Lcom/mahaan/hook/x/a$5;-><init>()V

    const-string v7, "EXIT"

    new-instance v8, Lcom/mahaan/hook/x/a$6;

    invoke-direct {v8}, Lcom/mahaan/hook/x/a$6;-><init>()V
    :try_end_41
    .catchall {:try_start_1b .. :try_end_41} :catchall_56

    const/4 v9, 0x1

    move-object v1, p0

    .line 646
    :try_start_43
    invoke-static/range {v1 .. v9}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    return-void

    :cond_47
    move-object v1, p0

    .line 659
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/mahaan/hook/x/a$7;

    invoke-direct {v0}, Lcom/mahaan/hook/x/a$7;-><init>()V

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 682
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_55
    .catchall {:try_start_43 .. :try_end_55} :catchall_57

    return-void

    :catchall_56
    move-object v1, p0

    .line 684
    :catchall_57
    invoke-static {v1}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V

    return-void
.end method

.method static allowShots(Landroid/app/Activity;)V
    .registers 1

    if-nez p0, :cond_3

    goto :goto_c

    .line 1077
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->clearActivitySecure(Landroid/app/Activity;)V

    .line 1078
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->installShotLifecycle(Landroid/app/Activity;)V

    .line 1079
    invoke-static {}, Lcom/mahaan/hook/x/a;->startShotGuard()V
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_c

    :catchall_c
    :goto_c
    return-void
.end method

.method static allowShots(Landroid/view/Window;)V
    .registers 1

    if-nez p0, :cond_3

    goto :goto_9

    .line 1201
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->clearSecure(Landroid/view/Window;)V

    .line 1202
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->hookShotsOnWindow(Landroid/view/Window;)V
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_9

    :catchall_9
    :goto_9
    return-void
.end method

.method static appBase()Ljava/lang/String;
    .registers 2

    .line 289
    sget-object v0, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_10

    :cond_a
    invoke-static {}, Lcom/mahaan/hook/x/a;->resolveAppId()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    .line 290
    :cond_10
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->baseUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_APPS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static appVersionCode()I
    .registers 5

    const/4 v0, 0x1

    .line 218
    :try_start_1
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_8

    goto :goto_a

    .line 219
    :cond_8
    sget-object v1, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    :goto_a
    if-nez v1, :cond_d

    return v0

    .line 221
    :cond_d
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    const/4 v4, 0x0

    if-lt v2, v3, :cond_26

    .line 222
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    long-to-int v1, v0

    return v1

    .line 224
    :cond_26
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget v0, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_34

    :catchall_34
    return v0
.end method

.method static appVersionName()Ljava/lang/String;
    .registers 4

    .line 232
    const-string v0, "1.0"

    :try_start_2
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_9

    goto :goto_b

    .line 233
    :cond_9
    sget-object v1, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    :goto_b
    if-nez v1, :cond_e

    return-object v0

    .line 235
    :cond_e
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_1d
    .catchall {:try_start_2 .. :try_end_1d} :catchall_1d

    :catchall_1d
    return-object v0
.end method

.method static applyPatchTo(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;Z)V
    .registers 8

    if-eqz p0, :cond_c5

    if-nez p1, :cond_6

    goto/16 :goto_c5

    .line 2610
    :cond_6
    :try_start_6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2611
    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 2612
    :goto_13
    array-length v3, p1

    if-ge v2, v3, :cond_26

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_23

    aget-object v3, p1, v2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 2613
    :cond_26
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_53

    if-nez p3, :cond_30

    goto/16 :goto_c5

    .line 2616
    :cond_30
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p1

    :goto_34
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_c5

    .line 2617
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 2618
    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 2619
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne v0, v1, :cond_4b

    goto :goto_4f

    .line 2620
    :cond_4b
    invoke-virtual {p0, p3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_34

    .line 2619
    :cond_4f
    :goto_4f
    invoke-virtual {p0, p3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    goto :goto_34

    .line 2625
    :cond_53
    :goto_53
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    if-ge v1, p1, :cond_79

    .line 2626
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_75

    .line 2628
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 2629
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_75
    move-object p0, p1

    add-int/lit8 v1, v1, 0x1

    goto :goto_53

    .line 2633
    :cond_79
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p3, :cond_94

    .line 2635
    new-instance p3, Lorg/json/JSONObject;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-void

    .line 2638
    :cond_94
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    if-nez p3, :cond_a2

    .line 2640
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    .line 2641
    invoke-virtual {p0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2643
    :cond_a2
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    :goto_a6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_c5

    .line 2644
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 2645
    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_c1

    .line 2646
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-ne v0, v1, :cond_bd

    goto :goto_c1

    .line 2647
    :cond_bd
    invoke-virtual {p3, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_a6

    .line 2646
    :cond_c1
    :goto_c1
    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
    :try_end_c4
    .catchall {:try_start_6 .. :try_end_c4} :catchall_c5

    goto :goto_a6

    :catchall_c5
    :cond_c5
    :goto_c5
    return-void
.end method

.method static attachTrialInfoBlocking(Lcom/mahaan/hook/x/a$FoundKey;)V
    .registers 10

    const-wide/16 v0, 0x0

    .line 439
    :try_start_2
    iput-wide v0, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    const/4 v2, 0x0

    .line 440
    iput-boolean v2, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    if-eqz p0, :cond_97

    .line 441
    iget-object v3, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    if-nez v3, :cond_f

    goto/16 :goto_97

    .line 442
    :cond_f
    const-string v3, "trial"

    iget-object v4, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v5, "type"

    const-string v6, "full"

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3
    :try_end_1f
    .catchall {:try_start_2 .. :try_end_1f} :catchall_97

    if-nez v3, :cond_23

    goto/16 :goto_97

    :cond_23
    const/4 v3, 0x0

    :goto_24
    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ge v2, v4, :cond_6f

    if-nez v3, :cond_6f

    .line 446
    :try_start_2a
    const-string v4, "GET"

    iget-object v6, p0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-static {v6}, Lcom/mahaan/hook/x/a;->trialRecordUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/16 v8, 0x1b58

    invoke-static {v4, v6, v7, v8}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4
    :try_end_39
    .catchall {:try_start_2a .. :try_end_39} :catchall_64

    if-eqz v4, :cond_65

    .line 449
    :try_start_3b
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 450
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_60

    const-string v4, "null"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_60

    .line 451
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 452
    const-string v3, "activatedAt"

    invoke-virtual {v4, v3, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v6, v3, v0

    if-lez v6, :cond_60

    .line 453
    iput-wide v3, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    iput-boolean v5, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z
    :try_end_60
    .catchall {:try_start_3b .. :try_end_60} :catchall_62

    :cond_60
    :goto_60
    const/4 v3, 0x1

    goto :goto_65

    :catchall_62
    nop

    goto :goto_60

    :catchall_64
    nop

    :cond_65
    :goto_65
    if-nez v3, :cond_6c

    const-wide/16 v4, 0xfa

    .line 458
    :try_start_69
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_6c
    .catchall {:try_start_69 .. :try_end_6c} :catchall_6c

    :catchall_6c
    :cond_6c
    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_6f
    if-nez v3, :cond_97

    .line 460
    :try_start_71
    sget-object v2, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    if-eqz v2, :cond_97

    iget-object v2, p0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    sget-object v3, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v4, "session_key"

    const-string v6, ""

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_97

    .line 461
    sget-object v2, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v3, "session_activatedAt"

    invoke-interface {v2, v3, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_97

    .line 462
    iput-wide v2, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    iput-boolean v5, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z
    :try_end_97
    .catchall {:try_start_71 .. :try_end_97} :catchall_97

    :catchall_97
    :cond_97
    :goto_97
    return-void
.end method

.method static bannedUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appBase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_BANNED:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/mahaan/hook/x/a;->P_DOTJSON:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static baseUrl()Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    .line 246
    :try_start_1
    sget-object v1, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    if-nez v1, :cond_6

    goto :goto_e

    :cond_6
    sget-object v2, Lcom/mahaan/hook/x/a;->K_URL_OVERRIDE:Ljava/lang/String;

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_d

    goto :goto_e

    :catchall_d
    nop

    :goto_e
    if-eqz v0, :cond_1a

    .line 249
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1c

    :cond_1a
    sget-object v0, Lcom/mahaan/hook/x/a;->FIREBASE_URL:Ljava/lang/String;

    .line 250
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 251
    :goto_20
    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_34

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_20

    .line 252
    :cond_34
    sget-object v2, Lcom/mahaan/hook/x/a;->P_LEGACY_CFG:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_49

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v4, v2

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 253
    :cond_49
    :goto_49
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_49

    :cond_5a
    return-object v0
.end method

.method static bindKeyBlocking(Ljava/lang/String;J)V
    .registers 4

    const/4 v0, 0x1

    .line 399
    invoke-static {p0, p1, p2, v0}, Lcom/mahaan/hook/x/a;->bindKeyBlocking(Ljava/lang/String;JZ)V

    return-void
.end method

.method static bindKeyBlocking(Ljava/lang/String;JZ)V
    .registers 4

    .line 395
    invoke-static {p0, p1, p2, p3}, Lcom/mahaan/hook/x/a;->bindKeyBlockingSync(Ljava/lang/String;JZ)Z

    return-void
.end method

.method static bindKeyBlockingSync(Ljava/lang/String;JZ)Z
    .registers 8

    const/4 v0, 0x0

    .line 384
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    if-eqz p3, :cond_f

    .line 385
    const-string p3, "deviceId"

    sget-object v2, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v1, p3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_f
    const-wide/16 v2, 0x0

    cmp-long p3, p1, v2

    if-lez p3, :cond_1a

    .line 386
    const-string p3, "activatedAt"

    invoke-virtual {v1, p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 387
    :cond_1a
    const-string p1, "PATCH"

    invoke-static {p0}, Lcom/mahaan/hook/x/a;->keyUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p3, 0x1f40

    invoke-static {p1, p0, p2, p3}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_2e

    if-eqz p0, :cond_2e

    const/4 p0, 0x1

    return p0

    :catchall_2e
    :cond_2e
    return v0
.end method

.method static cAccent()I
    .registers 2

    .line 1016
    const-string v0, "accent"

    const v1, -0xff1a01

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->themeColor(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static cBg()I
    .registers 2

    .line 1019
    const-string v0, "bg"

    const v1, -0xf2f4e6

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->themeColor(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static cCard()I
    .registers 2

    .line 1020
    const-string v0, "card"

    const v1, -0xe8ecd9

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->themeColor(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static cGlow1()I
    .registers 2

    .line 1017
    const-string v0, "glow1"

    const v1, -0x84d009

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->themeColor(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static cGlow2()I
    .registers 2

    .line 1018
    const-string v0, "glow2"

    const v1, -0xff1a01

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->themeColor(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static cPrimary()I
    .registers 2

    .line 1015
    const-string v0, "primary"

    const v1, -0x93a319

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->themeColor(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static circleBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 9

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1475
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    .line 1476
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-gtz v2, :cond_13

    goto :goto_42

    :cond_13
    sub-int/2addr v0, v2

    .line 1478
    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    invoke-static {p0, v0, v1, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1479
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v2, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1480
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1481
    new-instance v4, Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 1482
    new-instance v5, Landroid/graphics/BitmapShader;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v5, v0, v6, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v0, v2

    .line 1483
    invoke-virtual {v3, v0, v0, v0, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    :try_end_41
    .catchall {:try_start_4 .. :try_end_41} :catchall_42

    return-object v1

    :catchall_42
    :goto_42
    return-object p0
.end method

.method static clearActivitySecure(Landroid/app/Activity;)V
    .registers 3

    if-nez p0, :cond_3

    goto :goto_19

    .line 1087
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 1089
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->clearSecure(Landroid/view/Window;)V

    .line 1090
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->hookShotsOnWindow(Landroid/view/Window;)V

    .line 1092
    :cond_f
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_19

    const/4 v0, 0x1

    .line 1093
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRecentsScreenshotEnabled(Z)V
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_19

    :catchall_19
    :cond_19
    :goto_19
    return-void
.end method

.method static clearSecure(Landroid/view/Window;)V
    .registers 3

    if-nez p0, :cond_3

    goto :goto_18

    .line 1102
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 1103
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v1, v1, 0x2000

    if-eqz v1, :cond_18

    .line 1104
    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v1, v1, -0x2001

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    .line 1105
    invoke-virtual {p0, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_18

    :catchall_18
    :cond_18
    :goto_18
    return-void
.end method

.method static clearSession()V
    .registers 2

    .line 995
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_key"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_label"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_type"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_role"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_open"

    .line 996
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_activatedAt"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_expiresAt"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_33
    .catchall {:try_start_0 .. :try_end_33} :catchall_33

    :catchall_33
    return-void
.end method

.method static computeExpiry(Lorg/json/JSONObject;)J
    .registers 3

    const-wide/16 v0, 0x0

    .line 945
    invoke-static {p0, v0, v1}, Lcom/mahaan/hook/x/a;->computeExpiry(Lorg/json/JSONObject;J)J

    move-result-wide v0

    return-wide v0
.end method

.method static computeExpiry(Lorg/json/JSONObject;J)J
    .registers 12

    const-wide/16 v0, 0x0

    if-nez p0, :cond_5

    return-wide v0

    .line 930
    :cond_5
    const-string v2, "type"

    const-string v3, "full"

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 931
    const-string v3, "expiresAt"

    invoke-virtual {p0, v3, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 932
    const-string v5, "trial"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_44

    cmp-long v2, p1, v0

    if-lez v2, :cond_20

    goto :goto_26

    .line 933
    :cond_20
    const-string p1, "activatedAt"

    invoke-virtual {p0, p1, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    .line 934
    :goto_26
    const-string v2, "trialDays"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long p0, p1, v0

    if-lez p0, :cond_44

    cmp-long p0, v5, v0

    if-lez p0, :cond_44

    const-wide/32 v7, 0x5265c00

    mul-long v5, v5, v7

    add-long/2addr p1, v5

    cmp-long p0, v3, v0

    if-nez p0, :cond_3f

    return-wide p1

    .line 938
    :cond_3f
    invoke-static {v3, v4, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_44
    return-wide v3
.end method

.method static configUrl()Ljava/lang/String;
    .registers 2

    .line 294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appBase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_CONFIG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static contactButtonText()Ljava/lang/String;
    .registers 3

    .line 1032
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "contact"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_c
    if-eqz v0, :cond_1f

    .line 1034
    const-string v1, "label"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 1035
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1f

    return-object v0

    .line 1037
    :cond_1f
    const-string v0, "ADMIN CONTACT"

    return-object v0
.end method

.method static contactShowInDialog()Z
    .registers 3

    .line 1041
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "contact"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_c
    const/4 v1, 0x1

    if-nez v0, :cond_10

    return v1

    .line 1043
    :cond_10
    const-string v2, "showInDialog"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method static contactUrl()Ljava/lang/String;
    .registers 3

    .line 1023
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "contact"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1024
    :goto_c
    const-string v1, "telegram"

    if-eqz v0, :cond_1f

    .line 1025
    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f

    .line 1026
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1f

    return-object v0

    .line 1028
    :cond_1f
    invoke-static {v1}, Lcom/mahaan/hook/x/a;->linkUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static defaultConfig()Lorg/json/JSONObject;
    .registers 2

    .line 599
    :try_start_0
    const-string v0, "{\"version\":6,\"loginRequired\":false,\"active\":true,\"images\":{\"loginLogoUrl\":\"\",\"loginBannerUrl\":\"\",\"loginBgUrl\":\"\"},\"theme\":{\"primary\":\"#6C5CE7\",\"accent\":\"#00E5FF\",\"glow1\":\"#7B2FF7\",\"glow2\":\"#00E5FF\",\"bg\":\"#0D0B1A\",\"card\":\"#171327\"},\"loginDialog\":{\"title\":\"MAHAAN ULTRA\",\"message\":\"Trial \u00b7 VIP \u00b7 Name \u00b7 Full \u2014 live from Firebase\",\"inputLabel\":\"LOGIN KEY / NAME\",\"hint\":\"ENTER KEY / NAME\",\"positive\":\"UNLOCK\",\"negative\":\"EXIT\",\"successToast\":\"WELCOME\",\"empty\":\"Age key likho.\",\"wrong\":\"Wrong key.\",\"expired\":\"Key expired.\",\"deviceLocked\":\"Ei key onno device e bound ache.\",\"maxAttempts\":5,\"logoText\":\"NS\",\"footerText\":\"MAHAAN ULTRA\",\"showAttempts\":true},\"splash\":{\"title\":\"MAHAAN ULTRA\",\"subtitle\":\"Connecting...\"},\"features\":{\"deviceBind\":true,\"pasteButton\":true,\"contactButton\":true,\"serverUrlEditable\":true,\"allowOfflineGrace\":true},\"command\":{\"action\":\"NONE\",\"id\":\"\",\"title\":\"MAHAAN NOTICE\",\"message\":\"\",\"button\":\"OK\",\"url\":\"\",\"imageUrl\":\"\"},\"announcement\":{\"enabled\":false,\"id\":\"\",\"title\":\"NOTICE\",\"message\":\"\",\"button\":\"OK\",\"link\":\"\",\"imageUrl\":\"\"},\"welcome\":{\"enabled\":false,\"id\":\"\",\"title\":\"WELCOME\",\"message\":\"\",\"button\":\"OK\",\"link\":\"\",\"imageUrl\":\"\"},\"forceUpdate\":{\"enabled\":false,\"mandatory\":true,\"versionCode\":2,\"title\":\"FORCE UPDATE\",\"message\":\"\",\"button\":\"UPDATE NOW\",\"url\":\"\",\"imageUrl\":\"\"},\"maintenance\":{\"enabled\":false,\"title\":\"MAINTENANCE\",\"message\":\"Ektu pore abar try koro.\",\"button\":\"OK\",\"url\":\"\",\"imageUrl\":\"\"},\"contact\":{\"telegram\":\"\",\"label\":\"ADMIN CONTACT\",\"showInDialog\":true},\"links\":{},\"appOff\":{\"title\":\"APP IS OFF\",\"message\":\"Admin app ta ekhn off kore rekheche.\"}}"

    .line 610
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_0 .. :try_end_7} :catchall_8

    return-object v1

    .line 612
    :catchall_8
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    return-object v0
.end method

.method static deviceRecordUrl()Ljava/lang/String;
    .registers 2

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appBase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_DEVICES:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_DOTJSON:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static deviceShort()Ljava/lang/String;
    .registers 4

    .line 211
    sget-object v0, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    .line 212
    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0xc

    if-le v1, v2, :cond_33

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_33
    return-object v0
.end method

.method static dismissShowing()V
    .registers 3

    .line 1322
    sget-object v0, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    const/4 v1, 0x0

    .line 1323
    sput-object v1, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    const/4 v2, 0x0

    .line 1324
    sput-boolean v2, Lcom/mahaan/hook/x/a;->loginShowing:Z

    .line 1325
    sput-object v1, Lcom/mahaan/hook/x/a;->loginEtRef:Landroid/widget/EditText;

    if-eqz v0, :cond_15

    .line 1327
    :try_start_c
    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_15

    :catchall_15
    :cond_15
    return-void
.end method

.method static dp(Landroid/content/Context;I)I
    .registers 2

    int-to-float p1, p1

    .line 1070
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static enterHome(Landroid/app/Activity;Z)V
    .registers 25

    move-object/from16 v0, p0

    .line 2233
    const-string v1, "session_key"

    const-string v2, ""

    .line 0
    const-string v6, "MAHAAN ULTRA \u00b7 Online Login \u00b7 v"

    const-string v3, "\u25cf "

    .line 2233
    invoke-static {}, Lcom/mahaan/hook/x/a;->releaseStarting()V

    .line 2234
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 2235
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v4

    if-nez v4, :cond_26

    .line 2237
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    .line 2238
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/hook/x/a$43;

    invoke-direct {v1}, Lcom/mahaan/hook/x/a$43;-><init>()V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_26
    const/4 v7, 0x1

    .line 2247
    :try_start_27
    sget-object v4, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v5, "session_label"

    const-string v8, "MAHAAN"

    invoke-interface {v4, v1, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v5, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2248
    sget-object v5, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v5, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2249
    sget-object v5, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v8, "session_type"

    const-string v9, "full"

    invoke-interface {v5, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2250
    sget-object v8, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v9, "session_role"

    const-string v10, "user"

    invoke-interface {v8, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2251
    sget-object v9, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v10, "session_open"

    const-string v11, "HOME"

    invoke-interface {v9, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2252
    sget-object v10, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v11, "session_expiresAt"

    const-wide/16 v12, 0x0

    invoke-interface {v10, v11, v12, v13}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 2253
    sget-object v14, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v14, :cond_6b

    move-wide/from16 v16, v12

    const/4 v12, 0x0

    goto :goto_73

    :cond_6b
    move-wide/from16 v16, v12

    const-string v12, "loginDialog"

    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12
    :try_end_73
    .catchall {:try_start_27 .. :try_end_73} :catchall_5c2

    .line 2254
    :goto_73
    const-string v13, "WELCOME TO MAHAAN WORLD "

    if-nez v12, :cond_78

    goto :goto_7e

    :cond_78
    :try_start_78
    const-string v14, "successToast"

    invoke-virtual {v12, v14, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 2255
    :goto_7e
    const-string v12, "admin"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    .line 2257
    new-instance v14, Landroid/widget/ScrollView;

    invoke-direct {v14, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2258
    invoke-static {}, Lcom/mahaan/hook/x/a;->cBg()I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 2260
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2261
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x12

    move-wide/from16 v18, v10

    .line 2262
    invoke-static {v0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v11

    move/from16 v20, v12

    invoke-static {v0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    const/16 v7, 0x16

    move-object/from16 v21, v13

    invoke-static {v0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v15, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2263
    invoke-virtual {v14, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2266
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 2267
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x11

    .line 2268
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v12, 0x14

    .line 2269
    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v7

    move-object/from16 v22, v14

    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v10, v13, v11, v7, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2270
    invoke-static {}, Lcom/mahaan/hook/x/a;->cGlow1()I

    move-result v7

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v11

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v13

    filled-new-array {v7, v11, v13}, [I

    move-result-object v7

    const/16 v11, 0x16

    invoke-static {v7, v11, v0}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2272
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x4c

    .line 2273
    invoke-static {v0, v11}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v11

    .line 2274
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v11, 0x1

    .line 2275
    iput v11, v13, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2276
    invoke-virtual {v7, v13}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2278
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2279
    invoke-static {}, Lcom/mahaan/hook/x/a;->logoTextOf()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41c00000    # 24.0f

    .line 2280
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v13, 0x0

    const/4 v14, 0x1

    .line 2281
    invoke-virtual {v11, v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v14, -0x1

    .line 2282
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v13, 0x11

    .line 2283
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 2284
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v13, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2285
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v12, 0x1

    .line 2286
    invoke-virtual {v13, v12}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v12, 0x33000000

    .line 2287
    invoke-virtual {v13, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v12, 0x2

    .line 2288
    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    const v14, -0x33000001    # -1.3421772E8f

    invoke-virtual {v13, v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2289
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2290
    invoke-virtual {v7, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2292
    new-instance v11, Landroid/widget/ImageView;

    invoke-direct {v11, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2293
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v12, 0x8

    .line 2294
    invoke-virtual {v11, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2295
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v13, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v13}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2296
    invoke-virtual {v7, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 2297
    const-string v13, "images"

    const-string v14, "loginLogoUrl"

    invoke-static {v13, v14}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "welcome"

    const-string v12, "imageUrl"

    invoke-static {v14, v12}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v12

    invoke-static {v13, v12}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/mahaan/hook/x/a;->loadIntoCircle(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 2298
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v21, :cond_18f

    move-object v7, v2

    goto :goto_193

    .line 2300
    :cond_18f
    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    :goto_193
    const/high16 v11, 0x41880000    # 17.0f

    const/4 v12, 0x1

    const/4 v14, -0x1

    invoke-static {v0, v7, v11, v14, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/16 v13, 0x11

    .line 2301
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v11, 0xc

    .line 2302
    invoke-static {v0, v11}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v7, v13, v12, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2303
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v7, -0x121601

    const/high16 v12, 0x41500000    # 13.0f

    .line 2305
    invoke-static {v0, v4, v12, v7, v13}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v7, 0x11

    .line 2306
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v7, 0x3

    .line 2307
    invoke-static {v0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v13, v7, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2308
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v20, :cond_1cb

    .line 2310
    const-string v3, "\u2605 ADMIN ACCESS"

    goto :goto_1e2

    :cond_1cb
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v5, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ACCESS"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_1e2
    const/high16 v7, 0x41300000    # 11.0f

    const/4 v4, 0x1

    const/4 v14, -0x1

    invoke-static {v0, v3, v7, v14, v4}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 2312
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v14, 0xe

    .line 2313
    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v12, 0x6

    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v3, v4, v7, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v20, :cond_20b

    const v4, 0x33ffc107

    goto :goto_20e

    :cond_20b
    const v4, 0x3300e5ff

    :goto_20e
    const/16 v7, -0x3ef9

    if-eqz v20, :cond_215

    const/16 v13, -0x3ef9

    goto :goto_218

    :cond_215
    const v13, 0x6600e5ff

    :goto_218
    const/16 v14, 0x14

    .line 2314
    invoke-static {v4, v13, v14, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2315
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x1

    .line 2316
    iput v14, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2317
    invoke-static {v0, v11}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v14

    iput v14, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2318
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2319
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v14, 0xa

    if-eqz p1, :cond_255

    .line 2322
    const-string v3, "OFFLINE MODE \u2014 saved session diye khola hoyeche"

    const/high16 v4, 0x41280000    # 10.5f

    const/16 v13, -0x3380

    const/4 v12, 0x1

    invoke-static {v0, v3, v4, v13, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v13, 0x11

    .line 2323
    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 2324
    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v12, 0x0

    invoke-virtual {v3, v12, v4, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2325
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2327
    :cond_255
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2330
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 2331
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x12

    .line 2332
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    const/16 v12, 0x10

    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    const/16 v14, 0xe

    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-virtual {v3, v10, v12, v13, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2333
    invoke-static {}, Lcom/mahaan/hook/x/a;->cCard()I

    move-result v10

    const v11, -0xccd5ab

    invoke-static {v10, v11, v4, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2334
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    const/16 v14, 0xe

    .line 2335
    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2336
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2338
    const-string v4, "SESSION INFO"

    const v10, -0x465801

    const/high16 v11, 0x41300000    # 11.0f

    const/4 v12, 0x1

    invoke-static {v0, v4, v11, v10, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 2339
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2340
    const-string v4, "Key"

    invoke-static {v0, v4, v1}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2341
    const-string v1, "Type"

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v5, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v4}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2342
    const-string v1, "Role"

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v8, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v4}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2343
    const-string v1, "Open target"

    invoke-static {v0, v1, v9}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2344
    const-string v1, "Expiry"

    invoke-static/range {v18 .. v19}, Lcom/mahaan/hook/x/a;->fmtDate(J)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v4}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    cmp-long v1, v18, v16

    if-lez v1, :cond_312

    .line 2346
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v10, v18, v4

    const-wide/32 v4, 0x5265c00

    div-long/2addr v10, v4

    .line 2347
    const-string v1, "Baki ache"

    cmp-long v4, v10, v16

    if-ltz v4, :cond_309

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " din"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_30b

    :cond_309
    const-string v4, "Meyad sesh"

    :goto_30b
    invoke-static {v0, v1, v4}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2349
    :cond_312
    const-string v1, "Device"

    invoke-static {}, Lcom/mahaan/hook/x/a;->deviceShort()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v4}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2350
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v1, :cond_325

    const/4 v1, 0x0

    goto :goto_32b

    :cond_325
    const-string v4, "announcement"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_32b
    if-eqz v1, :cond_345

    .line 2351
    const-string v4, "enabled"

    const/4 v12, 0x0

    invoke-virtual {v1, v4, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_345

    .line 2352
    const-string v4, "Notice"

    const-string v5, "title"

    invoke-virtual {v1, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v4, v1}, Lcom/mahaan/hook/x/a;->infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2354
    :cond_345
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v20, :cond_3a9

    .line 2357
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 2358
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x12

    .line 2359
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v14, 0xe

    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v1, v2, v3, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0xdbe1f0

    .line 2360
    invoke-static {v2, v7, v4, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2361
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0xc

    .line 2362
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2363
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2364
    const-string v2, "\u2605 ADMIN MODE ACTIVE"

    const/high16 v3, 0x41500000    # 13.0f

    const/4 v12, 0x1

    invoke-static {v0, v2, v3, v7, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2365
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2366
    const-string v2, "Ei key admin key. Mod APK-te bosale ADMIN target (panel) khulbe. Firebase Admin Panel theke sob control korte parba."

    const/high16 v3, 0x41380000    # 11.5f

    const v4, -0x273458

    const/4 v12, 0x0

    invoke-static {v0, v2, v3, v4, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x6

    .line 2367
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v2, v12, v4, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2368
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2369
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2373
    :cond_3a9
    const-string v1, "\u27f3  RECHECK ONLINE"

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v2

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2374
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0x10

    .line 2375
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2376
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2377
    new-instance v2, Lcom/mahaan/hook/x/a$44;

    invoke-direct {v2, v0}, Lcom/mahaan/hook/x/a$44;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2383
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2385
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    .line 2386
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2387
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/16 v2, 0xa

    .line 2388
    invoke-static {v0, v2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2389
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2391
    const-string v1, "ADMIN CONTACT"

    const v4, -0x465801

    const/4 v5, 0x0

    const v2, -0xdbe1c8

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, -0xb5c286

    const v8, -0xdbe1c8

    const/16 v14, 0xe

    .line 2392
    invoke-static {v8, v2, v14, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2393
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v12, 0x0

    invoke-direct {v2, v12, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v3, 0x8

    .line 2394
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2395
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2396
    new-instance v2, Lcom/mahaan/hook/x/a$45;

    invoke-direct {v2}, Lcom/mahaan/hook/x/a$45;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2399
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2401
    const-string v1, "LOGOUT"

    const/16 v4, -0x7580

    const/4 v5, 0x0

    const v2, -0xdbe1c8

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, -0xb5d5c6

    const/16 v14, 0xe

    .line 2402
    invoke-static {v8, v2, v14, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2403
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v12, 0x0

    invoke-direct {v2, v12, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2404
    new-instance v2, Lcom/mahaan/hook/x/a$46;

    invoke-direct {v2, v0}, Lcom/mahaan/hook/x/a$46;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2412
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2413
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2416
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 2417
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x12

    .line 2418
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v14, 0xe

    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v7, v1, v2, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2419
    invoke-static {}, Lcom/mahaan/hook/x/a;->cCard()I

    move-result v1

    const v2, -0xccd5ab

    invoke-static {v1, v2, v4, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2420
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/16 v14, 0xe

    .line 2421
    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2422
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2425
    const-string v1, "serverUrlEditable"

    const/4 v12, 0x1

    invoke-static {v1, v12}, Lcom/mahaan/hook/x/a;->feat(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_4a5

    const/16 v3, 0x8

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2427
    :cond_4a5
    const-string v1, "FIREBASE SERVER"

    const v2, -0x465801

    const/high16 v11, 0x41300000    # 11.0f

    invoke-static {v0, v1, v11, v2, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2428
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2429
    invoke-static {}, Lcom/mahaan/hook/x/a;->baseUrl()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41280000    # 10.5f

    const v3, -0x656c4b

    const/4 v12, 0x0

    invoke-static {v0, v1, v2, v3, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x6

    .line 2430
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v12, v2, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2431
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2433
    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2434
    sget-object v1, Lcom/mahaan/hook/x/a;->P_HINT_URL:Ljava/lang/String;

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v1, -0x888878

    .line 2435
    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v14, -0x1

    .line 2436
    invoke-virtual {v9, v14}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 2437
    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v12, 0x1

    .line 2438
    invoke-virtual {v9, v12}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v13, 0x11

    .line 2439
    invoke-virtual {v9, v13}, Landroid/widget/EditText;->setInputType(I)V

    const v1, -0xb5c286

    const/16 v3, 0xc

    .line 2440
    invoke-static {v8, v1, v3, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2441
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v0, v2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v9, v1, v4, v5, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2442
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 2443
    invoke-static {v0, v2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2444
    invoke-virtual {v9, v1}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2445
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2447
    const-string v1, "SAVE URL & RECHECK"

    const v4, -0xff1a01

    const/4 v5, 0x0

    const v2, -0xdbe1c8

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2448
    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v2

    const/16 v3, 0xc

    invoke-static {v8, v2, v3, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2449
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0xa

    .line 2450
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2451
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2452
    new-instance v2, Lcom/mahaan/hook/x/a$47;

    invoke-direct {v2, v9, v0}, Lcom/mahaan/hook/x/a$47;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2462
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2463
    const-string v1, "Mod APK-te bosale ei jaygay FIREBASE_URL constant bosabe, user-ke URL dite hobe na."

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x858c6a

    const/4 v12, 0x0

    invoke-static {v0, v1, v2, v3, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v3, 0x8

    .line 2464
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v12, v2, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2465
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2466
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2468
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x939978

    const/4 v12, 0x0

    invoke-static {v0, v1, v2, v3, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v13, 0x11

    .line 2469
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v4, 0x12

    .line 2470
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v12, v2, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2471
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v1, v22

    .line 2473
    invoke-virtual {v0, v1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 2474
    sput-boolean v12, Lcom/mahaan/hook/x/a;->starting:Z

    .line 2475
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    .line 2476
    sget-object v1, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/hook/x/a$48;

    invoke-direct {v2}, Lcom/mahaan/hook/x/a$48;-><init>()V

    const-wide/16 v3, 0x1c2

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_5c1
    .catchall {:try_start_78 .. :try_end_5c1} :catchall_5c2

    return-void

    .line 2483
    :catchall_5c2
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->showSplash(Landroid/app/Activity;)V

    const/4 v12, 0x1

    .line 2484
    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->fetchAndProceed(Landroid/app/Activity;Z)V

    return-void
.end method

.method static errorText(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 963
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "loginDialog"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 964
    :goto_c
    const-string v1, "Wrong key."

    if-nez v0, :cond_11

    goto :goto_17

    :cond_11
    const-string v2, "wrong"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 965
    :goto_17
    const-string v2, "Key expired."

    const-string v3, "expired"

    if-nez v0, :cond_1e

    goto :goto_22

    :cond_1e
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 966
    :goto_22
    const-string v4, "Device locked."

    const-string v5, "deviceLocked"

    if-nez v0, :cond_29

    goto :goto_2d

    :cond_29
    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 967
    :goto_2d
    const-string v6, "Key off ache."

    const-string v7, "disabled"

    if-nez v0, :cond_34

    goto :goto_38

    :cond_34
    invoke-virtual {v0, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 968
    :goto_38
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    return-object v2

    .line 969
    :cond_3f
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    return-object v4

    .line 970
    :cond_46
    invoke-virtual {v7, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4d

    return-object v6

    :cond_4d
    return-object v1
.end method

.method static exitApp()V
    .registers 1

    .line 1313
    :try_start_0
    invoke-static {}, Lcom/mahaan/hook/x/a;->stopSync()V

    .line 1314
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 1315
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 1316
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_f

    :catchall_f
    :cond_f
    return-void
.end method

.method static feat(Ljava/lang/String;Z)Z
    .registers 4

    .line 488
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "features"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_c
    if-nez v0, :cond_f

    goto :goto_14

    .line 490
    :cond_f
    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_14

    return p0

    :catchall_14
    :goto_14
    return p1
.end method

.method static fetchAndProceed(Landroid/app/Activity;Z)V
    .registers 2

    .line 565
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lcom/mahaan/hook/x/a$2;

    invoke-direct {p1}, Lcom/mahaan/hook/x/a$2;-><init>()V

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 593
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static fetchBannedBlocking()Lorg/json/JSONObject;
    .registers 4

    const/4 v0, 0x0

    .line 471
    :try_start_1
    sget-object v1, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-static {v1}, Lcom/mahaan/hook/x/a;->bannedUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 472
    const-string v2, "GET"

    const/16 v3, 0x1b58

    invoke-static {v2, v1, v0, v3}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2d

    .line 473
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2d

    const-string v2, "null"

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 474
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_2d

    return-object v2

    .line 479
    :catchall_2d
    :cond_2d
    :try_start_2d
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v1, :cond_33

    move-object v1, v0

    goto :goto_39

    :cond_33
    const-string v2, "bannedDevices"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_39
    if-eqz v1, :cond_49

    .line 480
    sget-object v2, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_49

    sget-object v2, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_49
    .catchall {:try_start_2d .. :try_end_49} :catchall_49

    :catchall_49
    :cond_49
    return-object v0
.end method

.method static fetchConfigBlocking()Lorg/json/JSONObject;
    .registers 4

    const/4 v0, 0x0

    .line 362
    :try_start_1
    const-string v1, "GET"

    invoke-static {}, Lcom/mahaan/hook/x/a;->configUrl()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x1f40

    invoke-static {v1, v2, v0, v3}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 363
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_2c

    const-string v2, "null"

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_2c

    .line 364
    :cond_26
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_2c

    return-object v2

    :catchall_2c
    :cond_2c
    :goto_2c
    return-object v0
.end method

.method static fetchKeyBlocking(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;
    .registers 7

    const/4 v0, 0x0

    .line 406
    sput-boolean v0, Lcom/mahaan/hook/x/a;->keyLookupNetFail:Z

    .line 407
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->keyUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_8
    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ge v2, v3, :cond_54

    .line 410
    :try_start_c
    const-string v3, "GET"

    const/16 v5, 0x1f40

    invoke-static {v3, v1, v4, v5}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_40

    .line 411
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_40

    const-string v4, "null"

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_40

    .line 412
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 413
    new-instance v3, Lcom/mahaan/hook/x/a$FoundKey;

    invoke-direct {v3}, Lcom/mahaan/hook/x/a$FoundKey;-><init>()V

    .line 414
    iput-object p0, v3, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    .line 415
    iput-object p0, v3, Lcom/mahaan/hook/x/a$FoundKey;->typed:Ljava/lang/String;

    .line 416
    iput-object v4, v3, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    .line 417
    invoke-static {v3}, Lcom/mahaan/hook/x/a;->attachTrialInfoBlocking(Lcom/mahaan/hook/x/a$FoundKey;)V

    return-object v3

    :cond_40
    if-eqz v3, :cond_49

    .line 422
    sput-boolean v0, Lcom/mahaan/hook/x/a;->keyLookupNetFail:Z

    .line 423
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->findKey(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;

    move-result-object p0
    :try_end_48
    .catchall {:try_start_c .. :try_end_48} :catchall_49

    return-object p0

    :catchall_49
    :cond_49
    const/4 v3, 0x1

    .line 427
    sput-boolean v3, Lcom/mahaan/hook/x/a;->keyLookupNetFail:Z

    const-wide/16 v3, 0x15e

    .line 428
    :try_start_4e
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_51

    :catchall_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 431
    :cond_54
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->findKey(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;

    move-result-object p0

    if-eqz p0, :cond_5d

    .line 432
    sput-boolean v0, Lcom/mahaan/hook/x/a;->keyLookupNetFail:Z

    return-object p0

    :cond_5d
    return-object v4
.end method

.method static findKey(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;
    .registers 6

    const/4 v0, 0x0

    .line 905
    :try_start_1
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-eqz v1, :cond_47

    if-nez p0, :cond_8

    goto :goto_47

    .line 906
    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 907
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_13

    return-object v0

    .line 908
    :cond_13
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v2, "keys"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_1e

    return-object v0

    .line 910
    :cond_1e
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 911
    :cond_22
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_47

    .line 912
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 913
    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 914
    new-instance v2, Lcom/mahaan/hook/x/a$FoundKey;

    invoke-direct {v2}, Lcom/mahaan/hook/x/a$FoundKey;-><init>()V

    .line 915
    iput-object v3, v2, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    .line 916
    iput-object p0, v2, Lcom/mahaan/hook/x/a$FoundKey;->typed:Ljava/lang/String;

    .line 917
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    iput-object p0, v2, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    .line 918
    invoke-static {v2}, Lcom/mahaan/hook/x/a;->attachTrialInfoBlocking(Lcom/mahaan/hook/x/a$FoundKey;)V
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_47

    return-object v2

    :catchall_47
    :cond_47
    :goto_47
    return-object v0
.end method

.method static varargs firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_11

    .line 1058
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    if-eqz p1, :cond_2f

    const/4 p0, 0x0

    .line 1060
    :goto_14
    array-length v0, p1

    if-ge p0, v0, :cond_2f

    .line 1061
    aget-object v0, p1, p0

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2c

    aget-object p0, p1, p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2c
    add-int/lit8 p0, p0, 0x1

    goto :goto_14

    .line 1064
    :cond_2f
    const-string p0, ""

    return-object p0
.end method

.method static fmtDate(J)Ljava/lang/String;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    .line 1363
    :try_start_6
    const-string p0, "Lifetime"

    return-object p0

    .line 1364
    :cond_9
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd MMM yyyy"

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 1365
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1c

    return-object p0

    .line 1367
    :catchall_1c
    const-string p0, "\u2014"

    return-object p0
.end method

.method static gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 1247
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1248
    invoke-static {p2, p1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method static handleStreamEvent(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 8

    .line 2655
    const-string v0, "/"

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2656
    const-string p1, "path"

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2657
    const-string v2, "data"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 2658
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v2

    if-eqz v2, :cond_107

    .line 2659
    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3
    :try_end_1d
    .catchall {:try_start_2 .. :try_end_1d} :catchall_107

    if-eqz v3, :cond_21

    goto/16 :goto_107

    .line 2661
    :cond_21
    const-string v3, "patch"

    const-string v4, "put"

    if-nez p2, :cond_7a

    .line 2662
    :try_start_27
    sget-object p2, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez p2, :cond_2d

    goto/16 :goto_107

    .line 2664
    :cond_2d
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_49

    .line 2665
    instance-of p0, v1, Lorg/json/JSONObject;

    if-eqz p0, :cond_107

    new-instance p0, Lorg/json/JSONObject;

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_62

    .line 2667
    :cond_49
    instance-of p2, v1, Lorg/json/JSONObject;

    if-eqz p2, :cond_107

    .line 2668
    new-instance p2, Lorg/json/JSONObject;

    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2669
    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p2, p1, v1, p0}, Lcom/mahaan/hook/x/a;->applyPatchTo(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;Z)V

    move-object p0, p2

    .line 2673
    :goto_62
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_74

    goto/16 :goto_107

    .line 2674
    :cond_74
    sput-object p0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    .line 2675
    invoke-static {v2}, Lcom/mahaan/hook/x/a;->onConfigChanged(Landroid/app/Activity;)V

    return-void

    .line 2678
    :cond_7a
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a0

    .line 2679
    instance-of p0, v1, Lorg/json/JSONObject;

    if-eqz p0, :cond_96

    new-instance p0, Lorg/json/JSONObject;

    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_be

    .line 2680
    :cond_96
    sget-object p0, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    if-eq v1, p0, :cond_9c

    if-nez v1, :cond_107

    .line 2681
    :cond_9c
    invoke-static {v2}, Lcom/mahaan/hook/x/a;->lockUserFromSync(Landroid/app/Activity;)V

    return-void

    .line 2684
    :cond_a0
    instance-of p2, v1, Lorg/json/JSONObject;

    if-eqz p2, :cond_107

    .line 2685
    sget-object p2, Lcom/mahaan/hook/x/a;->syncKeyObj:Lorg/json/JSONObject;

    if-nez p2, :cond_a9

    goto :goto_107

    .line 2686
    :cond_a9
    new-instance p2, Lorg/json/JSONObject;

    sget-object v0, Lcom/mahaan/hook/x/a;->syncKeyObj:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2687
    check-cast v1, Lorg/json/JSONObject;

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p2, p1, v1, p0}, Lcom/mahaan/hook/x/a;->applyPatchTo(Lorg/json/JSONObject;Ljava/lang/String;Lorg/json/JSONObject;Z)V

    move-object p0, p2

    .line 2691
    :goto_be
    sput-object p0, Lcom/mahaan/hook/x/a;->syncKeyObj:Lorg/json/JSONObject;

    .line 2692
    new-instance p1, Lcom/mahaan/hook/x/a$FoundKey;

    invoke-direct {p1}, Lcom/mahaan/hook/x/a$FoundKey;-><init>()V

    .line 2693
    sget-object p2, Lcom/mahaan/hook/x/a;->syncKeyUpper:Ljava/lang/String;

    iput-object p2, p1, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    .line 2694
    sget-object p2, Lcom/mahaan/hook/x/a;->syncKeyUpper:Ljava/lang/String;

    iput-object p2, p1, Lcom/mahaan/hook/x/a$FoundKey;->typed:Ljava/lang/String;

    .line 2695
    iput-object p0, p1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    .line 2696
    const-string p2, "trial"

    const-string v0, "type"

    const-string v1, "full"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    const/4 p2, 0x1

    if-eqz p0, :cond_fa

    .line 2697
    sget-object p0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v0, "session_activatedAt"

    const-wide/16 v3, 0x0

    invoke-interface {p0, v0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p1, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    .line 2698
    iget-wide v0, p1, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    cmp-long p0, v0, v3

    if-gtz p0, :cond_f8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    .line 2699
    :cond_f8
    iput-boolean p2, p1, Lcom/mahaan/hook/x/a$FoundKey;->trialRecordFound:Z

    .line 2701
    :cond_fa
    invoke-static {p1, p2}, Lcom/mahaan/hook/x/a;->validateKey(Lcom/mahaan/hook/x/a$FoundKey;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_104

    .line 2702
    invoke-static {v2}, Lcom/mahaan/hook/x/a;->lockUserFromSync(Landroid/app/Activity;)V

    return-void

    .line 2705
    :cond_104
    invoke-static {p1}, Lcom/mahaan/hook/x/a;->saveSession(Lcom/mahaan/hook/x/a$FoundKey;)V
    :try_end_107
    .catchall {:try_start_27 .. :try_end_107} :catchall_107

    :catchall_107
    :cond_107
    :goto_107
    return-void
.end method

.method static hideKeyboard(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 1355
    :try_start_0
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    .line 1356
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_14
    .catchall {:try_start_0 .. :try_end_14} :catchall_14

    :catchall_14
    :cond_14
    return-void
.end method

.method static hookShotsOnWindow(Landroid/view/Window;)V
    .registers 3

    if-nez p0, :cond_3

    goto :goto_2b

    .line 1115
    :cond_3
    :try_start_3
    sget-object v0, Lcom/mahaan/hook/x/a;->shotWindows:Ljava/util/WeakHashMap;

    monitor-enter v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_2b

    .line 1116
    :try_start_6
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    monitor-exit v0

    return-void

    .line 1117
    :cond_e
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1118
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_6 .. :try_end_14} :catchall_28

    .line 1119
    :try_start_14
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1b

    goto :goto_2b

    .line 1121
    :cond_1b
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/mahaan/hook/x/a$18;

    invoke-direct {v1, p0}, Lcom/mahaan/hook/x/a$18;-><init>(Landroid/view/Window;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_2b

    return-void

    :catchall_28
    move-exception p0

    .line 1118
    :try_start_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_28

    :try_start_2a
    throw p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2b

    :catchall_2b
    :goto_2b
    return-void
.end method

.method static httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 326
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 327
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 328
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 329
    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 330
    const-string p0, "Accept"

    const-string p3, "application/json"

    invoke-virtual {p1, p0, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcom/mahaan/hook/x/a;->P_UA:Ljava/lang/String;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p3, "User-Agent"

    invoke-virtual {p1, p3, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    const-string p0, "UTF-8"

    if-eqz p2, :cond_52

    const/4 p3, 0x1

    .line 333
    invoke-virtual {p1, p3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 334
    const-string p3, "Content-Type"

    const-string v0, "application/json; charset=utf-8"

    invoke-virtual {p1, p3, v0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 335
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3

    .line 336
    invoke-virtual {p2, p0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/OutputStream;->write([B)V

    .line 337
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V

    .line 339
    :cond_52
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    const/4 p3, 0x0

    const/16 v0, 0x12c

    const/16 v1, 0xc8

    if-lt p2, v1, :cond_6e

    if-ge p2, v0, :cond_6e

    .line 342
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_7c

    .line 345
    :cond_6e
    :try_start_6e
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v3, v4, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_7c
    .catchall {:try_start_6e .. :try_end_7c} :catchall_9c

    .line 351
    :goto_7c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 353
    :goto_81
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8b

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_81

    .line 354
    :cond_8b
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 355
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    if-lt p2, v1, :cond_9b

    if-lt p2, v0, :cond_96

    goto :goto_9b

    .line 357
    :cond_96
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9b
    :goto_9b
    return-object p3

    .line 347
    :catchall_9c
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p3
.end method

.method static imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1563
    const-string v0, ""

    :try_start_2
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v1, :cond_8

    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-virtual {v1, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    :goto_c
    if-nez p0, :cond_f

    return-object v0

    .line 1565
    :cond_f
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_13
    .catchall {:try_start_2 .. :try_end_13} :catchall_17

    if-nez p0, :cond_16

    return-object v0

    :cond_16
    return-object p0

    :catchall_17
    return-object v0
.end method

.method static infoRow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 8

    .line 2875
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 2876
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v2, 0x7

    .line 2877
    invoke-static {p0, v2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x656c4b

    .line 2879
    invoke-static {p0, p1, v2, v3, v1}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 2880
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2881
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2882
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez p2, :cond_30

    .line 2884
    const-string p2, ""

    :cond_30
    const/4 p1, -0x1

    const/4 v1, 0x1

    const/high16 v2, 0x41480000    # 12.5f

    invoke-static {p0, p2, v2, p1, v1}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    const p1, 0x800005

    .line 2885
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 2886
    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method static installShotLifecycle(Landroid/app/Activity;)V
    .registers 3

    if-nez p0, :cond_3

    goto :goto_2d

    .line 1142
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 1143
    instance-of v0, p0, Landroid/app/Application;

    if-nez v0, :cond_c

    goto :goto_2d

    .line 1144
    :cond_c
    check-cast p0, Landroid/app/Application;

    .line 1145
    sget-object v0, Lcom/mahaan/hook/x/a;->SHOT_LOCK:Ljava/lang/Object;

    monitor-enter v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_2d

    .line 1146
    :try_start_11
    sget-boolean v1, Lcom/mahaan/hook/x/a;->shotLifecycleRegistered:Z

    if-eqz v1, :cond_1b

    sget-object v1, Lcom/mahaan/hook/x/a;->shotApp:Landroid/app/Application;

    if-ne v1, p0, :cond_1b

    monitor-exit v0

    return-void

    :cond_1b
    const/4 v1, 0x1

    .line 1147
    sput-boolean v1, Lcom/mahaan/hook/x/a;->shotLifecycleRegistered:Z

    .line 1148
    sput-object p0, Lcom/mahaan/hook/x/a;->shotApp:Landroid/app/Application;

    .line 1149
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_11 .. :try_end_21} :catchall_2a

    .line 1150
    :try_start_21
    new-instance v0, Lcom/mahaan/hook/x/a$19;

    invoke-direct {v0}, Lcom/mahaan/hook/x/a$19;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_2d

    return-void

    :catchall_2a
    move-exception p0

    .line 1149
    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    :try_start_2c
    throw p0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2d

    :catchall_2d
    :goto_2d
    return-void
.end method

.method static keyBindsDevice(Lorg/json/JSONObject;)Z
    .registers 5

    const/4 v0, 0x1

    .line 504
    :try_start_1
    const-string v1, "deviceBind"

    invoke-static {v1, v0}, Lcom/mahaan/hook/x/a;->feat(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_b

    return v2

    :cond_b
    if-nez p0, :cond_e

    return v0

    .line 506
    :cond_e
    const-string v1, "type"

    const-string v3, "full"

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 507
    const-string v1, "trial"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1f

    if-eqz p0, :cond_1f

    return v2

    :catchall_1f
    :cond_1f
    return v0
.end method

.method static keyScopeLabel(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 516
    const-string v0, "ONE DEVICE"

    if-nez p0, :cond_5

    return-object v0

    .line 517
    :cond_5
    :try_start_5
    const-string v1, "type"

    const-string v2, "full"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 518
    const-string v1, "trial"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_18

    const-string p0, "ALL DEVICES (Trial)"
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_18

    return-object p0

    :catchall_18
    :cond_18
    return-object v0
.end method

.method static keyUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appBase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_KEY_PREFIX:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/mahaan/hook/x/a;->P_DOTJSON:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static keysNodeUrl()Ljava/lang/String;
    .registers 2

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appBase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_KEYS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static linkUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1048
    const-string v0, ""

    :try_start_2
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v1, :cond_8

    const/4 v1, 0x0

    goto :goto_e

    :cond_8
    const-string v2, "links"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_e
    if-nez v1, :cond_11

    return-object v0

    .line 1050
    :cond_11
    invoke-virtual {v1, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_19

    if-nez p0, :cond_18

    return-object v0

    :cond_18
    return-object p0

    :catchall_19
    return-object v0
.end method

.method static liveAfterConfig(Landroid/app/Activity;)V
    .registers 7

    if-eqz p0, :cond_6d

    .line 2780
    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6d

    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_d

    goto :goto_6d

    .line 2781
    :cond_d
    invoke-static {}, Lcom/mahaan/hook/x/a;->loginRequired()Z

    move-result v0

    const-wide/16 v1, 0x12c

    const/4 v3, 0x0

    if-nez v0, :cond_31

    .line 2783
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 2784
    invoke-static {p0, v3}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 2786
    :cond_20
    invoke-static {}, Lcom/mahaan/hook/x/a;->releaseStarting()V

    .line 2787
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    .line 2788
    sget-object p0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v0, Lcom/mahaan/hook/x/a$55;

    invoke-direct {v0}, Lcom/mahaan/hook/x/a$55;-><init>()V

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 2797
    :cond_31
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    if-nez v0, :cond_37

    goto :goto_3d

    :cond_37
    const-string v5, "session_key"

    invoke-interface {v0, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_3d
    if-eqz v4, :cond_61

    .line 2798
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_61

    .line 2800
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 2801
    invoke-static {p0, v3}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 2804
    :cond_53
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    .line 2805
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v3, Lcom/mahaan/hook/x/a$56;

    invoke-direct {v3, p0}, Lcom/mahaan/hook/x/a$56;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 2812
    :cond_61
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_6a

    invoke-static {p0}, Lcom/mahaan/hook/x/a;->showSplash(Landroid/app/Activity;)V

    .line 2813
    :cond_6a
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->afterBannedCheck(Landroid/app/Activity;)V
    :try_end_6d
    .catchall {:try_start_2 .. :try_end_6d} :catchall_6d

    :catchall_6d
    :cond_6d
    :goto_6d
    return-void
.end method

.method static loadBitmapBlocking(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 1441
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1442
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    return-object v0

    .line 1444
    :cond_f
    const-string v1, "data:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_35

    const/16 v1, 0x2c

    .line 1445
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_21

    return-object v0

    :cond_21
    add-int/2addr v1, v2

    .line 1447
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-static {p0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    .line 1448
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    goto :goto_84

    .line 1449
    :cond_35
    const-string v1, "http://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_48

    const-string v1, "https://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_46

    goto :goto_48

    :cond_46
    move-object p0, v0

    goto :goto_84

    .line 1450
    :cond_48
    :goto_48
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x1b58

    .line 1451
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1452
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1453
    const-string v1, "User-Agent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/mahaan/hook/x/a;->P_UA:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1454
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 1455
    invoke-static {v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_7d
    .catchall {:try_start_4 .. :try_end_7d} :catchall_b4

    .line 1456
    :try_start_7d
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_80
    .catchall {:try_start_7d .. :try_end_80} :catchall_80

    .line 1457
    :catchall_80
    :try_start_80
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object p0, v3

    :goto_84
    if-nez p0, :cond_87

    return-object v0

    .line 1461
    :cond_87
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    .line 1462
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/16 v5, 0x384

    if-le v4, v5, :cond_b3

    .line 1463
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x44610000    # 900.0f

    div-float/2addr v5, v4

    int-to-float v1, v1

    mul-float v1, v1, v5

    float-to-int v1, v1

    .line 1464
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v3, v3

    mul-float v3, v3, v5

    float-to-int v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {p0, v1, v3, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_b3
    .catchall {:try_start_80 .. :try_end_b3} :catchall_b4

    :cond_b3
    return-object p0

    :catchall_b4
    return-object v0
.end method

.method static loadIntoBanner(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    if-eqz p0, :cond_20

    if-eqz p1, :cond_20

    .line 1491
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_20

    .line 1492
    :cond_f
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1493
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/hook/x/a$25;

    invoke-direct {v1, p1, p0}, Lcom/mahaan/hook/x/a$25;-><init>(Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1506
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_20
    :goto_20
    return-void
.end method

.method static loadIntoCircle(Landroid/widget/ImageView;Ljava/lang/String;)V
    .registers 4

    if-eqz p0, :cond_20

    if-eqz p1, :cond_20

    .line 1510
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_20

    .line 1511
    :cond_f
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1512
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/hook/x/a$26;

    invoke-direct {v1, p1, p0}, Lcom/mahaan/hook/x/a$26;-><init>(Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1525
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_20
    :goto_20
    return-void
.end method

.method static loadIntoDialogBg(Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Ljava/lang/String;)V
    .registers 6

    if-eqz p0, :cond_20

    if-eqz p3, :cond_20

    .line 1529
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_20

    .line 1530
    :cond_f
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 1531
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/hook/x/a$27;

    invoke-direct {v1, p3, p0, p1, p2}, Lcom/mahaan/hook/x/a$27;-><init>(Ljava/lang/String;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1558
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_20
    :goto_20
    return-void
.end method

.method static lockUserFromSync(Landroid/app/Activity;)V
    .registers 2

    .line 2713
    :try_start_0
    invoke-static {}, Lcom/mahaan/hook/x/a;->stopSync()V

    .line 2714
    invoke-static {}, Lcom/mahaan/hook/x/a;->clearSession()V

    const/4 v0, 0x0

    .line 2715
    sput-object v0, Lcom/mahaan/hook/x/a;->syncKeyObj:Lorg/json/JSONObject;

    .line 2716
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 2717
    const-string v0, "Session sesh \u2014 abar login koro"

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    .line 2718
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p0}, Lcom/mahaan/hook/x/a;->showSplash(Landroid/app/Activity;)V

    .line 2719
    :cond_1a
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1d

    :catchall_1d
    return-void
.end method

.method static loginRequired()Z
    .registers 3

    const/4 v0, 0x1

    .line 317
    :try_start_1
    sget-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-eqz v1, :cond_f

    const-string v2, "loginRequired"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_f

    if-eqz v1, :cond_e

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :catchall_f
    :cond_f
    :goto_f
    return v0
.end method

.method static logoTextOf()Ljava/lang/String;
    .registers 3

    .line 1574
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "loginDialog"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_28

    .line 1575
    :goto_c
    const-string v1, ""

    if-nez v0, :cond_11

    goto :goto_17

    :cond_11
    :try_start_11
    const-string v2, "logoText"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_17
    if-eqz v1, :cond_28

    .line 1576
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_28

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_27
    .catchall {:try_start_11 .. :try_end_27} :catchall_28

    return-object v0

    .line 1579
    :catchall_28
    :cond_28
    const-string v0, "NS"

    return-object v0
.end method

.method static makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;
    .registers 9

    .line 1262
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1263
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 1264
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    .line 1265
    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1266
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 1267
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0xa

    .line 1268
    invoke-static {p0, p1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result p4

    const/16 v1, 0xd

    invoke-static {p0, v1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, p1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result p1

    invoke-static {p0, v1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, p4, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 p1, 0xe

    if-eqz p5, :cond_41

    .line 1270
    filled-new-array {p2, p3}, [I

    move-result-object p2

    invoke-static {p2, p1, p0}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object v0

    :cond_41
    const/4 p3, 0x0

    .line 1272
    invoke-static {p2, p3, p1, p0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method static marginLp(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 1282
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    .line 1283
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v1

    if-nez v1, :cond_d

    sget-object v1, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    goto :goto_11

    :cond_d
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v1

    :goto_11
    invoke-static {v1, p0}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result p0

    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method static matchWrap()Landroid/widget/LinearLayout$LayoutParams;
    .registers 3

    .line 1278
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method static maybeWelcome(Landroid/app/Activity;)V
    .registers 14

    .line 872
    const-string v0, "seen_welcome"

    const-string v1, ""

    :try_start_4
    sget-object v2, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v2, :cond_a

    const/4 v2, 0x0

    goto :goto_10

    :cond_a
    const-string v3, "welcome"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    :goto_10
    if-eqz v2, :cond_80

    .line 873
    const-string v3, "enabled"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1c

    goto :goto_80

    .line 874
    :cond_1c
    const-string v3, "id"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 875
    sget-object v4, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v4, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 876
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_35

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_35

    goto :goto_80

    .line 877
    :cond_35
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_48

    sget-object v4, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 878
    :cond_48
    const-string v0, "link"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 879
    const-string v4, "\u2713"

    const-string v3, "title"

    const-string v5, "WELCOME"

    .line 880
    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v3, "message"

    .line 881
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "button"

    .line 882
    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v7, "OK"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/mahaan/hook/x/a$17;

    invoke-direct {v8, v0}, Lcom/mahaan/hook/x/a$17;-><init>(Ljava/lang/String;)V

    const-string v0, "imageUrl"

    .line 888
    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v3, p0

    .line 879
    invoke-static/range {v3 .. v12}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V
    :try_end_80
    .catchall {:try_start_4 .. :try_end_80} :catchall_80

    :catchall_80
    :cond_80
    :goto_80
    return-void
.end method

.method static normalizeAppId(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 260
    const-string v0, "unknown_app"

    if-nez p0, :cond_7

    :try_start_4
    const-string p0, ""

    goto :goto_11

    :cond_7
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 261
    :goto_11
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 263
    :goto_19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x5f

    const/4 v7, 0x1

    if-ge v3, v5, :cond_4a

    .line 264
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v8, 0x61

    if-lt v5, v8, :cond_2e

    const/16 v8, 0x7a

    if-le v5, v8, :cond_36

    :cond_2e
    const/16 v8, 0x30

    if-lt v5, v8, :cond_3b

    const/16 v8, 0x39

    if-gt v5, v8, :cond_3b

    .line 266
    :cond_36
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    goto :goto_47

    :cond_3b
    if-nez v4, :cond_47

    .line 267
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_47

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    :cond_47
    :goto_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    .line 269
    :cond_4a
    :goto_4a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_64

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, v7

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    if-ne p0, v6, :cond_64

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, v7

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    goto :goto_4a

    .line 270
    :cond_64
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 271
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x60

    if-le v1, v3, :cond_74

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 272
    :cond_74
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_78
    .catchall {:try_start_4 .. :try_end_78} :catchall_7c

    if-nez v1, :cond_7b

    return-object v0

    :cond_7b
    return-object p0

    :catchall_7c
    return-object v0
.end method

.method static onConfigChanged(Landroid/app/Activity;)V
    .registers 23

    if-eqz p0, :cond_d8

    .line 2726
    :try_start_2
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d8

    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_e

    goto/16 :goto_d8

    .line 2728
    :cond_e
    const-string v1, "active"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_d8

    const-string v1, "message"

    const-string v2, "title"

    if-nez v0, :cond_52

    .line 2729
    :try_start_1b
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v3, "appOff"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 2730
    const-string v4, "\u2715"
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_d8

    .line 2731
    const-string v3, "APP IS OFF"

    if-nez v0, :cond_2b

    :goto_29
    move-object v5, v3

    goto :goto_30

    :cond_2b
    :try_start_2b
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_d8

    goto :goto_29

    .line 2732
    :goto_30
    const-string v2, "Admin app ta ekhn off kore rekheche."

    if-nez v0, :cond_36

    :goto_34
    move-object v6, v2

    goto :goto_3b

    :cond_36
    :try_start_36
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_34

    .line 2733
    :goto_3b
    invoke-static {}, Lcom/mahaan/hook/x/a;->contactButtonText()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/mahaan/hook/x/a$51;

    invoke-direct {v8}, Lcom/mahaan/hook/x/a$51;-><init>()V

    const-string v9, "EXIT"

    new-instance v10, Lcom/mahaan/hook/x/a$52;

    invoke-direct {v10}, Lcom/mahaan/hook/x/a$52;-><init>()V

    const/4 v11, 0x1

    move-object/from16 v3, p0

    .line 2730
    invoke-static/range {v3 .. v11}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    return-void

    .line 2741
    :cond_52
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v3, "maintenance"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_5a
    .catchall {:try_start_36 .. :try_end_5a} :catchall_d8

    .line 2742
    const-string v3, ""

    if-eqz v0, :cond_a1

    :try_start_5e
    const-string v4, "enabled"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_a1

    .line 2743
    const-string v13, "!"

    const-string v4, "MAINTENANCE"

    .line 2744
    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v2, "Ektu pore abar try koro."

    .line 2745
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v1, "button"

    .line 2746
    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "OK"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    new-instance v1, Lcom/mahaan/hook/x/a$53;

    invoke-direct {v1, v0}, Lcom/mahaan/hook/x/a$53;-><init>(Lorg/json/JSONObject;)V

    const-string v18, "EXIT"

    new-instance v19, Lcom/mahaan/hook/x/a$54;

    invoke-direct/range {v19 .. v19}, Lcom/mahaan/hook/x/a$54;-><init>()V

    const-string v2, "imageUrl"

    .line 2755
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v21

    const/16 v20, 0x1

    move-object/from16 v12, p0

    move-object/from16 v17, v1

    .line 2743
    invoke-static/range {v12 .. v21}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void

    .line 2759
    :cond_a1
    sget-boolean v0, Lcom/mahaan/hook/x/a;->loginShowing:Z

    if-eqz v0, :cond_ce

    invoke-static {}, Lcom/mahaan/hook/x/a;->loginRequired()Z

    move-result v0
    :try_end_a9
    .catchall {:try_start_5e .. :try_end_a9} :catchall_d8

    if-eqz v0, :cond_ce

    .line 2761
    :try_start_ab
    sget-object v0, Lcom/mahaan/hook/x/a;->loginEtRef:Landroid/widget/EditText;

    if-eqz v0, :cond_c1

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_b6

    goto :goto_c1

    :cond_b6
    sget-object v0, Lcom/mahaan/hook/x/a;->loginEtRef:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c2

    :cond_c1
    :goto_c1
    move-object v0, v3

    :goto_c2
    sput-object v0, Lcom/mahaan/hook/x/a;->typedRestore:Ljava/lang/String;
    :try_end_c4
    .catchall {:try_start_ab .. :try_end_c4} :catchall_c5

    goto :goto_c7

    .line 2763
    :catchall_c5
    :try_start_c5
    sput-object v3, Lcom/mahaan/hook/x/a;->typedRestore:Ljava/lang/String;

    .line 2765
    :goto_c7
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 2766
    invoke-static/range {p0 .. p0}, Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V

    goto :goto_d8

    .line 2769
    :cond_ce
    sget-object v0, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    if-eqz v0, :cond_d5

    .line 2770
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 2772
    :cond_d5
    invoke-static/range {p0 .. p0}, Lcom/mahaan/hook/x/a;->liveAfterConfig(Landroid/app/Activity;)V
    :try_end_d8
    .catchall {:try_start_c5 .. :try_end_d8} :catchall_d8

    :catchall_d8
    :cond_d8
    :goto_d8
    return-void
.end method

.method public static onCreate(Landroid/app/Activity;)V
    .registers 1

    .line 179
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->show(Landroid/app/Activity;)V

    return-void
.end method

.method static onOffline(Landroid/app/Activity;)V
    .registers 11

    .line 618
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v1, "session_key"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 619
    sget-object v1, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v2, "session_expiresAt"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 620
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 621
    const-string v7, "allowOfflineGrace"

    const/4 v8, 0x1

    invoke-static {v7, v8}, Lcom/mahaan/hook/x/a;->feat(Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_34

    if-eqz v0, :cond_34

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_34

    cmp-long v0, v1, v3

    if-eqz v0, :cond_30

    cmp-long v0, v1, v5

    if-lez v0, :cond_34

    .line 622
    :cond_30
    invoke-static {p0, v8}, Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V

    return-void

    .line 625
    :cond_34
    invoke-static {}, Lcom/mahaan/hook/x/a;->urlIsPlaceholder()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 626
    const-string v0, "Firebase URL ekhono set koro ni.\nHome screen / code er FIREBASE_URL te nijer Firebase URL bosao."

    goto :goto_3f

    .line 627
    :cond_3d
    const-string v0, "Internet / Firebase connect holo na.\nConnection check kore abar TRY koro."

    :goto_3f
    move-object v4, v0

    .line 628
    new-instance v6, Lcom/mahaan/hook/x/a$3;

    invoke-direct {v6, p0}, Lcom/mahaan/hook/x/a$3;-><init>(Landroid/app/Activity;)V

    new-instance v8, Lcom/mahaan/hook/x/a$4;

    invoke-direct {v8}, Lcom/mahaan/hook/x/a$4;-><init>()V

    const/4 v9, 0x1

    const-string v2, "!"

    const-string v3, "OFFLINE"

    const-string v5, "TRY AGAIN"

    const-string v7, "EXIT"

    move-object v1, p0

    invoke-static/range {v1 .. v9}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    return-void
.end method

.method static openLink(Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_34

    .line 1298
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_34

    .line 1302
    :cond_d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p0, 0x10000000

    .line 1303
    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1304
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object p0

    if-eqz p0, :cond_2c

    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object p0

    goto :goto_2e

    :cond_2c
    sget-object p0, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    :goto_2e
    if-eqz p0, :cond_33

    .line 1305
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_33
    return-void

    .line 1299
    :cond_34
    :goto_34
    const-string p0, "Link set koro ni"

    invoke-static {p0}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V
    :try_end_39
    .catchall {:try_start_2 .. :try_end_39} :catchall_3a

    return-void

    .line 1307
    :catchall_3a
    const-string p0, "Link khola gelo na"

    invoke-static {p0}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static patchBlocking(Ljava/lang/String;Lorg/json/JSONObject;)V
    .registers 4

    .line 372
    :try_start_0
    const-string v0, "PATCH"

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x1770

    invoke-static {v0, p0, p1, v1}, Lcom/mahaan/hook/x/a;->httpRequest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_b

    :catchall_b
    return-void
.end method

.method static proceedAfterUpdate(Landroid/app/Activity;)V
    .registers 16

    .line 738
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    move-object v0, v1

    goto :goto_d

    :cond_7
    const-string v2, "command"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 739
    :goto_d
    const-string v2, "NONE"

    if-nez v0, :cond_13

    move-object v3, v2

    goto :goto_19

    :cond_13
    const-string v3, "action"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 740
    :goto_19
    const-string v4, ""

    if-nez v0, :cond_1f

    move-object v5, v4

    goto :goto_25

    :cond_1f
    const-string v5, "id"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 741
    :goto_25
    sget-object v6, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    const-string v7, "seen_command"

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v0, :cond_99

    if-eqz v3, :cond_99

    .line 742
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_99

    .line 743
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_99

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_99

    .line 744
    sget-object v2, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v7, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 745
    const-string v2, "button"

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 746
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_5e

    const-string v2, "OK"

    :cond_5e
    move-object v9, v2

    .line 747
    const-string v2, "url"

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 748
    const-string v5, "title"

    const-string v6, "MAHAAN NOTICE"

    .line 749
    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v5, "message"

    .line 750
    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lcom/mahaan/hook/x/a$12;

    invoke-direct {v10, v2, v3, p0}, Lcom/mahaan/hook/x/a$12;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    .line 759
    const-string v2, "OFF"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_82

    const-string v1, "EXIT"

    :cond_82
    move-object v11, v1

    new-instance v12, Lcom/mahaan/hook/x/a$13;

    invoke-direct {v12, v3, p0}, Lcom/mahaan/hook/x/a$13;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    const-string v1, "imageUrl"

    .line 764
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 748
    const-string v6, "\u25ce"

    const/4 v13, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v14}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    .line 765
    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    return-void

    :cond_99
    move-object v5, p0

    .line 768
    invoke-static {v5}, Lcom/mahaan/hook/x/a;->afterCommand(Landroid/app/Activity;)V

    return-void
.end method

.method static recordAppOpenBlocking()V
    .registers 4

    .line 528
    const-string v0, "Android "

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 529
    const-string v2, "appId"

    sget-object v3, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 530
    const-string v2, "package"

    sget-object v3, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 531
    const-string v2, "model"

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 532
    const-string v2, "brand"

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 533
    const-string v2, "android"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 534
    const-string v0, "sdk"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 535
    const-string v0, "appVersion"

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 536
    const-string v0, "appVersionCode"

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionCode()I

    move-result v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 537
    const-string v0, "lastSeen"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 538
    invoke-static {}, Lcom/mahaan/hook/x/a;->deviceRecordUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->patchBlocking(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_63
    .catchall {:try_start_2 .. :try_end_63} :catchall_63

    :catchall_63
    return-void
.end method

.method static recordDeviceBlocking(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 6

    const-string p0, "Android "

    .line 545
    :try_start_2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 546
    const-string v1, "appId"

    sget-object v2, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 547
    const-string v1, "model"

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 548
    const-string v1, "brand"

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 549
    const-string v1, "android"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 550
    const-string p0, "sdk"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 551
    const-string p0, "key"

    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_3b
    .catchall {:try_start_2 .. :try_end_3b} :catchall_7c

    .line 552
    const-string p0, "label"

    const-string p2, ""

    if-nez p1, :cond_43

    move-object v1, p2

    goto :goto_47

    :cond_43
    :try_start_43
    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_47
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_4a
    .catchall {:try_start_43 .. :try_end_4a} :catchall_7c

    .line 553
    const-string p0, "role"

    if-nez p1, :cond_4f

    goto :goto_55

    :cond_4f
    :try_start_4f
    const-string p2, "user"

    invoke-virtual {p1, p0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_55
    invoke-virtual {v0, p0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 554
    const-string p0, "appVersion"

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 555
    const-string p0, "package"

    sget-object p1, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 556
    const-string p0, "lastSeen"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    invoke-virtual {v0, p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 557
    invoke-static {}, Lcom/mahaan/hook/x/a;->deviceRecordUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/mahaan/hook/x/a;->patchBlocking(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_7c
    .catchall {:try_start_4f .. :try_end_7c} :catchall_7c

    :catchall_7c
    return-void
.end method

.method static registerLifecycle()V
    .registers 2

    .line 2494
    :try_start_0
    sget-boolean v0, Lcom/mahaan/hook/x/a;->lcRegistered:Z

    if-nez v0, :cond_16

    sget-object v0, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_16

    :cond_9
    const/4 v1, 0x1

    .line 2495
    sput-boolean v1, Lcom/mahaan/hook/x/a;->lcRegistered:Z

    .line 2496
    check-cast v0, Landroid/app/Application;

    new-instance v1, Lcom/mahaan/hook/x/a$49;

    invoke-direct {v1}, Lcom/mahaan/hook/x/a$49;-><init>()V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_16

    :catchall_16
    :cond_16
    :goto_16
    return-void
.end method

.method static releaseStarting()V
    .registers 1

    const/4 v0, 0x0

    .line 188
    sput-boolean v0, Lcom/mahaan/hook/x/a;->starting:Z

    return-void
.end method

.method static resolveAppId()Ljava/lang/String;
    .registers 2

    .line 280
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->MOD_ID:Ljava/lang/String;

    if-nez v0, :cond_7

    const-string v0, ""

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 281
    :goto_b
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_19

    sget-object v1, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 282
    :cond_19
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->normalizeAppId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_0 .. :try_end_1d} :catchall_1e

    return-object v0

    .line 284
    :catchall_1e
    const-string v0, "unknown_app"

    return-object v0
.end method

.method static resolveDeviceId()Ljava/lang/String;
    .registers 4

    .line 193
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;
    :try_end_2
    .catchall {:try_start_0 .. :try_end_2} :catchall_4c

    const-string v1, "device_uuid"

    const/4 v2, 0x0

    if-nez v0, :cond_9

    move-object v0, v2

    goto :goto_d

    :cond_9
    :try_start_9
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_d
    if-eqz v0, :cond_16

    .line 194
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_13
    .catchall {:try_start_9 .. :try_end_13} :catchall_4c

    if-lez v3, :cond_16

    return-object v0

    .line 197
    :cond_16
    :try_start_16
    sget-object v0, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v3, "android_id"

    invoke-static {v0, v3}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_22
    .catchall {:try_start_16 .. :try_end_22} :catchall_23

    goto :goto_24

    :catchall_23
    nop

    :goto_24
    if-eqz v2, :cond_34

    .line 200
    :try_start_26
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_34

    const-string v0, "9774d56d682e549c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 201
    :cond_34
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    .line 203
    :cond_3c
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_4b

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_4b
    .catchall {:try_start_26 .. :try_end_4b} :catchall_4c

    :cond_4b
    return-object v2

    .line 206
    :catchall_4c
    const-string v0, "unknown-device"

    return-object v0
.end method

.method static rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 1239
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1240
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1241
    invoke-static {p3, p2}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p1, :cond_1a

    const/4 p0, 0x1

    .line 1242
    invoke-static {p3, p0}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1a
    return-object v0
.end method

.method static saveSession(Lcom/mahaan/hook/x/a$FoundKey;)V
    .registers 12

    .line 976
    const-string v0, "full"

    const-string v1, "type"

    :try_start_4
    const-string v2, "trial"

    iget-object v3, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v3, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2
    :try_end_10
    .catchall {:try_start_4 .. :try_end_10} :catchall_8d

    .line 977
    const-string v3, "activatedAt"

    const-wide/16 v4, 0x0

    if-eqz v2, :cond_26

    :try_start_16
    iget-wide v6, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    cmp-long v2, v6, v4

    if-lez v2, :cond_1f

    iget-wide v2, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    goto :goto_2c

    :cond_1f
    iget-object v2, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    goto :goto_2c

    .line 978
    :cond_26
    iget-object v2, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 979
    :goto_2c
    iget-object v4, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    iget-wide v5, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    invoke-static {v4, v5, v6}, Lcom/mahaan/hook/x/a;->computeExpiry(Lorg/json/JSONObject;J)J

    move-result-wide v4

    .line 980
    sget-object v6, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "session_key"

    iget-object v8, p0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    .line 981
    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "session_label"

    iget-object v8, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v9, "label"

    iget-object v10, p0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    .line 982
    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    const-string v7, "session_type"

    iget-object v8, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    .line 983
    invoke-virtual {v8, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v6, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_role"

    iget-object v6, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v7, "role"

    const-string v8, "user"

    .line 984
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "session_open"

    iget-object p0, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    const-string v6, "open"

    const-string v7, "HOME"

    .line 985
    invoke-virtual {p0, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "session_activatedAt"

    .line 986
    invoke-interface {p0, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "session_expiresAt"

    .line 987
    invoke-interface {p0, v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 988
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_8d
    .catchall {:try_start_16 .. :try_end_8d} :catchall_8d

    :catchall_8d
    return-void
.end method

.method static sd([I)Ljava/lang/String;
    .registers 5

    .line 80
    array-length v0, p0

    new-array v0, v0, [C

    const/4 v1, 0x0

    .line 81
    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_16

    aget v2, p0, v1

    mul-int/lit8 v3, v1, 0xd

    and-int/lit8 v3, v3, 0x1f

    add-int/lit8 v3, v3, 0x5a

    xor-int/2addr v2, v3

    int-to-char v2, v2

    aput-char v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 82
    :cond_16
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method static setErr(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 2

    .line 2048
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_d

    .line 2049
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_d

    const/4 p1, 0x0

    goto :goto_f

    :cond_d
    const/16 p1, 0x8

    :goto_f
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setVisibility(I)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_12

    :catchall_12
    return-void
.end method

.method static shake(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x0

    .line 1335
    :try_start_1
    filled-new-array {v0}, [I

    move-result-object v0

    .line 1336
    new-instance v1, Lcom/mahaan/hook/x/a$24;

    invoke-direct {v1, v0, p0}, Lcom/mahaan/hook/x/a$24;-><init>([ILandroid/view/View;)V

    .line 1348
    sget-object p0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_f

    :catchall_f
    return-void
.end method

.method public static show(Landroid/app/Activity;)V
    .registers 4

    if-nez p0, :cond_3

    goto :goto_46

    .line 159
    :cond_3
    :try_start_3
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/mahaan/hook/x/a;->actRef:Ljava/lang/ref/WeakReference;

    .line 160
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    .line 161
    sget-object v1, Lcom/mahaan/hook/x/a;->PREF:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    .line 162
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/app/Activity;)V

    .line 163
    invoke-static {}, Lcom/mahaan/hook/x/a;->resolveAppId()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->appId:Ljava/lang/String;

    .line 164
    invoke-static {}, Lcom/mahaan/hook/x/a;->resolveDeviceId()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    .line 165
    invoke-static {}, Lcom/mahaan/hook/x/a;->registerLifecycle()V

    .line 166
    sget-boolean v0, Lcom/mahaan/hook/x/a;->starting:Z

    if-eqz v0, :cond_30

    goto :goto_46

    :cond_30
    const/4 v0, 0x1

    .line 167
    sput-boolean v0, Lcom/mahaan/hook/x/a;->starting:Z

    .line 168
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mahaan/hook/x/a$1;

    invoke-direct {v1}, Lcom/mahaan/hook/x/a$1;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 170
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 171
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->showSplash(Landroid/app/Activity;)V

    .line 172
    invoke-static {p0, v2}, Lcom/mahaan/hook/x/a;->fetchAndProceed(Landroid/app/Activity;Z)V
    :try_end_46
    .catchall {:try_start_3 .. :try_end_46} :catchall_46

    :catchall_46
    :goto_46
    return-void
.end method

.method static showDialogWithShots(Landroid/app/Activity;Landroid/app/Dialog;)V
    .registers 6

    if-nez p1, :cond_3

    goto :goto_38

    .line 1211
    :cond_3
    :try_start_3
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/app/Activity;)V

    .line 1212
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/view/Window;)V

    .line 1213
    new-instance v0, Lcom/mahaan/hook/x/a$21;

    invoke-direct {v0, p0, p1}, Lcom/mahaan/hook/x/a$21;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1219
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1220
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/app/Activity;)V

    .line 1221
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/view/Window;)V

    .line 1222
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/hook/x/a$22;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/hook/x/a$22;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    const-wide/16 v2, 0xb4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1228
    new-instance v1, Lcom/mahaan/hook/x/a$23;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/hook/x/a$23;-><init>(Landroid/app/Activity;Landroid/app/Dialog;)V

    const-wide/16 p0, 0x28a

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_38
    .catchall {:try_start_3 .. :try_end_38} :catchall_38

    :catchall_38
    :goto_38
    return-void
.end method

.method static showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V
    .registers 19

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    .line 1588
    invoke-static/range {v0 .. v9}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void
.end method

.method static showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p9

    .line 1596
    :try_start_6
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/app/Activity;)V

    .line 1597
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 1598
    new-instance v6, Landroid/app/Dialog;

    invoke-direct {v6, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 1599
    invoke-virtual {v6, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const/4 v7, 0x0

    .line 1600
    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1601
    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    if-eqz p8, :cond_26

    .line 1603
    new-instance v4, Lcom/mahaan/hook/x/a$28;

    invoke-direct {v4}, Lcom/mahaan/hook/x/a$28;-><init>()V

    invoke-virtual {v6, v4}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 1609
    :cond_26
    sput-object v6, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    .line 1611
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1612
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x16

    .line 1613
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v9, 0x12

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v8, v5, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1614
    invoke-static {}, Lcom/mahaan/hook/x/a;->cCard()I

    move-result v5

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v10

    invoke-static {v5, v10, v4, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1617
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1618
    sget-object v5, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v5, 0x8

    .line 1619
    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    const v10, -0xb5c286

    const v11, -0xdbe1c8

    const/16 v12, 0xe

    .line 1620
    invoke-static {v11, v10, v12, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1621
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x84

    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    const/4 v14, -0x1

    invoke-direct {v10, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v13, 0x6

    .line 1622
    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1623
    invoke-virtual {v4, v10}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1624
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_9c

    .line 1625
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_9c

    invoke-static {v4, v2}, Lcom/mahaan/hook/x/a;->loadIntoBanner(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 1627
    :cond_9c
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-nez p1, :cond_a6

    .line 1628
    const-string v4, "!"

    goto :goto_a8

    :cond_a6
    move-object/from16 v4, p1

    :goto_a8
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41d00000    # 26.0f

    .line 1629
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x0

    .line 1630
    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1631
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v4, 0x11

    .line 1632
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v10, 0x3e

    .line 1633
    invoke-static {v0, v10}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    .line 1634
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1635
    iput v3, v13, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1636
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1637
    invoke-static {}, Lcom/mahaan/hook/x/a;->cGlow1()I

    move-result v10

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v13

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v15

    filled-new-array {v10, v13, v15}, [I

    move-result-object v10

    const/16 v13, 0x1f

    invoke-static {v10, v13, v0}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    .line 1638
    invoke-virtual {v10, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1639
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1640
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41900000    # 18.0f

    move-object/from16 v10, p2

    .line 1642
    invoke-static {v0, v10, v2, v14, v3}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1643
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1644
    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v7, v3, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1645
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v1, :cond_11e

    .line 1647
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_11e

    const/high16 v2, 0x41580000    # 13.5f

    const v3, -0x272d10

    .line 1648
    invoke-static {v0, v1, v2, v3, v7}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1649
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1650
    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1651
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1654
    :cond_11e
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    .line 1655
    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-nez p4, :cond_12d

    .line 1656
    const-string v1, "OK"

    goto :goto_12f

    :cond_12d
    move-object/from16 v1, p4

    :goto_12f
    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v2

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1657
    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1658
    new-instance v2, Lcom/mahaan/hook/x/a$29;

    move-object/from16 v3, p5

    invoke-direct {v2, v3}, Lcom/mahaan/hook/x/a$29;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1664
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p6, :cond_188

    .line 1666
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_188

    .line 1667
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    const/16 v1, 0xa

    .line 1668
    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v4, -0x7580

    const/4 v5, 0x0

    const v2, -0xdbe1c8

    const/4 v3, 0x0

    move-object/from16 v1, p6

    .line 1669
    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, -0xb5d5c6

    .line 1670
    invoke-static {v11, v2, v12, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1671
    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1672
    new-instance v2, Lcom/mahaan/hook/x/a$30;

    move-object/from16 v3, p7

    invoke-direct {v2, v3}, Lcom/mahaan/hook/x/a$30;-><init>(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1678
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1681
    :cond_188
    invoke-virtual {v6, v8}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1682
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1b8

    .line 1684
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x2

    .line 1685
    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const v2, 0x3f2e147b    # 0.68f

    .line 1686
    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    .line 1687
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f666666    # 0.9f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v3, -0x2

    .line 1688
    invoke-virtual {v1, v2, v3}, Landroid/view/Window;->setLayout(II)V

    .line 1690
    :cond_1b8
    invoke-static {v0, v6}, Lcom/mahaan/hook/x/a;->showDialogWithShots(Landroid/app/Activity;Landroid/app/Dialog;)V
    :try_end_1bb
    .catchall {:try_start_6 .. :try_end_1bb} :catchall_1bc

    return-void

    .line 1692
    :catchall_1bc
    const-string v0, "Dialog khola gelo na"

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static showLivePopups(Landroid/app/Activity;)V
    .registers 16

    .line 2821
    const-string v1, "seen_announcement"

    const-string v2, "seen_command"

    :try_start_4
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v3

    if-eqz v3, :cond_11b

    .line 2822
    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_11b

    sget-object v3, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v3, :cond_16

    goto/16 :goto_11b

    .line 2823
    :cond_16
    const-string v4, "command"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1c
    .catchall {:try_start_4 .. :try_end_1c} :catchall_11b

    .line 2824
    const-string v4, "NONE"

    if-nez v3, :cond_22

    move-object v5, v4

    goto :goto_28

    :cond_22
    :try_start_22
    const-string v5, "action"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5
    :try_end_28
    .catchall {:try_start_22 .. :try_end_28} :catchall_11b

    .line 2825
    :goto_28
    const-string v6, "id"

    const-string v7, ""

    if-nez v3, :cond_30

    move-object v8, v7

    goto :goto_34

    :cond_30
    :try_start_30
    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2826
    :goto_34
    sget-object v9, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v9, v2, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_3a
    .catchall {:try_start_30 .. :try_end_3a} :catchall_11b

    .line 2827
    const-string v10, "imageUrl"

    const-string v11, "OK"

    const-string v12, "button"

    const-string v13, "message"

    const-string v14, "title"

    if-eqz v3, :cond_ae

    if-eqz v5, :cond_ae

    :try_start_48
    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_ae

    .line 2828
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_ae

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ae

    .line 2829
    sget-object v1, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2830
    const-string v1, "url"

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2831
    const-string v2, "OFF"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    .line 2832
    const-string v4, "\u25ce"

    const-string v5, "MAHAAN NOTICE"

    .line 2833
    invoke-virtual {v3, v14, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2834
    invoke-virtual {v3, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2835
    invoke-virtual {v3, v12, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v9, v5

    new-instance v5, Lcom/mahaan/hook/x/a$57;

    invoke-direct {v5, v1, v2, p0}, Lcom/mahaan/hook/x/a$57;-><init>(Ljava/lang/String;ZLandroid/app/Activity;)V

    if-eqz v2, :cond_96

    .line 2842
    const-string v1, "EXIT"

    goto :goto_97

    :cond_96
    const/4 v1, 0x0

    :goto_97
    new-instance v11, Lcom/mahaan/hook/x/a$58;

    invoke-direct {v11, v2, p0}, Lcom/mahaan/hook/x/a$58;-><init>(ZLandroid/app/Activity;)V

    .line 2846
    invoke-virtual {v3, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v3, v6

    move-object v6, v1

    move-object v1, v4

    move-object v4, v8

    const/4 v8, 0x0

    move-object v0, v9

    move-object v9, v2

    move-object v2, v0

    move-object v0, p0

    move-object v7, v11

    .line 2832
    invoke-static/range {v0 .. v9}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void

    .line 2849
    :cond_ae
    sget-object v2, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    const-string v3, "announcement"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 2850
    sget-object v3, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v3, v1, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v2, :cond_118

    .line 2851
    const-string v4, "enabled"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_118

    .line 2852
    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2853
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_118

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_118

    .line 2854
    sget-object v3, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2855
    const-string v1, "link"

    invoke-virtual {v2, v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2856
    const-string v3, "\u25ce"

    const-string v4, "NOTICE"

    .line 2857
    invoke-virtual {v2, v14, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2858
    invoke-virtual {v2, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2859
    invoke-virtual {v2, v12, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v8, v3

    move-object v3, v5

    new-instance v5, Lcom/mahaan/hook/x/a$59;

    invoke-direct {v5, v1, p0}, Lcom/mahaan/hook/x/a$59;-><init>(Ljava/lang/String;Landroid/app/Activity;)V

    .line 2865
    invoke-virtual {v2, v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v2, v4

    move-object v4, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v8

    const/4 v8, 0x0

    move-object v0, p0

    .line 2856
    invoke-static/range {v0 .. v9}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;ZLjava/lang/String;)V

    return-void

    .line 2869
    :cond_118
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->maybeWelcome(Landroid/app/Activity;)V
    :try_end_11b
    .catchall {:try_start_48 .. :try_end_11b} :catchall_11b

    :catchall_11b
    :cond_11b
    :goto_11b
    return-void
.end method

.method static showLogin(Landroid/app/Activity;)V
    .registers 32

    move-object/from16 v0, p0

    .line 1702
    const-string v14, "images"

    .line 0
    const-string v1, "Attempts left: "

    const-string v2, "\u25cf  ONLINE  \u00b7  SECURED  \u00b7  v"

    .line 1702
    invoke-static {}, Lcom/mahaan/hook/x/a;->releaseStarting()V

    .line 1704
    :try_start_b
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/app/Activity;)V

    .line 1705
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 1706
    sget-object v3, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v3, :cond_17

    const/4 v15, 0x0

    goto :goto_1e

    :cond_17
    const-string v5, "loginDialog"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3
    :try_end_1d
    .catchall {:try_start_b .. :try_end_1d} :catchall_6b3

    move-object v15, v3

    .line 1707
    :goto_1e
    const-string v6, "MAHAAN ULTRA"

    if-nez v15, :cond_24

    move-object v3, v6

    goto :goto_2a

    :cond_24
    :try_start_24
    const-string v3, "title"

    invoke-virtual {v15, v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2a
    .catchall {:try_start_24 .. :try_end_2a} :catchall_6b3

    .line 1708
    :goto_2a
    const-string v7, ""

    if-nez v15, :cond_31

    :try_start_2e
    const-string v5, "Trial \u00b7 Name \u00b7 Full keys \u2014 all live from Firebase"

    goto :goto_37

    :cond_31
    const-string v5, "message"

    invoke-virtual {v15, v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_37
    if-nez v15, :cond_3c

    .line 1709
    const-string v8, "ENTER KEY / NAME"

    goto :goto_44

    :cond_3c
    const-string v8, "hint"

    const-string v9, "ENTER KEY / NAME"

    invoke-virtual {v15, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_44
    if-nez v15, :cond_4a

    .line 1710
    const-string v9, "UNLOCK"

    :goto_48
    move-object v10, v9

    goto :goto_53

    :cond_4a
    const-string v9, "positive"

    const-string v10, "UNLOCK"

    invoke-virtual {v15, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_48

    :goto_53
    if-nez v15, :cond_5a

    .line 1711
    const-string v9, "EXIT"

    :goto_57
    move-object/from16 v16, v9

    goto :goto_63

    :cond_5a
    const-string v9, "negative"

    const-string v11, "EXIT"

    invoke-virtual {v15, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    goto :goto_57

    :goto_63
    if-nez v15, :cond_68

    .line 1712
    const-string v9, "Age key likho."

    goto :goto_70

    :cond_68
    const-string v9, "empty"

    const-string v11, "Age key likho."

    invoke-virtual {v15, v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_70
    if-nez v15, :cond_75

    .line 1713
    const-string v11, "LOGIN KEY / NAME"

    goto :goto_85

    :cond_75
    const-string v11, "inputLabel"

    invoke-virtual {v15, v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "LOGIN KEY / NAME"

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :goto_85
    if-nez v15, :cond_8b

    .line 1714
    const-string v12, "WELCOME TO MAHAAN WORLD "

    :goto_89
    move-object v13, v12

    goto :goto_94

    :cond_8b
    const-string v12, "successToast"

    const-string v13, "WELCOME TO MAHAAN WORLD "

    invoke-virtual {v15, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto :goto_89

    :goto_94
    const/4 v12, 0x5

    if-nez v15, :cond_98

    goto :goto_a4

    .line 1715
    :cond_98
    const-string v4, "maxAttempts"

    invoke-virtual {v15, v4, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v12, 0x1

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v12, v4

    :goto_a4
    if-nez v15, :cond_ad

    const/16 v4, 0x1e

    move-object/from16 v20, v6

    const/16 v6, 0x1e

    goto :goto_bd

    .line 1716
    :cond_ad
    const-string v4, "lockSeconds"

    move-object/from16 v20, v6

    const/16 v6, 0x1e

    invoke-virtual {v15, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/4 v6, 0x5

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    move v6, v4

    .line 1718
    :goto_bd
    new-instance v4, Landroid/app/Dialog;

    invoke-direct {v4, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    move/from16 v19, v6

    const/4 v6, 0x1

    .line 1719
    invoke-virtual {v4, v6}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const/4 v6, 0x0

    .line 1720
    invoke-virtual {v4, v6}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1721
    invoke-virtual {v4, v6}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 1722
    new-instance v6, Lcom/mahaan/hook/x/a$31;

    invoke-direct {v6}, Lcom/mahaan/hook/x/a$31;-><init>()V

    invoke-virtual {v4, v6}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 1727
    sput-object v4, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    .line 1729
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object/from16 v22, v4

    const/4 v4, 0x1

    .line 1730
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1731
    invoke-static {}, Lcom/mahaan/hook/x/a;->cCard()I

    move-result v4

    move-object/from16 v23, v9

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v9

    move-object/from16 v24, v10

    const/16 v10, 0x18

    invoke-static {v4, v9, v10, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1734
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 1735
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x11

    .line 1736
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v9, 0x14

    .line 1737
    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    move-object/from16 v25, v13

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    move-object/from16 v26, v15

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v15

    const/16 v9, 0x10

    move/from16 v28, v12

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v4, v10, v13, v15, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1738
    invoke-static {}, Lcom/mahaan/hook/x/a;->cGlow1()I

    move-result v10

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v12

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v13

    filled-new-array {v10, v12, v13}, [I

    move-result-object v10

    const/16 v12, 0x18

    invoke-static {v10, v12, v0}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1741
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1742
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v15, 0x8

    .line 1743
    invoke-virtual {v10, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    const/high16 v12, 0x33000000

    const v13, 0x66ffffff

    const/16 v9, 0xe

    .line 1744
    invoke-static {v12, v13, v9, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1745
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x60

    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    const/4 v15, -0x1

    invoke-direct {v12, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1746
    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1747
    invoke-virtual {v10, v12}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1748
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1749
    const-string v12, "loginBannerUrl"

    invoke-static {v14, v12}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v10, v12}, Lcom/mahaan/hook/x/a;->loadIntoBanner(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 1752
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/16 v12, 0x3e

    .line 1753
    invoke-static {v0, v12}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    .line 1754
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v12, 0x1

    .line 1755
    iput v12, v13, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1756
    invoke-virtual {v10, v13}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1758
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1759
    invoke-static {}, Lcom/mahaan/hook/x/a;->logoTextOf()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41a00000    # 20.0f

    .line 1760
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v9, 0x1

    const/4 v13, 0x0

    .line 1761
    invoke-virtual {v12, v13, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1762
    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v9, 0x11

    .line 1763
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1764
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1765
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v13, 0x1

    .line 1766
    invoke-virtual {v9, v13}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v13, 0x33000000

    .line 1767
    invoke-virtual {v9, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v13, 0x2

    .line 1768
    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    const v15, -0x33000001    # -1.3421772E8f

    invoke-virtual {v9, v13, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1769
    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1770
    invoke-virtual {v10, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1772
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1773
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v12, 0x8

    .line 1774
    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1775
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v12}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1776
    invoke-virtual {v10, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1777
    const-string v12, "loginLogoUrl"

    invoke-static {v14, v12}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v9, v12}, Lcom/mahaan/hook/x/a;->loadIntoCircle(Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 1778
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    :try_end_1fd
    .catchall {:try_start_2e .. :try_end_1fd} :catchall_6b3

    .line 1782
    :try_start_1fd
    const-string v9, "scaleX"

    const/4 v12, 0x3

    new-array v12, v12, [F

    fill-array-data v12, :array_6ba

    invoke-static {v10, v9, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v9

    const-wide/16 v12, 0x708

    .line 1783
    invoke-virtual {v9, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v13, -0x1

    .line 1784
    invoke-virtual {v9, v13}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1785
    invoke-virtual {v9}, Landroid/animation/ObjectAnimator;->start()V

    .line 1786
    const-string v9, "scaleY"

    const/4 v12, 0x3

    new-array v12, v12, [F

    fill-array-data v12, :array_6c4

    invoke-static {v10, v9, v12}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v9

    const-wide/16 v12, 0x708

    .line 1787
    invoke-virtual {v9, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v13, -0x1

    .line 1788
    invoke-virtual {v9, v13}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1789
    invoke-virtual {v9}, Landroid/animation/ObjectAnimator;->start()V
    :try_end_22d
    .catchall {:try_start_1fd .. :try_end_22d} :catchall_22d

    :catchall_22d
    const/high16 v9, 0x41a80000    # 21.0f

    const/4 v12, 0x1

    const/4 v13, -0x1

    .line 1793
    :try_start_231
    invoke-static {v0, v3, v9, v13, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v9, 0x11

    .line 1794
    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v9, 0xa

    .line 1795
    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v12, 0x0

    invoke-virtual {v3, v12, v10, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1796
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v3, 0x4

    if-eqz v5, :cond_272

    .line 1798
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_272

    const/high16 v10, 0x41380000    # 11.5f

    const v13, -0x121601

    .line 1799
    invoke-static {v0, v5, v10, v13, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v10, 0x11

    .line 1800
    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v10, 0x8

    .line 1801
    invoke-static {v0, v10}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v0, v10}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v5, v13, v15, v9, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1802
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1805
    :cond_272
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1807
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 1808
    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x14

    .line 1809
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v9, 0x10

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v9

    const/16 v4, 0x12

    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v15, v5, v10, v9, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1810
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1813
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v4, 0x41200000    # 10.0f

    const v5, -0x960f52

    const/4 v12, 0x1

    invoke-static {v0, v2, v4, v5, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v9, 0x11

    .line 1814
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v9, 0xc

    .line 1815
    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    const/4 v5, 0x6

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v2, v4, v10, v12, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    const v4, 0x1400e676

    const v10, 0x3300e676

    const/16 v12, 0x14

    .line 1816
    invoke-static {v4, v10, v12, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1817
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v4, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v12, 0x1

    .line 1818
    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1819
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1820
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v2, -0x465801

    const/high16 v4, 0x41300000    # 11.0f

    .line 1822
    invoke-static {v0, v11, v4, v2, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v11, 0x10

    .line 1823
    invoke-static {v0, v11}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v11

    const/4 v13, 0x0

    invoke-virtual {v2, v13, v12, v13, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1824
    invoke-virtual {v15, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1827
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1828
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1829
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1830
    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v11, v2, v12, v13, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v2, -0xb5c286

    const v12, -0xdbe1c8

    const/16 v13, 0xe

    .line 1831
    invoke-static {v12, v2, v13, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1833
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1834
    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v5, -0x888878

    .line 1835
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v5, -0x1

    .line 1836
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v5, 0x41700000    # 15.0f

    .line 1837
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setTextSize(F)V

    const/4 v5, 0x1

    .line 1838
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1839
    sget-object v8, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v8, v5}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;I)V

    const v5, 0x80081

    .line 1840
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v5, 0x0

    .line 1841
    invoke-virtual {v2, v5}, Landroid/widget/EditText;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0xa

    .line 1842
    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    const/16 v5, 0x8

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v8, v12, v13, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1843
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    invoke-direct {v3, v12, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1844
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1845
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1846
    sput-object v2, Lcom/mahaan/hook/x/a;->loginEtRef:Landroid/widget/EditText;

    .line 1847
    sget-object v3, Lcom/mahaan/hook/x/a;->typedRestore:Ljava/lang/String;

    if-eqz v3, :cond_39f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_39f

    .line 1848
    sget-object v3, Lcom/mahaan/hook/x/a;->typedRestore:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    :try_end_396
    .catchall {:try_start_231 .. :try_end_396} :catchall_6b3

    .line 1849
    :try_start_396
    sget-object v3, Lcom/mahaan/hook/x/a;->typedRestore:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSelection(I)V
    :try_end_39f
    .catchall {:try_start_396 .. :try_end_39f} :catchall_39f

    :catchall_39f
    :cond_39f
    const/16 v17, 0x0

    .line 1851
    :try_start_3a1
    sput-object v17, Lcom/mahaan/hook/x/a;->typedRestore:Ljava/lang/String;

    .line 1853
    const-string v3, "PASTE"

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v5

    const/4 v12, 0x1

    invoke-static {v0, v3, v4, v5, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v5, 0x11

    .line 1854
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v5, 0xa

    .line 1855
    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    const/4 v13, 0x6

    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v3, v12, v5, v8, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1856
    new-instance v5, Lcom/mahaan/hook/x/a$32;

    invoke-direct {v5, v0, v2}, Lcom/mahaan/hook/x/a$32;-><init>(Landroid/app/Activity;Landroid/widget/EditText;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1871
    const-string v5, "pasteButton"

    const/4 v12, 0x1

    invoke-static {v5, v12}, Lcom/mahaan/hook/x/a;->feat(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_3dd

    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1873
    :cond_3dd
    const-string v3, "SHOW"

    const v5, -0x464c34

    invoke-static {v0, v3, v4, v5, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v5, 0x11

    .line 1874
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v13, 0x6

    .line 1875
    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v3, v4, v5, v12, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v12, 0x1

    .line 1876
    new-array v4, v12, [Z

    const/16 v21, 0x0

    aput-boolean v21, v4, v21

    .line 1877
    new-instance v5, Lcom/mahaan/hook/x/a$33;

    invoke-direct {v5, v4, v2, v3}, Lcom/mahaan/hook/x/a$33;-><init>([ZLandroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1892
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1893
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v3, 0x41480000    # 12.5f

    const/16 v4, -0x7580

    const/4 v12, 0x0

    .line 1895
    invoke-static {v0, v7, v3, v4, v12}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/16 v5, 0x11

    .line 1896
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v5, 0xa

    .line 1897
    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v8, v12, v3, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v5, 0x8

    .line 1898
    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1899
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1901
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move/from16 v12, v28

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41280000    # 10.5f

    const v4, -0x757c58

    const/4 v13, 0x0

    invoke-static {v0, v1, v3, v4, v13}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v26, :cond_460

    .line 1902
    const-string v3, "showAttempts"

    move-object/from16 v13, v26

    const/4 v4, 0x1

    invoke-virtual {v13, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_463

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_463

    :cond_460
    move-object/from16 v13, v26

    const/4 v4, 0x1

    :cond_463
    :goto_463
    const/16 v5, 0x11

    .line 1903
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v3, 0x4

    .line 1904
    invoke-static {v0, v3}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1905
    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1908
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1909
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    const/16 v9, 0x10

    .line 1910
    invoke-static {v0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1911
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v4, v2

    .line 1913
    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v2

    move-object v5, v3

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v3

    move-object/from16 v27, v4

    const/4 v4, -0x1

    move-object/from16 v28, v5

    const/4 v5, 0x1

    move-object/from16 v18, v1

    move-object/from16 v1, v24

    move-object/from16 v9, v28

    const/16 v26, 0x0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41700000    # 15.0f

    .line 1914
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1915
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1916
    invoke-virtual {v9, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    move-object v3, v7

    .line 1918
    new-instance v7, Landroid/widget/ProgressBar;

    invoke-direct {v7, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x18

    .line 1919
    invoke-static {v0, v4}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 1920
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x11

    .line 1921
    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1922
    invoke-virtual {v7, v4}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 1923
    invoke-virtual {v7, v4}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1924
    invoke-virtual {v9, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1925
    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1927
    new-instance v0, Lcom/mahaan/hook/x/a$34;

    move-object v10, v1

    move-object/from16 v30, v3

    move-object/from16 v29, v6

    move-object v4, v8

    move-object v8, v11

    move v11, v12

    move-object/from16 v26, v13

    move-object/from16 v17, v14

    move-object/from16 v5, v18

    move/from16 v12, v19

    move-object/from16 v9, v23

    move-object/from16 v13, v25

    move-object/from16 v3, v27

    const/16 v14, 0xc

    move-object/from16 v1, p0

    move-object v6, v2

    move-object/from16 v18, v15

    move-object/from16 v2, v22

    const/4 v15, 0x0

    invoke-direct/range {v0 .. v13}, Lcom/mahaan/hook/x/a$34;-><init>(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    move-object v7, v2

    move-object v2, v0

    move-object v0, v1

    move-object v1, v6

    move-object v6, v7

    move-object v7, v3

    .line 1933
    new-instance v3, Lcom/mahaan/hook/x/a$35;

    invoke-direct {v3, v2}, Lcom/mahaan/hook/x/a$35;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1936
    new-instance v1, Lcom/mahaan/hook/x/a$36;

    invoke-direct {v1, v2}, Lcom/mahaan/hook/x/a$36;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v7, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1947
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1948
    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1949
    invoke-static {}, Lcom/mahaan/hook/x/a;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    .line 1950
    invoke-static {v0, v14}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1951
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, -0x7580

    const/4 v5, 0x0

    const v2, -0xdbe1c8

    const/4 v3, 0x0

    move-object/from16 v1, v16

    .line 1953
    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, -0xb5d5c6

    const v3, -0xdbe1c8

    const/16 v13, 0xe

    .line 1954
    invoke-static {v3, v2, v13, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1955
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v2, v15, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    .line 1956
    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1957
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1958
    new-instance v2, Lcom/mahaan/hook/x/a$37;

    invoke-direct {v2}, Lcom/mahaan/hook/x/a$37;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1961
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1963
    const-string v1, "contactButton"

    const/4 v12, 0x1

    invoke-static {v1, v12}, Lcom/mahaan/hook/x/a;->feat(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_5a1

    invoke-static {}, Lcom/mahaan/hook/x/a;->contactShowInDialog()Z

    move-result v1

    if-eqz v1, :cond_5a1

    .line 1964
    const-string v1, "CONTACT"

    const v4, -0x465801

    const/4 v5, 0x0

    const v2, -0xdbe1c8

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/mahaan/hook/x/a;->makeButton(Landroid/app/Activity;Ljava/lang/String;IIIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, -0xb5c286

    const v3, -0xdbe1c8

    const/16 v13, 0xe

    .line 1965
    invoke-static {v3, v2, v13, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1966
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v15, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1967
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1968
    new-instance v2, Lcom/mahaan/hook/x/a$38;

    invoke-direct {v2}, Lcom/mahaan/hook/x/a$38;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1971
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5a1
    move-object/from16 v1, v18

    .line 1973
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v26, :cond_5ab

    move-object/from16 v2, v30

    goto :goto_5b5

    .line 1975
    :cond_5ab
    const-string v2, "footerText"

    move-object/from16 v13, v26

    move-object/from16 v3, v30

    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_5b5
    if-eqz v2, :cond_5c1

    .line 1976
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5c3

    :cond_5c1
    move-object/from16 v2, v20

    .line 1977
    :cond_5c3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  Device: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mahaan/hook/x/a;->deviceShort()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41180000    # 9.5f

    const v4, -0x939978

    invoke-static {v0, v2, v3, v4, v15}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v5, 0x11

    .line 1978
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v13, 0xe

    .line 1979
    invoke-static {v0, v13}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v15, v3, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1980
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1983
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1984
    invoke-static {}, Lcom/mahaan/hook/x/a;->cCard()I

    move-result v2

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v3

    const/16 v4, 0x18

    invoke-static {v2, v3, v4, v0}, Lcom/mahaan/hook/x/a;->rounded(IIILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1985
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1986
    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/16 v5, 0x8

    .line 1987
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1988
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v3, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1989
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1990
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v13, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    move-object/from16 v4, v29

    invoke-virtual {v1, v4, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_634
    .catchall {:try_start_3a1 .. :try_end_634} :catchall_6b3

    .line 1992
    :try_start_634
    invoke-virtual {v1, v12}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 1993
    new-instance v3, Lcom/mahaan/hook/x/a$39;

    invoke-direct {v3, v0}, Lcom/mahaan/hook/x/a$39;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
    :try_end_63f
    .catchall {:try_start_634 .. :try_end_63f} :catchall_63f

    .line 1999
    :catchall_63f
    :try_start_63f
    const-string v3, "loginBgUrl"

    move-object/from16 v5, v17

    invoke-static {v5, v3}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_65a

    .line 2000
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_65a

    .line 2001
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v4, v1, v3}, Lcom/mahaan/hook/x/a;->loadIntoDialogBg(Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/FrameLayout;Ljava/lang/String;)V

    .line 2004
    :cond_65a
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2005
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2007
    invoke-virtual {v6, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2008
    invoke-virtual {v6}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_696

    .line 2010
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x2

    .line 2011
    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    const v2, 0x3f2e147b    # 0.68f

    .line 2012
    invoke-virtual {v1, v2}, Landroid/view/Window;->setDimAmount(F)V

    const/16 v9, 0x10

    .line 2013
    invoke-virtual {v1, v9}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 2014
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v2, v2

    const v3, 0x3f6b851f    # 0.92f

    mul-float v2, v2, v3

    float-to-int v2, v2

    .line 2015
    invoke-virtual {v1, v2, v10}, Landroid/view/Window;->setLayout(II)V

    .line 2017
    :cond_696
    new-instance v1, Lcom/mahaan/hook/x/a$40;

    invoke-direct {v1, v6}, Lcom/mahaan/hook/x/a$40;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v6, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 2027
    sput-boolean v12, Lcom/mahaan/hook/x/a;->loginShowing:Z

    .line 2028
    invoke-static {v0, v6}, Lcom/mahaan/hook/x/a;->showDialogWithShots(Landroid/app/Activity;Landroid/app/Dialog;)V

    .line 2029
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    .line 2031
    sget-object v1, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/hook/x/a$41;

    invoke-direct {v2, v7, v0}, Lcom/mahaan/hook/x/a$41;-><init>(Landroid/widget/EditText;Landroid/app/Activity;)V

    const-wide/16 v3, 0x15e

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_6b2
    .catchall {:try_start_63f .. :try_end_6b2} :catchall_6b3

    goto :goto_6b8

    .line 2042
    :catchall_6b3
    const-string v0, "Login dialog khola gelo na"

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    :goto_6b8
    return-void

    nop

    :array_6ba
    .array-data 4
        0x3f800000    # 1.0f
        0x3f88f5c3    # 1.07f
        0x3f800000    # 1.0f
    .end array-data

    :array_6c4
    .array-data 4
        0x3f800000    # 1.0f
        0x3f88f5c3    # 1.07f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static showSplash(Landroid/app/Activity;)V
    .registers 12

    .line 1387
    const-string v0, "splash"

    .line 0
    const-string v1, "Secure online login \u00b7 v"

    .line 1387
    invoke-static {p0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_12c

    .line 1389
    :cond_c
    :try_start_c
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 1390
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x11

    .line 1391
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v5, -0xe8ecd9

    const v6, -0xf2f4e6

    .line 1392
    filled-new-array {v6, v5, v6}, [I

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v6, p0}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v5, 0x18

    .line 1393
    invoke-static {p0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v7, v8, v9, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1395
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1396
    invoke-static {}, Lcom/mahaan/hook/x/a;->logoTextOf()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41e00000    # 28.0f

    .line 1397
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x0

    .line 1398
    invoke-virtual {v5, v7, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 v7, -0x1

    .line 1399
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1400
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v8, 0x58

    .line 1401
    invoke-static {p0, v8}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    .line 1402
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1403
    invoke-static {}, Lcom/mahaan/hook/x/a;->cGlow1()I

    move-result v8

    invoke-static {}, Lcom/mahaan/hook/x/a;->cPrimary()I

    move-result v9

    invoke-static {}, Lcom/mahaan/hook/x/a;->cAccent()I

    move-result v10

    filled-new-array {v8, v9, v10}, [I

    move-result-object v8

    const/16 v9, 0x2c

    invoke-static {v8, v9, p0}, Lcom/mahaan/hook/x/a;->gradient([IILandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    .line 1404
    invoke-virtual {v8, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v9, 0x2

    .line 1405
    invoke-static {p0, v9}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v9

    const v10, 0x66ffffff

    invoke-virtual {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1406
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1407
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1409
    const-string v5, "title"

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "MAHAAN ULTRA"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-static {p0, v5, v8, v7, v3}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1410
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v7, 0x12

    .line 1411
    invoke-static {p0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v5, v6, v8, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1412
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1414
    const-string v5, "subtitle"

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->imageUrlOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "Connecting to MAHAAN Cloud\u2026"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->firstNonEmpty(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v5, 0x41500000    # 13.0f

    const v8, -0x465801

    invoke-static {p0, v0, v5, v8, v6}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1415
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x6

    .line 1416
    invoke-static {p0, v5}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v0, v6, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1417
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1419
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    .line 1420
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x2a

    invoke-static {p0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v7}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1421
    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1422
    invoke-virtual {v0, v5}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1423
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appVersionName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    const v3, -0x858c6a

    invoke-static {p0, v0, v1, v3, v6}, Lcom/mahaan/hook/x/a;->tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1426
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v1, 0x16

    .line 1427
    invoke-static {p0, v1}, Lcom/mahaan/hook/x/a;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v6, v1, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1428
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1430
    invoke-virtual {p0, v2}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V
    :try_end_12c
    .catchall {:try_start_c .. :try_end_12c} :catchall_12c

    :catchall_12c
    :goto_12c
    return-void
.end method

.method static standaloneMode(Landroid/app/Activity;)Z
    .registers 3

    const/4 v0, 0x0

    if-eqz p0, :cond_15

    .line 1380
    :try_start_3
    const-string v1, "com.mahaan.hook.x.MainActivity"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_15

    if-eqz p0, :cond_15

    const/4 p0, 0x1

    return p0

    :catchall_15
    :cond_15
    return v0
.end method

.method static startKeySync()V
    .registers 3

    .line 2530
    :try_start_0
    sget-boolean v0, Lcom/mahaan/hook/x/a;->syncKeyActive:Z

    if-nez v0, :cond_4d

    sget-boolean v0, Lcom/mahaan/hook/x/a;->syncActive:Z

    if-eqz v0, :cond_4d

    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    if-nez v0, :cond_d

    goto :goto_4d

    .line 2531
    :cond_d
    const-string v1, "session_key"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4d

    .line 2532
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_22

    goto :goto_4d

    .line 2533
    :cond_22
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/hook/x/a;->syncKeyUpper:Ljava/lang/String;

    const/4 v0, 0x0

    .line 2534
    sput-object v0, Lcom/mahaan/hook/x/a;->syncKeyObj:Lorg/json/JSONObject;

    const/4 v0, 0x1

    .line 2535
    sput-boolean v0, Lcom/mahaan/hook/x/a;->syncKeyActive:Z

    .line 2536
    new-instance v1, Ljava/lang/Thread;

    sget-object v2, Lcom/mahaan/hook/x/a;->syncKeyUpper:Ljava/lang/String;

    .line 2537
    invoke-static {v2}, Lcom/mahaan/hook/x/a;->keyUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2536
    invoke-static {v2, v0}, Lcom/mahaan/hook/x/a;->streamRunnable(Ljava/lang/String;Z)Ljava/lang/Runnable;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/mahaan/hook/x/a;->syncKeyThread:Ljava/lang/Thread;

    .line 2538
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2539
    sget-object v0, Lcom/mahaan/hook/x/a;->syncKeyThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_4d
    .catchall {:try_start_0 .. :try_end_4d} :catchall_4d

    :catchall_4d
    :cond_4d
    :goto_4d
    return-void
.end method

.method static startShotGuard()V
    .registers 4

    .line 1165
    :try_start_0
    sget-boolean v0, Lcom/mahaan/hook/x/a;->shotGuardRunning:Z

    if-eqz v0, :cond_5

    goto :goto_11

    :cond_5
    const/4 v0, 0x1

    .line 1166
    sput-boolean v0, Lcom/mahaan/hook/x/a;->shotGuardRunning:Z

    .line 1167
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    sget-object v1, Lcom/mahaan/hook/x/a;->SHOT_GUARD:Ljava/lang/Runnable;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_11

    :catchall_11
    :goto_11
    return-void
.end method

.method static startSync()V
    .registers 4

    .line 2516
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-eqz v0, :cond_2b

    sget-object v0, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    if-nez v0, :cond_9

    goto :goto_2b

    .line 2517
    :cond_9
    sget-boolean v0, Lcom/mahaan/hook/x/a;->syncActive:Z

    if-nez v0, :cond_28

    const/4 v0, 0x1

    .line 2518
    sput-boolean v0, Lcom/mahaan/hook/x/a;->syncActive:Z

    .line 2519
    new-instance v1, Ljava/lang/Thread;

    invoke-static {}, Lcom/mahaan/hook/x/a;->configUrl()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/mahaan/hook/x/a;->streamRunnable(Ljava/lang/String;Z)Ljava/lang/Runnable;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v1, Lcom/mahaan/hook/x/a;->syncThread:Ljava/lang/Thread;

    .line 2520
    invoke-virtual {v1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 2521
    sget-object v0, Lcom/mahaan/hook/x/a;->syncThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 2523
    :cond_28
    invoke-static {}, Lcom/mahaan/hook/x/a;->startKeySync()V
    :try_end_2b
    .catchall {:try_start_0 .. :try_end_2b} :catchall_2b

    :catchall_2b
    :cond_2b
    :goto_2b
    return-void
.end method

.method static stopSync()V
    .registers 1

    const/4 v0, 0x0

    .line 2545
    sput-boolean v0, Lcom/mahaan/hook/x/a;->syncActive:Z

    .line 2546
    sput-boolean v0, Lcom/mahaan/hook/x/a;->syncKeyActive:Z

    .line 2547
    :try_start_5
    sget-object v0, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_c
    .catchall {:try_start_5 .. :try_end_c} :catchall_c

    .line 2548
    :catchall_c
    :cond_c
    :try_start_c
    sget-object v0, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_13

    :catchall_13
    :cond_13
    const/4 v0, 0x0

    .line 2549
    sput-object v0, Lcom/mahaan/hook/x/a;->syncConn:Ljava/net/HttpURLConnection;

    .line 2550
    sput-object v0, Lcom/mahaan/hook/x/a;->syncKeyConn:Ljava/net/HttpURLConnection;

    return-void
.end method

.method static streamRunnable(Ljava/lang/String;Z)Ljava/lang/Runnable;
    .registers 3

    .line 2554
    new-instance v0, Lcom/mahaan/hook/x/a$50;

    invoke-direct {v0, p0, p1}, Lcom/mahaan/hook/x/a$50;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method

.method static themeColor(Ljava/lang/String;I)I
    .registers 4

    .line 1005
    :try_start_0
    sget-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    const-string v1, "theme"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_c
    if-nez v0, :cond_f

    goto :goto_23

    .line 1007
    :cond_f
    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_23

    .line 1008
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_23

    .line 1009
    :cond_1e
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    return p0

    :catchall_23
    :cond_23
    :goto_23
    return p1
.end method

.method static toast(Ljava/lang/String;)V
    .registers 3

    .line 1289
    :try_start_0
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_7

    goto :goto_9

    .line 1290
    :cond_7
    sget-object v0, Lcom/mahaan/hook/x/a;->app:Landroid/content/Context;

    :goto_9
    if-eqz v0, :cond_13

    const/4 v1, 0x0

    .line 1291
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_13

    :catchall_13
    :cond_13
    return-void
.end method

.method static trialRecordUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/mahaan/hook/x/a;->appBase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/mahaan/hook/x/a;->P_TRIALS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    .line 309
    invoke-static {p0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Lcom/mahaan/hook/x/a;->P_DOTJSON:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static tryUnlock(Landroid/app/Activity;Landroid/app/Dialog;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .registers 28

    move-object/from16 v5, p3

    move-object/from16 v3, p5

    const-string v0, "Ektu wait koro, "

    .line 2059
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 2060
    sget-wide v6, Lcom/mahaan/hook/x/a;->lockUntil:J

    cmp-long v4, v6, v1

    if-lez v4, :cond_2f

    sub-long/2addr v6, v1

    const-wide/16 v1, 0x3e7

    add-long/2addr v6, v1

    const-wide/16 v1, 0x3e8

    .line 2061
    div-long/2addr v6, v1

    .line 2062
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "s por abar try koro."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2063
    invoke-static/range {p7 .. p7}, Lcom/mahaan/hook/x/a;->shake(Landroid/view/View;)V

    return-void

    .line 2066
    :cond_2f
    invoke-virtual/range {p2 .. p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0
    :try_end_33
    .catchall {:try_start_6 .. :try_end_33} :catchall_8f

    const-string v1, ""

    if-nez v0, :cond_39

    move-object v0, v1

    goto :goto_45

    :cond_39
    :try_start_39
    invoke-virtual/range {p2 .. p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2067
    :goto_45
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_54

    move-object/from16 v2, p8

    .line 2068
    invoke-static {v5, v2}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2069
    invoke-static/range {p7 .. p7}, Lcom/mahaan/hook/x/a;->shake(Landroid/view/View;)V

    return-void

    :cond_54
    move-object/from16 v10, p2

    .line 2072
    invoke-static {p0, v10}, Lcom/mahaan/hook/x/a;->hideKeyboard(Landroid/app/Activity;Landroid/view/View;)V

    .line 2075
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    .line 2076
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2077
    const-string v4, "CHECKING\u2026"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v4, p6

    .line 2078
    invoke-virtual {v4, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2079
    invoke-static {v5, v1}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2081
    new-instance v14, Ljava/lang/Thread;

    move-object v1, v0

    new-instance v0, Lcom/mahaan/hook/x/a$42;

    move-object v11, p0

    move-object/from16 v12, p1

    move-object/from16 v9, p4

    move-object/from16 v6, p7

    move/from16 v7, p10

    move/from16 v8, p11

    move-object/from16 v13, p12

    move-object v2, v4

    move-object/from16 v4, p9

    invoke-direct/range {v0 .. v13}, Lcom/mahaan/hook/x/a$42;-><init>(Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;IILandroid/widget/TextView;Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;)V

    invoke-direct {v14, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2222
    invoke-virtual {v14}, Ljava/lang/Thread;->start()V
    :try_end_8e
    .catchall {:try_start_39 .. :try_end_8e} :catchall_8f

    return-void

    .line 2224
    :catchall_8f
    const-string p0, "Kichu ekta problem holo, abar try koro."

    invoke-static {v5, p0}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 2225
    :try_start_95
    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setEnabled(Z)V

    move-object/from16 v4, p9

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_9d
    .catchall {:try_start_95 .. :try_end_9d} :catchall_9d

    :catchall_9d
    return-void
.end method

.method static tv(Landroid/app/Activity;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 6

    .line 1253
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1254
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1255
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1256
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_15

    const/4 p0, 0x0

    const/4 p1, 0x1

    .line 1257
    invoke-virtual {v0, p0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_15
    return-object v0
.end method

.method static urlIsPlaceholder()Z
    .registers 2

    .line 321
    invoke-static {}, Lcom/mahaan/hook/x/a;->baseUrl()Ljava/lang/String;

    move-result-object v0

    .line 322
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-eqz v1, :cond_1d

    sget-object v1, Lcom/mahaan/hook/x/a;->P_YOUR_FB:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_1d

    sget-object v1, Lcom/mahaan/hook/x/a;->P_YOUR_PRJ:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v0, 0x0

    return v0

    :cond_1d
    :goto_1d
    const/4 v0, 0x1

    return v0
.end method

.method static validateKey(Lcom/mahaan/hook/x/a$FoundKey;Z)Ljava/lang/String;
    .registers 7

    if-eqz p0, :cond_51

    .line 950
    iget-object v0, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    if-nez v0, :cond_7

    goto :goto_51

    .line 951
    :cond_7
    iget-object v0, p0, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    .line 952
    const-string v1, "enabled"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_15

    const-string p0, "disabled"

    return-object p0

    .line 953
    :cond_15
    iget-wide v1, p0, Lcom/mahaan/hook/x/a$FoundKey;->trialStartedAt:J

    invoke-static {v0, v1, v2}, Lcom/mahaan/hook/x/a;->computeExpiry(Lorg/json/JSONObject;J)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p0, v1, v3

    if-lez p0, :cond_2c

    .line 954
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long p0, v1, v3

    if-gez p0, :cond_2c

    const-string p0, "expired"

    return-object p0

    :cond_2c
    if-eqz p1, :cond_4f

    .line 955
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->keyBindsDevice(Lorg/json/JSONObject;)Z

    move-result p0

    if-eqz p0, :cond_4f

    .line 956
    const-string p0, "deviceId"

    const-string p1, ""

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4f

    .line 957
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_4f

    sget-object p1, Lcom/mahaan/hook/x/a;->deviceId:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4f

    const-string p0, "deviceLocked"

    return-object p0

    :cond_4f
    const/4 p0, 0x0

    return-object p0

    .line 950
    :cond_51
    :goto_51
    const-string p0, "wrong"

    return-object p0
.end method
