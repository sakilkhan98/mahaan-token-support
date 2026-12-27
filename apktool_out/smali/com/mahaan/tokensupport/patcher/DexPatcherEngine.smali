.class public final Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;,
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;,
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;,
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;,
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$MethodOverflowGuardException;,
        Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;
    }
.end annotation


# static fields
.field private static final AUDIO_MANAGER:Ljava/lang/String; = "Landroid/media/AudioManager;"

.field private static final B_ADS:[B

.field private static final B_AUDIO:[B

.field private static final B_CREDENTIAL_MGR:[B

.field private static final B_EXTRA_SIGNIN_ACCT:[B

.field private static final B_GAID_INFO:[B

.field private static final B_GMS_ACCOUNT:[B

.field private static final B_GMS_AUTH_UTIL:[B

.field private static final B_GMS_SIGNIN:[B

.field private static final B_GMS_SIGNIN_CLIENT:[B

.field private static final B_GMS_ZBN:[B

.field private static final B_HOOK_CLASS:[B

.field private static final B_HOOK_LATEST:[B

.field private static final B_MAHAAN:[B

.field private static final B_MS_HOOK_CLASS:[B

.field private static final B_M_ADD_FLAGS:[B

.field private static final B_M_GET_ID:[B

.field private static final B_M_GET_INSTALLER:[B

.field private static final B_M_GET_INSTALL_SRC:[B

.field private static final B_M_GET_PKG_INFO:[B

.field private static final B_M_GET_STRING:[B

.field private static final B_M_HAS_SIG_CERT:[B

.field private static final B_M_INITIALIZE:[B

.field private static final B_M_REQ_AUDIO:[B

.field private static final B_M_SET_FLAGS:[B

.field private static final B_M_SET_SECURE:[B

.field private static final B_ONETAP_CLIENT:[B

.field private static final B_PM:[B

.field private static final B_SECURE:[B

.field private static final B_SIGNIN_HUB:[B

.field private static final B_SURFACE:[B

.field private static final B_WINDOW:[B

.field private static final CREDENTIAL_MGR:Ljava/lang/String; = "Landroidx/credentials/CredentialManager;"

.field private static final CRED_CB:Ljava/lang/String; = "Landroidx/credentials/CredentialManagerCallback;"

.field private static final CRED_REQ:Ljava/lang/String; = "Landroidx/credentials/GetCredentialRequest;"

.field private static final GAID_INFO:Ljava/lang/String; = "Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;"

.field private static final GMS_ACCOUNT:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;"

.field private static final GMS_AUTH_UTIL:Ljava/lang/String; = "Lcom/google/android/gms/auth/GoogleAuthUtil;"

.field private static final GMS_ONETAP_BEGIN_REQ:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/identity/BeginSignInRequest;"

.field private static final GMS_ONETAP_CLIENT:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/identity/SignInClient;"

.field private static final GMS_ONETAP_CRED:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/identity/SignInCredential;"

.field private static final GMS_ONETAP_INTENT_REQ:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/identity/GetSignInIntentRequest;"

.field private static final GMS_SIGNIN:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/signin/GoogleSignIn;"

.field private static final GMS_SIGNIN_CLIENT:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;"

.field private static final GMS_SIGNIN_HUB:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;"

.field private static final GMS_TASK:Ljava/lang/String; = "Lcom/google/android/gms/tasks/Task;"

.field private static final GMS_ZBN:Ljava/lang/String; = "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

.field private static final HOOK_CLASS:Ljava/lang/String; = "Lcom/mahaan/hook/MahaanHook;"

.field private static final HOOK_COMPAT30_CLASS:Ljava/lang/String; = "Lcom/mahaan/hook/HookCompat30;"

.field private static final MAHAAN_HELPER:Ljava/lang/String; = "Lsharechat/feature/greedy/MahaanTokenHelper;"

.field private static final MOBILE_ADS:Ljava/lang/String; = "Lcom/google/android/gms/ads/MobileAds;"

.field private static final MS_HOOK_CLASS:Ljava/lang/String; = "Lcom/msmods/hook/MsTokenHook;"

.field private static final PKG_MANAGER:Ljava/lang/String; = "Landroid/content/pm/PackageManager;"

.field private static final SECURE_SETTINGS:Ljava/lang/String; = "Landroid/provider/Settings$Secure;"

.field private static final SURFACE_VIEW:Ljava/lang/String; = "Landroid/view/SurfaceView;"

.field private static final WINDOW:Ljava/lang/String; = "Landroid/view/Window;"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 77
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v1, "Lcom/mahaan/hook/MahaanHook;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_HOOK_CLASS:[B

    .line 78
    const-string v1, "Lcom/msmods/hook/MsTokenHook;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MS_HOOK_CLASS:[B

    .line 79
    const-string v1, "MAHAAN_HOOK_V12"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_HOOK_LATEST:[B

    .line 80
    const-string v1, "Lcom/google/android/gms/auth/api/signin/GoogleSignIn;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_SIGNIN:[B

    .line 81
    const-string v1, "Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_SIGNIN_CLIENT:[B

    .line 82
    const-string v1, "Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_SIGNIN_HUB:[B

    .line 83
    const-string v1, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_ZBN:[B

    .line 84
    const-string v1, "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_ACCOUNT:[B

    .line 85
    const-string v1, "Lcom/google/android/gms/auth/GoogleAuthUtil;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_AUTH_UTIL:[B

    .line 86
    const-string v1, "Lcom/google/android/gms/auth/api/identity/SignInClient;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_ONETAP_CLIENT:[B

    .line 87
    const-string v1, "Landroidx/credentials/CredentialManager;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_CREDENTIAL_MGR:[B

    .line 88
    const-string v1, "Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GAID_INFO:[B

    .line 89
    const-string v1, "googleSignInAccount"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_EXTRA_SIGNIN_ACCT:[B

    .line 90
    const-string v1, "Lsharechat/feature/greedy/MahaanTokenHelper;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MAHAAN:[B

    .line 91
    const-string v1, "Landroid/media/AudioManager;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_AUDIO:[B

    .line 92
    const-string v1, "Landroid/view/Window;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_WINDOW:[B

    .line 93
    const-string v1, "Landroid/view/SurfaceView;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_SURFACE:[B

    .line 94
    const-string v1, "Landroid/provider/Settings$Secure;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_SECURE:[B

    .line 95
    const-string v1, "Landroid/content/pm/PackageManager;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_PM:[B

    .line 96
    const-string v1, "Lcom/google/android/gms/ads/MobileAds;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_ADS:[B

    .line 97
    const-string v1, "getString"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_STRING:[B

    .line 98
    const-string v1, "getId"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_ID:[B

    .line 99
    const-string v1, "requestAudioFocus"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_REQ_AUDIO:[B

    .line 100
    const-string v1, "setFlags"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_SET_FLAGS:[B

    .line 101
    const-string v1, "addFlags"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_ADD_FLAGS:[B

    .line 102
    const-string v1, "setSecure"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_SET_SECURE:[B

    .line 103
    const-string v1, "initialize"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_INITIALIZE:[B

    .line 104
    const-string v1, "getInstallerPackageName"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_INSTALLER:[B

    .line 105
    const-string v1, "getInstallSourceInfo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_INSTALL_SRC:[B

    .line 106
    const-string v1, "getPackageInfo"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    sput-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_PKG_INFO:[B

    .line 107
    const-string v1, "hasSigningCertificate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_HAS_SIG_CERT:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;
    .locals 0

    .line 50
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->ref(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p0

    return-object p0
.end method

.method private static applyRewrite(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;[BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 844
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p7, :cond_0

    const v3, 0xffdc

    if-le v0, v3, :cond_0

    move v11, v1

    goto :goto_0

    :cond_0
    move v11, v2

    .line 846
    :goto_0
    new-instance v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;

    move-object v5, p0

    move-object v6, p2

    move v7, p3

    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-direct/range {v4 .. v11}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)V

    .line 848
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/LinkedHashSet;-><init>(I)V

    .line 850
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 851
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v8

    if-eqz p7, :cond_2

    .line 852
    const-string v9, "Lcom/mahaan/hook/MahaanHook;"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_1

    const-string v9, "Lcom/mahaan/hook/HookCompat30;"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 853
    :cond_1
    iput-boolean v1, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    goto :goto_1

    .line 856
    :cond_2
    invoke-static {v8, p2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isSkippedClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 857
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 860
    :cond_3
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rewriteMethodGroup(Ljava/lang/Iterable;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;)Ljava/util/List;

    move-result-object v8

    .line 861
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v9

    invoke-static {v9, v4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rewriteMethodGroup(Ljava/lang/Iterable;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;)Ljava/util/List;

    move-result-object v9

    if-nez v8, :cond_4

    if-nez v9, :cond_4

    .line 863
    invoke-interface {v3, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 865
    :cond_4
    new-instance v10, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;

    if-eqz v8, :cond_5

    goto :goto_2

    .line 867
    :cond_5
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getDirectMethods()Ljava/lang/Iterable;

    move-result-object v8

    :goto_2
    if-eqz v9, :cond_6

    goto :goto_3

    .line 868
    :cond_6
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getVirtualMethods()Ljava/lang/Iterable;

    move-result-object v9

    :goto_3
    invoke-direct {v10, v7, v8, v9}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedClassDef;-><init>(Lcom/android/tools/smali/dexlib2/iface/ClassDef;Ljava/lang/Iterable;Ljava/lang/Iterable;)V

    .line 865
    invoke-interface {v3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 872
    :cond_7
    iget-boolean p2, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    if-nez p2, :cond_8

    .line 873
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-direct {p0, p1, v2, v2, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V

    return-object p0

    :cond_8
    if-eqz v11, :cond_a

    .line 876
    iget-object p2, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_a

    const/high16 p2, 0x10000

    sub-int/2addr p2, v0

    .line 878
    iget-object v2, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    if-le v2, p2, :cond_a

    invoke-static {v3, v4, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->willMethodRefsFit(Ljava/util/Set;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;I)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_4

    .line 879
    :cond_9
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$MethodOverflowGuardException;

    iget-object p1, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Method index out of range guard: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " + "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$MethodOverflowGuardException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 883
    :cond_a
    :goto_4
    new-instance p2, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;

    array-length p1, p1

    const/high16 v0, 0x20000

    add-int/2addr p1, v0

    invoke-direct {p2, p1}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;-><init>(I)V

    .line 884
    new-instance p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object p0

    invoke-direct {p1, p0, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;Ljava/util/Set;)V

    invoke-static {p2, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/iface/DexFile;)V

    .line 885
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDataStore;->getData()[B

    move-result-object p1

    iget p2, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    iget v0, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->otherHooks:I

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V

    return-object p0
.end method

.method private static callsMahaanMethod(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;Ljava/lang/String;)Z
    .locals 1

    .line 1228
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 1229
    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isHookMethodInstruction(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static cloneTokenOnly(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;
    .locals 3

    .line 430
    new-instance v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;-><init>()V

    const/4 v1, 0x1

    .line 431
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    .line 432
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 433
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 434
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method private static compareMutf8WithAscii([BI[B)I
    .locals 9

    .line 1445
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x80

    if-ge p1, v0, :cond_1

    const/16 v4, 0x23

    if-ge v2, v4, :cond_1

    add-int/lit8 v4, p1, 0x1

    .line 1449
    aget-byte p1, p0, p1

    and-int/2addr p1, v3

    if-nez p1, :cond_0

    move p1, v4

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x7

    move p1, v4

    goto :goto_0

    .line 1454
    :cond_1
    :goto_1
    array-length v2, p2

    move v4, v1

    :goto_2
    const/4 v5, -0x1

    if-ge p1, v0, :cond_9

    .line 1456
    aget-byte v6, p0, p1

    and-int/lit16 v7, v6, 0xff

    if-nez v7, :cond_3

    if-ge v4, v2, :cond_2

    return v5

    :cond_2
    return v1

    :cond_3
    if-lt v4, v2, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    if-ge v7, v3, :cond_6

    :cond_5
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_6
    and-int/lit16 v5, v6, 0xe0

    const/16 v8, 0xc0

    if-ne v5, v8, :cond_7

    add-int/lit8 v5, p1, 0x1

    if-ge v5, v0, :cond_7

    .line 1468
    aget-byte v5, p0, v5

    add-int/lit8 p1, p1, 0x2

    and-int/lit8 v6, v6, 0x1f

    shl-int/lit8 v6, v6, 0x6

    :goto_3
    and-int/lit8 v5, v5, 0x3f

    or-int v7, v6, v5

    goto :goto_4

    :cond_7
    and-int/lit16 v5, v6, 0xf0

    const/16 v8, 0xe0

    if-ne v5, v8, :cond_5

    add-int/lit8 v5, p1, 0x2

    if-ge v5, v0, :cond_5

    add-int/lit8 v7, p1, 0x1

    .line 1472
    aget-byte v7, p0, v7

    .line 1473
    aget-byte v5, p0, v5

    add-int/lit8 p1, p1, 0x3

    and-int/lit8 v6, v6, 0xf

    shl-int/lit8 v6, v6, 0xc

    and-int/lit8 v7, v7, 0x3f

    shl-int/lit8 v7, v7, 0x6

    or-int/2addr v6, v7

    goto :goto_3

    :goto_4
    add-int/lit8 v5, v4, 0x1

    .line 1480
    aget-byte v4, p2, v4

    and-int/lit16 v4, v4, 0xff

    if-eq v7, v4, :cond_8

    sub-int/2addr v7, v4

    return v7

    :cond_8
    move v4, v5

    goto :goto_2

    :cond_9
    if-ge v4, v2, :cond_a

    return v5

    :cond_a
    return v1
.end method

.method private static contains([B[B)Z
    .locals 8

    .line 1489
    array-length v0, p0

    array-length v1, p1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return v1

    .line 1491
    :cond_0
    aget-byte v2, p1, v1

    move v3, v1

    :goto_0
    if-gt v3, v0, :cond_4

    .line 1493
    aget-byte v4, p0, v3

    if-eq v4, v2, :cond_1

    goto :goto_2

    :cond_1
    const/4 v4, 0x1

    move v5, v4

    .line 1495
    :goto_1
    array-length v6, p1

    if-ge v5, v6, :cond_3

    add-int v6, v3, v5

    .line 1496
    aget-byte v6, p0, v6

    aget-byte v7, p1, v5

    if-eq v6, v7, :cond_2

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    return v4

    :cond_4
    return v1
.end method

.method public static countHookableTargetsPreview([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 326
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->needsInspect([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 328
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lcom/android/tools/smali/dexlib2/Opcodes;->getDefault()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v2

    invoke-direct {v0, v2, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    .line 329
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 330
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v2

    .line 331
    invoke-static {v2, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isSkippedClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 332
    :cond_2
    invoke-static {v2, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isInternalTargetClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v2

    .line 333
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 334
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v4

    if-nez v4, :cond_4

    goto :goto_1

    :cond_4
    if-eqz v2, :cond_6

    .line 337
    invoke-static {v3, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isZbnGetInstanceMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v4

    if-nez v4, :cond_5

    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->findTasksForResultRef(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object v4

    if-nez v4, :cond_5

    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isSignInHubOnCreate(Lcom/android/tools/smali/dexlib2/iface/Method;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_5
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 342
    :cond_6
    invoke-static {v3, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isParseResultContractMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-static {v3, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isCreateIntentContractMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v3

    if-eqz v3, :cond_7

    goto :goto_2

    .line 346
    :cond_7
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 347
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v5

    iget v5, v5, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    const/4 v6, 0x3

    if-ne v5, v6, :cond_8

    instance-of v5, v4, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v5, :cond_8

    .line 348
    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v4

    .line 349
    instance-of v5, v4, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v5, :cond_8

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-static {v4, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->matchTarget(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)I

    move-result v4

    if-eqz v4, :cond_8

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    return v1
.end method

.method public static discoverAuthTargets([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 208
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->discoverAuthTargetsLocal([BZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    move-result-object p0

    if-eqz p1, :cond_1

    .line 210
    invoke-virtual {p1, p0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->mergeDiscovery(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;)V

    :cond_1
    return-void
.end method

.method public static discoverAuthTargetsLocal([BZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    new-instance v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;-><init>()V

    .line 219
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_SIGNIN:[B

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    const-string v2, "GoogleSignIn"

    if-eqz v1, :cond_0

    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_0
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_AUTH_UTIL:[B

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    const-string v3, "GoogleAuthUtil"

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 221
    :cond_1
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_ONETAP_CLIENT:[B

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    const-string v3, "OneTap"

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 222
    :cond_2
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_CREDENTIAL_MGR:[B

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    const-string v3, "CredentialMgr"

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 223
    :cond_3
    sget-object v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MAHAAN:[B

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    const-string v3, "MahaanHelper"

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4
    if-nez p1, :cond_5

    goto/16 :goto_2

    .line 226
    :cond_5
    sget-object p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_ACCOUNT:[B

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result p1

    if-nez p1, :cond_6

    sget-object p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_EXTRA_SIGNIN_ACCT:[B

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_2

    .line 229
    :cond_6
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lcom/android/tools/smali/dexlib2/Opcodes;->getDefault()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {p1, v1, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    .line 230
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 231
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v1

    .line 232
    const-string v3, "Lcom/mahaan/hook/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "Lcom/msmods/hook/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_0

    .line 235
    :cond_8
    invoke-static {p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isStructuralZbnClass(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 236
    iget-object v3, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->zbnClasses:Ljava/util/Set;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 237
    iget-object v3, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    const-string v4, "R8 zbn"

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 239
    :cond_9
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 240
    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->findTasksForResultRef(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 241
    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->signInClasses:Ljava/util/Set;

    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 242
    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->detectedAuthStacks:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 244
    :cond_b
    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->extractSignInContractCallees(Lcom/android/tools/smali/dexlib2/iface/Method;)Ljava/util/Set;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 245
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    .line 246
    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    if-nez v4, :cond_c

    .line 248
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 249
    iget-object v5, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v5, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 251
    :cond_c
    invoke-interface {v4, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    :cond_d
    :goto_2
    return-object v0
.end method

.method private static extractSignInContractCallees(Lcom/android/tools/smali/dexlib2/iface/Method;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 505
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 506
    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    .line 507
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_6

    const/4 v2, 0x0

    .line 508
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "I"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/4 v3, 0x1

    .line 509
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Landroid/content/Intent;"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    .line 512
    :cond_1
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v0

    .line 513
    const-string v5, "Ljava/lang/Object;"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    .line 516
    :cond_2
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 517
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v0

    const/4 v5, 0x4

    if-ge v0, v5, :cond_3

    goto :goto_1

    .line 521
    :cond_3
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 522
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v5

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v5, v6, :cond_4

    instance-of v5, v0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v5, :cond_4

    .line 523
    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v0

    .line 524
    instance-of v5, v0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v5, :cond_4

    .line 525
    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 526
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v3, :cond_4

    .line 527
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/CharSequence;

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v5, "V"

    .line 528
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    if-nez v1, :cond_5

    .line 529
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 530
    :cond_5
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    :goto_1
    return-object v1
.end method

.method private static findTasksForResultRef(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;
    .locals 10

    .line 568
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    .line 569
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_7

    .line 570
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "Landroid/content/Intent;"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 573
    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v0

    .line 574
    const-string v5, "L"

    invoke-virtual {v0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 575
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, "Ljava/lang/String;"

    .line 576
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_1

    .line 579
    :cond_1
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object p0

    if-eqz p0, :cond_7

    .line 580
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_2

    goto/16 :goto_1

    .line 586
    :cond_2
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move-object v6, v1

    move v4, v3

    move v5, v4

    :cond_3
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 587
    instance-of v8, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v8, :cond_3

    .line 588
    move-object v8, v7

    check-cast v8, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v8

    .line 589
    instance-of v9, v8, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    if-eqz v9, :cond_5

    .line 590
    check-cast v8, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object v7

    .line 591
    const-string v8, "googleSignInStatus"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    move v4, v2

    goto :goto_0

    .line 592
    :cond_4
    const-string v8, "googleSignInAccount"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move v5, v2

    goto :goto_0

    .line 593
    :cond_5
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v7

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v7, v9, :cond_3

    instance-of v7, v8, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v7, :cond_3

    .line 594
    check-cast v8, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 595
    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v2, :cond_3

    .line 596
    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v9, "Ljava/lang/Object;"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 597
    invoke-interface {v8}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    move-object v6, v8

    goto :goto_0

    :cond_6
    if-eqz v4, :cond_7

    if-eqz v5, :cond_7

    if-eqz v6, :cond_7

    return-object v6

    :cond_7
    :goto_1
    return-object v1
.end method

.method private static hasAnyDiscoveredType([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 4

    .line 307
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 308
    const-string v3, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    return v2

    .line 312
    :cond_1
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 313
    const-string v3, "Lcom/google/android/gms/auth/api/signin/GoogleSignIn;"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    .line 317
    :cond_3
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 318
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_4

    return v2

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method public static hasDexString([B[B)Z
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    .line 1409
    array-length v1, p1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 1410
    :cond_0
    array-length v1, p0

    const/16 v2, 0x70

    if-lt v1, v2, :cond_6

    aget-byte v1, p0, v0

    const/16 v3, 0x64

    if-ne v1, v3, :cond_6

    const/4 v1, 0x1

    aget-byte v3, p0, v1

    const/16 v4, 0x65

    if-ne v3, v4, :cond_6

    const/4 v3, 0x2

    aget-byte v3, p0, v3

    const/16 v4, 0x78

    if-ne v3, v4, :cond_6

    const/4 v3, 0x3

    aget-byte v3, p0, v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_6

    const/16 v3, 0x24

    .line 1412
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->readLeInt([BI)I

    move-result v3

    const/16 v4, 0x38

    .line 1413
    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->readLeInt([BI)I

    move-result v4

    const/16 v5, 0x3c

    .line 1414
    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->readLeInt([BI)I

    move-result v5

    if-lt v3, v2, :cond_6

    if-lez v4, :cond_6

    if-lt v5, v2, :cond_6

    int-to-long v2, v5

    int-to-long v6, v4

    const-wide/16 v8, 0x4

    mul-long/2addr v6, v8

    add-long/2addr v6, v2

    .line 1415
    array-length v2, p0

    int-to-long v2, v2

    cmp-long v2, v6, v2

    if-gtz v2, :cond_6

    sub-int/2addr v4, v1

    move v2, v0

    :goto_0
    if-gt v2, v4, :cond_5

    add-int v3, v2, v4

    ushr-int/2addr v3, v1

    mul-int/lit8 v6, v3, 0x4

    add-int/2addr v6, v5

    .line 1421
    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->readLeInt([BI)I

    move-result v6

    if-ltz v6, :cond_4

    .line 1422
    array-length v7, p0

    if-lt v6, v7, :cond_1

    goto :goto_1

    .line 1425
    :cond_1
    invoke-static {p0, v6, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->compareMutf8WithAscii([BI[B)I

    move-result v6

    if-nez v6, :cond_2

    return v1

    :cond_2
    if-gez v6, :cond_3

    add-int/lit8 v2, v3, 0x1

    goto :goto_0

    :cond_3
    add-int/lit8 v3, v3, -0x1

    move v4, v3

    goto :goto_0

    .line 1423
    :cond_4
    :goto_1
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->contains([B[B)Z

    move-result p0

    return p0

    :cond_5
    return v0

    .line 1433
    :cond_6
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->contains([B[B)Z

    move-result p0

    return p0

    :cond_7
    :goto_2
    return v0
.end method

.method private static isCreateIntentContractMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 1

    .line 548
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInContractClasses:Ljava/util/Set;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 549
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result p1

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_0

    const-string p1, "Landroid/content/Intent;"

    .line 550
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isHookInvokeAt(Ljava/util/List;ILjava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;",
            ">;I",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 1235
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 1236
    :cond_0
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isHookMethodInstruction(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isHookMethodInstruction(Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;Ljava/lang/String;)Z
    .locals 3

    .line 1240
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v0

    .line 1241
    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v0, v1, :cond_1

    :cond_0
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v0, :cond_2

    :cond_1
    return v2

    .line 1245
    :cond_2
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    .line 1246
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-nez v0, :cond_3

    return v2

    .line 1247
    :cond_3
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 1248
    const-string v0, "Lcom/mahaan/hook/MahaanHook;"

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    return v2
.end method

.method private static isInternalTargetClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 1

    .line 497
    const-string v0, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Lcom/google/android/gms/auth/api/signin/GoogleSignIn;"

    .line 498
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;"

    .line 499
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    .line 500
    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    .line 501
    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isOverflowError(Ljava/lang/Throwable;)Z
    .locals 2

    :goto_0
    if-eqz p0, :cond_2

    .line 440
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 441
    const-string v1, "out of range"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "6553"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    .line 444
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static isParseResultContractMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 3

    .line 539
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->extractSignInContractCallees(Lcom/android/tools/smali/dexlib2/iface/Method;)Ljava/util/Set;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 540
    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 541
    :cond_0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 542
    iget-object v2, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private static isSignInHubOnCreate(Lcom/android/tools/smali/dexlib2/iface/Method;)Z
    .locals 4

    .line 554
    const-string v0, "Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;"

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const-string v0, "onCreate"

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 555
    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    .line 556
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 557
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Landroid/os/Bundle;"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "V"

    .line 558
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v3

    :cond_1
    :goto_0
    return v1
.end method

.method private static isSkippedClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 1

    .line 485
    const-string v0, "Lcom/mahaan/hook/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Lcom/msmods/hook/"

    .line 486
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Landroidx/"

    .line 487
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 490
    :cond_0
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isInternalTargetClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    return p0

    .line 493
    :cond_1
    const-string p1, "Lcom/google/android/gms/"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isStaticContextToSelf(Lcom/android/tools/smali/dexlib2/iface/Method;Ljava/lang/String;)Z
    .locals 4

    .line 478
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 479
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 480
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "Landroid/content/Context;"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 481
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    return v2

    :cond_0
    return v1
.end method

.method private static isStructuralZbnClass(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Z
    .locals 10

    .line 450
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v0

    .line 451
    const-string v1, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 452
    :cond_0
    const-string v1, "Landroid/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-nez v1, :cond_8

    const-string v1, "Landroidx/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "Ljava/"

    .line 453
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "Lkotlin/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_2

    .line 458
    :cond_1
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getFields()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v4, v3

    move v5, v4

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/smali/dexlib2/iface/Field;

    .line 459
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Field;->getAccessFlags()I

    move-result v7

    and-int/lit8 v7, v7, 0x8

    if-eqz v7, :cond_3

    move v7, v2

    goto :goto_1

    :cond_3
    move v7, v3

    :goto_1
    if-nez v7, :cond_4

    .line 460
    const-string v8, "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;"

    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    move v4, v2

    goto :goto_0

    :cond_4
    if-eqz v7, :cond_2

    .line 462
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Field;->getType()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v5, v2

    goto :goto_0

    :cond_5
    if-eqz v4, :cond_8

    if-nez v5, :cond_6

    goto :goto_2

    .line 469
    :cond_6
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 470
    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isStaticContextToSelf(Lcom/android/tools/smali/dexlib2/iface/Method;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    return v2

    :cond_8
    :goto_2
    return v3
.end method

.method private static isZbnGetInstanceMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 2

    .line 562
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v0

    .line 563
    const-string v1, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {p1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 564
    :cond_0
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isStaticContextToSelf(Lcom/android/tools/smali/dexlib2/iface/Method;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static matchTarget(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)I
    .locals 28

    move-object/from16 v0, p1

    .line 1280
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    .line 1281
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1282
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 1284
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    const-string v5, "getIdToken"

    const-string v6, "readFromContext"

    const-string v7, "getSignedInAccountFromIntent"

    const-string v8, "getLastSignedInAccount"

    const-string v11, "Landroid/content/Intent;"

    const-string v12, "Landroid/content/Context;"

    const-string v13, "Ljava/lang/String;"

    const/4 v15, 0x0

    const/4 v14, 0x1

    if-eqz v4, :cond_13

    .line 1285
    const-string v4, "Lcom/google/android/gms/auth/api/signin/GoogleSignIn;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_0

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_0

    if-ne v3, v14, :cond_0

    const/16 v18, 0x2

    .line 1286
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    return v14

    :cond_0
    const/16 v18, 0x2

    .line 1287
    :cond_1
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const/16 v19, 0x15

    const-string v9, "Lcom/google/android/gms/tasks/Task;"

    if-eqz v10, :cond_3

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    if-ne v3, v14, :cond_3

    .line 1288
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 1289
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v18

    :cond_2
    return v19

    .line 1291
    :cond_3
    const-string v10, "Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v15, "getSignInIntent"

    if-eqz v10, :cond_5

    if-nez v3, :cond_5

    .line 1292
    const-string v10, "silentSignIn"

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v0, 0x16

    return v0

    .line 1293
    :cond_4
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    const/16 v0, 0x17

    return v0

    .line 1295
    :cond_5
    const-string v10, "Lcom/google/android/gms/auth/api/identity/SignInClient;"

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    if-ne v3, v14, :cond_9

    .line 1296
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v10

    const/4 v14, 0x0

    invoke-interface {v10, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1297
    const-string v14, "getSignInCredentialFromIntent"

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    .line 1298
    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    const-string v14, "Lcom/google/android/gms/auth/api/identity/SignInCredential;"

    move-object/from16 v22, v7

    .line 1299
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    const/16 v0, 0x18

    return v0

    :cond_6
    move-object/from16 v22, v7

    .line 1300
    :cond_7
    const-string v7, "beginSignIn"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v7, "Lcom/google/android/gms/auth/api/identity/BeginSignInRequest;"

    .line 1301
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    .line 1302
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const/16 v0, 0x19

    return v0

    .line 1303
    :cond_8
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    const-string v7, "Lcom/google/android/gms/auth/api/identity/GetSignInIntentRequest;"

    .line 1304
    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    .line 1305
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    const/16 v0, 0x1a

    return v0

    :cond_9
    move-object/from16 v22, v7

    .line 1307
    :cond_a
    const-string v7, "Landroidx/credentials/CredentialManager;"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v9, "V"

    if-eqz v7, :cond_b

    const-string v7, "getCredentialAsync"

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    const/4 v7, 0x5

    if-ne v3, v7, :cond_b

    .line 1308
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v7

    const/4 v14, 0x0

    .line 1309
    invoke-interface {v7, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-interface {v10}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    const/4 v10, 0x1

    .line 1310
    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v14, "Landroidx/credentials/GetCredentialRequest;"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    move/from16 v10, v18

    .line 1311
    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v14, "Landroid/os/CancellationSignal;"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    const/4 v10, 0x3

    .line 1312
    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-interface {v14}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v14, "Ljava/util/concurrent/Executor;"

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b

    const/4 v10, 0x4

    .line 1313
    invoke-interface {v7, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v10, "Landroidx/credentials/CredentialManagerCallback;"

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    .line 1314
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    const/16 v0, 0x1b

    return v0

    .line 1318
    :cond_b
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    :cond_c
    const/4 v10, 0x1

    if-ne v3, v10, :cond_d

    .line 1320
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 1321
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    return v19

    .line 1324
    :cond_d
    const-string v4, "Lcom/google/android/gms/auth/api/signin/internal/zbn;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    :cond_e
    const/4 v10, 0x1

    if-ne v3, v10, :cond_f

    .line 1326
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 1327
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    const/16 v0, 0x14

    return v0

    .line 1330
    :cond_f
    const-string v4, "Lsharechat/feature/greedy/MahaanTokenHelper;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    const/4 v10, 0x2

    if-ne v3, v10, :cond_10

    const/16 v17, 0x3

    return v17

    .line 1331
    :cond_10
    const-string v4, "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    if-nez v3, :cond_11

    .line 1332
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    const/16 v16, 0x4

    return v16

    .line 1333
    :cond_11
    const-string v4, "Lcom/google/android/gms/auth/GoogleAuthUtil;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    const-string v4, "getToken"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 1334
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 1335
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v10, 0x3

    if-lt v4, v10, :cond_14

    .line 1336
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    .line 1337
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v10, 0x2

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    const/4 v10, 0x3

    if-ne v3, v10, :cond_12

    const/16 v0, 0xf

    return v0

    :cond_12
    const/4 v4, 0x4

    if-ne v3, v4, :cond_14

    .line 1339
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "Landroid/os/Bundle;"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    const/16 v0, 0x10

    return v0

    :cond_13
    move-object/from16 v22, v7

    .line 1342
    :cond_14
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    const/4 v7, 0x6

    const-string v9, "requestAudioFocus"

    if-eqz v4, :cond_16

    const-string v4, "Landroid/media/AudioManager;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    const/4 v10, 0x3

    if-ne v3, v10, :cond_15

    const/16 v20, 0x5

    return v20

    :cond_15
    const/4 v10, 0x1

    if-ne v3, v10, :cond_16

    .line 1344
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v10, "Landroid/media/AudioFocusRequest;"

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    return v7

    .line 1346
    :cond_16
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    const-string v14, "setSecure"

    move/from16 v19, v7

    const-string v7, "addFlags"

    const/16 v23, 0x7

    const/16 v24, 0x9

    const-string v10, "setFlags"

    if-eqz v4, :cond_1b

    .line 1347
    const-string v4, "Landroid/view/Window;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_17

    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v25

    if-eqz v25, :cond_17

    const/4 v15, 0x2

    const/16 v25, 0x8

    if-ne v3, v15, :cond_18

    return v23

    :cond_17
    const/16 v25, 0x8

    .line 1348
    :cond_18
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1a

    return v25

    :cond_19
    const/4 v4, 0x1

    .line 1349
    :cond_1a
    const-string v15, "Landroid/view/SurfaceView;"

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1c

    invoke-virtual {v14, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1c

    if-ne v3, v4, :cond_1c

    return v24

    :cond_1b
    const/16 v25, 0x8

    .line 1351
    :cond_1c
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    const/16 v15, 0xa

    if-eqz v4, :cond_1d

    const-string v4, "Landroid/provider/Settings$Secure;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    const-string v4, "getString"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1d

    return v15

    .line 1352
    :cond_1d
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    if-eqz v4, :cond_1e

    const-string v4, "Lcom/google/android/gms/ads/identifier/AdvertisingIdClient$Info;"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    const-string v4, "getId"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    if-nez v3, :cond_1e

    .line 1353
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    const/16 v0, 0xe

    return v0

    .line 1354
    :cond_1e
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    move/from16 v26, v15

    const-string v15, "Landroid/content/pm/PackageManager;"

    if-eqz v4, :cond_20

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    .line 1355
    const-string v4, "getInstallerPackageName"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1f

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1f

    const/16 v0, 0xb

    return v0

    .line 1356
    :cond_1f
    const-string v4, "getInstallSourceInfo"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    const/4 v4, 0x1

    if-ne v3, v4, :cond_20

    .line 1357
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    move-object/from16 v27, v14

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    const-string v4, "Landroid/content/pm/InstallSourceInfo;"

    .line 1358
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_21

    const/16 v0, 0x13

    return v0

    :cond_20
    move-object/from16 v27, v14

    .line 1362
    :cond_21
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    if-eqz v4, :cond_23

    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 1363
    const-string v4, "getPackageInfo"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v14, "I"

    if-eqz v4, :cond_22

    const/4 v15, 0x2

    if-ne v3, v15, :cond_22

    .line 1364
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v15, 0x0

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    .line 1365
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v15, 0x1

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_22

    const/16 v0, 0x11

    return v0

    .line 1368
    :cond_22
    const-string v4, "hasSigningCertificate"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    const/4 v4, 0x3

    if-ne v3, v4, :cond_23

    .line 1369
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v15, 0x0

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 1370
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v15, 0x1

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v13, "[B"

    invoke-virtual {v13, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    .line 1371
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v15, 0x2

    invoke-interface {v4, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    const/16 v0, 0x12

    return v0

    .line 1375
    :cond_23
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    const-string v13, "Lcom/msmods/hook/MsTokenHook;"

    if-eqz v4, :cond_28

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 1376
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    const/4 v4, 0x1

    if-ne v3, v4, :cond_24

    .line 1377
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v8

    const/4 v14, 0x0

    invoke-interface {v8, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-interface {v8}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_24

    return v4

    :cond_24
    :goto_0
    move-object/from16 v8, v22

    goto :goto_1

    :cond_25
    const/4 v4, 0x1

    goto :goto_0

    .line 1378
    :goto_1
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_26

    if-ne v3, v4, :cond_26

    .line 1379
    invoke-interface/range {p0 .. p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v4

    const/4 v14, 0x0

    invoke-interface {v4, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_26

    const/4 v15, 0x2

    return v15

    :cond_26
    const/4 v15, 0x2

    .line 1380
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_27

    if-ne v3, v15, :cond_27

    const/16 v17, 0x3

    return v17

    .line 1381
    :cond_27
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_28

    const/4 v4, 0x1

    if-ne v3, v4, :cond_28

    const/4 v4, 0x4

    return v4

    :cond_28
    const/4 v4, 0x4

    .line 1383
    iget-boolean v5, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    if-eqz v5, :cond_2a

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2a

    invoke-virtual {v9, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2a

    if-ne v3, v4, :cond_29

    const/16 v20, 0x5

    return v20

    :cond_29
    const/4 v15, 0x2

    if-ne v3, v15, :cond_2a

    return v19

    .line 1387
    :cond_2a
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    if-eqz v4, :cond_2d

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 1388
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    const/4 v10, 0x3

    if-ne v3, v10, :cond_2b

    return v23

    .line 1389
    :cond_2b
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v15, 0x2

    if-eqz v4, :cond_2c

    if-ne v3, v15, :cond_2c

    return v25

    :cond_2c
    move-object/from16 v4, v27

    .line 1390
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    if-ne v3, v15, :cond_2d

    return v24

    .line 1392
    :cond_2d
    iget-boolean v4, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    if-eqz v4, :cond_2e

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const-string v4, "getSecureString"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v15, 0x2

    if-ne v3, v15, :cond_2e

    return v26

    .line 1393
    :cond_2e
    iget-boolean v0, v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    if-eqz v0, :cond_30

    const-string v0, "Lcom/google/android/gms/ads/MobileAds;"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "initialize"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2f

    const/16 v0, 0xc

    return v0

    :cond_2f
    const/4 v15, 0x2

    if-ne v3, v15, :cond_30

    const/16 v0, 0xd

    return v0

    :cond_30
    const/16 v21, 0x0

    return v21
.end method

.method public static needsInspect([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z
    .locals 3

    .line 259
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 260
    :cond_0
    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_HOOK_CLASS:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_HOOK_LATEST:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_1

    return v2

    .line 263
    :cond_1
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MAHAAN:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_SIGNIN:[B

    .line 264
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_SIGNIN_CLIENT:[B

    .line 265
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_SIGNIN_HUB:[B

    .line 266
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_ZBN:[B

    .line 267
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_ACCOUNT:[B

    .line 268
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GMS_AUTH_UTIL:[B

    .line 269
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_ONETAP_CLIENT:[B

    .line 270
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_CREDENTIAL_MGR:[B

    .line 271
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_EXTRA_SIGNIN_ACCT:[B

    .line 272
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MS_HOOK_CLASS:[B

    .line 273
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_2

    .line 274
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasAnyDiscoveredType([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    return v2

    .line 277
    :cond_3
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofAndroidId:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_SECURE:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_STRING:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_6

    :cond_4
    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_GAID_INFO:[B

    .line 278
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_ID:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_6

    :cond_5
    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MS_HOOK_CLASS:[B

    .line 279
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    return v2

    .line 282
    :cond_7
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    if-eqz v0, :cond_9

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_REQ_AUDIO:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_AUDIO:[B

    .line 283
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_8

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MS_HOOK_CLASS:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_9

    :cond_8
    return v2

    .line 286
    :cond_9
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    if-eqz v0, :cond_e

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_WINDOW:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_a

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MS_HOOK_CLASS:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_SET_FLAGS:[B

    .line 287
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_d

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_ADD_FLAGS:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_d

    :cond_b
    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_SURFACE:[B

    .line 288
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_c

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_MS_HOOK_CLASS:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_c
    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_SET_SECURE:[B

    .line 289
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_e

    :cond_d
    return v2

    .line 292
    :cond_e
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_ADS:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_INITIALIZE:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_f

    return v2

    .line 295
    :cond_f
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    if-eqz v0, :cond_11

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_PM:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_11

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_INSTALLER:[B

    .line 296
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_10

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_INSTALL_SRC:[B

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_10
    return v2

    .line 299
    :cond_11
    iget-boolean p1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    if-eqz p1, :cond_13

    sget-object p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_PM:[B

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result p1

    if-eqz p1, :cond_13

    sget-object p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_GET_PKG_INFO:[B

    .line 300
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result p1

    if-nez p1, :cond_12

    sget-object p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_M_HAS_SIG_CERT:[B

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result p0

    if-eqz p0, :cond_13

    :cond_12
    return v2

    :cond_13
    return v1
.end method

.method public static patchDex([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;
    .locals 3

    # Premium auto-inject: when a valid key is active, every clone patch
    # automatically gets Dialogue Killer + Protection Compatibility. When the
    # app is locked these premium modules stay off.
    if-eqz p1, :cond_done

    invoke-static {}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isPremiumActive()Z

    move-result v0

    if-eqz v0, :cond_locked

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->dialogKiller:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->protectionBypass:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    goto :cond_done

    :cond_locked
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->dialogKiller:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->protectionBypass:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofSignature:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->spoofInstaller:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableFlagSecure:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAds:Z

    iput-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->disableAudioFocus:Z

    :cond_done
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->patchDexOriginal([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lcom/mahaan/tokensupport/patcher/DialogKillerPatcher;->apply([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object v2

    return-object v2
.end method

.method public static patchDexOriginal([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 360
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->needsInspect([BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 361
    new-instance p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-direct {p1, p0, v1, v1, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V

    return-object p1

    .line 364
    :cond_0
    new-instance v2, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-static {}, Lcom/android/tools/smali/dexlib2/Opcodes;->getDefault()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v0

    invoke-direct {v2, v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;[B)V

    .line 366
    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->skipDiscoveryScan:Z

    if-nez v0, :cond_8

    .line 367
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getClasses()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 368
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getType()Ljava/lang/String;

    move-result-object v4

    .line 369
    const-string v5, "Lcom/mahaan/hook/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string v5, "Lcom/msmods/hook/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    .line 372
    :cond_2
    invoke-static {v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isStructuralZbnClass(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 373
    iget-object v5, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredZbnClasses:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 375
    :cond_3
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 376
    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->findTasksForResultRef(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 377
    iget-object v6, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->discoveredSignInClasses:Ljava/util/Set;

    invoke-interface {v6, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 379
    :cond_5
    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->extractSignInContractCallees(Lcom/android/tools/smali/dexlib2/iface/Method;)Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 380
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    .line 381
    iget-object v6, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Set;

    if-nez v6, :cond_6

    .line 383
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 384
    iget-object v7, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->contractCandidateCallees:Ljava/util/Map;

    invoke-interface {v7, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    :cond_6
    invoke-interface {v6, v5}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 390
    :cond_7
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->finalizeContracts()V

    .line 393
    :cond_8
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v10

    const v11, 0xfffe

    const/4 v12, 0x1

    if-gt v10, v11, :cond_9

    move v5, v12

    goto :goto_2

    :cond_9
    move v5, v1

    :goto_2
    if-gt v10, v11, :cond_a

    move v7, v12

    goto :goto_3

    :cond_a
    move v7, v1

    :goto_3
    const v0, 0xfffd

    if-gt v10, v0, :cond_b

    move v8, v12

    goto :goto_4

    :cond_b
    move v8, v1

    .line 397
    :goto_4
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->anyEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_HOOK_CLASS:[B

    .line 398
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-eqz v0, :cond_c

    sget-object v0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->B_HOOK_LATEST:[B

    .line 399
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->hasDexString([B[B)Z

    move-result v0

    if-nez v0, :cond_c

    move v9, v12

    goto :goto_5

    :cond_c
    move v9, v1

    :goto_5
    move v6, v5

    move-object v3, p0

    move-object v4, p1

    .line 402
    :try_start_0
    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->applyRewrite(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;[BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    .line 404
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isOverflowError(Ljava/lang/Throwable;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-boolean p1, v4, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz p1, :cond_f

    .line 405
    invoke-static {v4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->cloneTokenOnly(Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    move-result-object v4

    const/high16 p0, 0x10000

    if-ge v10, p0, :cond_e

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 408
    :try_start_1
    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->applyRewrite(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;[BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    if-gt v10, v11, :cond_d

    move v8, v12

    goto :goto_6

    :cond_d
    move v8, v1

    :goto_6
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 412
    :try_start_2
    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->applyRewrite(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;[BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_2
    :cond_e
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 417
    :try_start_3
    invoke-static/range {v2 .. v9}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->applyRewrite(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;[BLcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    return-object p0

    .line 420
    :catchall_3
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-direct {p0, v3, v1, v1, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V

    return-object p0

    .line 422
    :cond_f
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isOverflowError(Ljava/lang/Throwable;)Z

    move-result p1

    if-eqz p1, :cond_10

    .line 423
    new-instance p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;

    invoke-direct {p0, v3, v1, v1, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;-><init>([BZII)V

    return-object p0

    .line 425
    :cond_10
    instance-of p1, p0, Ljava/io/IOException;

    if-eqz p1, :cond_11

    move-object v0, p0

    check-cast v0, Ljava/io/IOException;

    goto :goto_7

    :cond_11
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    :goto_7
    throw v0
.end method

.method private static readLeInt([BI)I
    .locals 2

    .line 1437
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;
    .locals 9

    .line 1252
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/ImmutableMethod;

    .line 1253
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v1

    .line 1254
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1255
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getParameters()Ljava/util/List;

    move-result-object v3

    .line 1256
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v4

    .line 1257
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAccessFlags()I

    move-result v5

    .line 1258
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getAnnotations()Ljava/util/Set;

    move-result-object v6

    .line 1259
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getHiddenApiRestrictions()Ljava/util/Set;

    move-result-object v7

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, Lcom/android/tools/smali/dexlib2/immutable/ImmutableMethod;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    return-object v0
.end method

.method private static ref(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;"
        }
    .end annotation

    .line 1401
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;

    const-string v1, "Lcom/mahaan/hook/MahaanHook;"

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    return-object v0
.end method

.method private static replace35c(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;ILcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;ILcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V
    .locals 11

    const/4 v0, 0x0

    if-lez p3, :cond_0

    .line 1265
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v1

    move v5, v1

    goto :goto_0

    :cond_0
    move v5, v0

    :goto_0
    const/4 v1, 0x1

    if-le p3, v1, :cond_1

    .line 1266
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterD()I

    move-result v1

    move v6, v1

    goto :goto_1

    :cond_1
    move v6, v0

    :goto_1
    const/4 v1, 0x2

    if-le p3, v1, :cond_2

    .line 1267
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterE()I

    move-result v1

    move v7, v1

    goto :goto_2

    :cond_2
    move v7, v0

    :goto_2
    const/4 v1, 0x3

    if-le p3, v1, :cond_3

    .line 1268
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterF()I

    move-result v1

    move v8, v1

    goto :goto_3

    :cond_3
    move v8, v0

    :goto_3
    const/4 v1, 0x4

    if-le p3, v1, :cond_4

    .line 1269
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterG()I

    move-result v0

    :cond_4
    move v9, v0

    .line 1270
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    move v4, p3

    move-object v10, p4

    invoke-direct/range {v2 .. v10}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {p0, p1, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void
.end method

.method private static replace3rc(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;ILcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;ILcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V
    .locals 2

    .line 1275
    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    .line 1276
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result p2

    invoke-direct {v0, v1, p2, p3, p4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    .line 1275
    invoke-virtual {p0, p1, v0}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    return-void
.end method

.method private static rewriteMethodGroup(Ljava/lang/Iterable;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;",
            "Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Method;",
            ">;"
        }
    .end annotation

    .line 935
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 936
    invoke-static {v4, p1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rewriteSingleMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v5

    if-eq v5, v4, :cond_1

    if-nez v1, :cond_1

    .line 938
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 940
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v6, v2

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/Method;

    if-lt v6, v3, :cond_0

    goto :goto_2

    .line 942
    :cond_0
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    if-eqz v1, :cond_2

    .line 947
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method private static rewriteSingleMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;)Lcom/android/tools/smali/dexlib2/iface/Method;
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 955
    iget-object v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->opts:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    .line 956
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v3

    .line 957
    invoke-static {v3, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isSkippedClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_1f

    .line 960
    :cond_0
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v4

    if-nez v4, :cond_1

    goto/16 :goto_1f

    .line 963
    :cond_1
    invoke-static {v3, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isInternalTargetClass(Ljava/lang/String;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v3

    const-string v5, "getAccountFromIntent"

    const-string v6, "injectZbn"

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v10, 0x2

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v3, :cond_b

    .line 964
    iget-boolean v3, v2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v3, :cond_4

    iget-boolean v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowHubHook:Z

    if-eqz v3, :cond_4

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isSignInHubOnCreate(Lcom/android/tools/smali/dexlib2/iface/Method;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 965
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v3

    if-lt v3, v9, :cond_4

    const-string v3, "tryFinishSignInHub"

    .line 966
    invoke-static {v4, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->callsMahaanMethod(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 967
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 968
    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v13

    .line 969
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    if-lt v14, v10, :cond_4

    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    invoke-virtual {v14}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v14

    sget-object v15, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_SUPER:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v14, v15, :cond_2

    .line 970
    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    invoke-virtual {v13}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v13

    sget-object v14, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_SUPER_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v13, v14, :cond_4

    .line 971
    :cond_2
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v2

    sub-int/2addr v2, v10

    .line 972
    invoke-virtual {v3, v12}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabelForIndex(I)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v4

    .line 973
    new-instance v5, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v7, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refTryFinishHub:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v5, v6, v2, v12, v7}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v3, v12, v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 975
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v2, v5, v11}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    invoke-virtual {v3, v10, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 976
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->IF_EQZ:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v2, v5, v11, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/builder/Label;)V

    invoke-virtual {v3, v9, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 977
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;

    sget-object v4, Lcom/android/tools/smali/dexlib2/Opcode;->RETURN_VOID:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v2, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction10x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    invoke-virtual {v3, v8, v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 978
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 979
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v2, v12

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 980
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v2, :cond_3

    iget-object v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refTryFinishHub:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 981
    :cond_3
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    return-object v0

    .line 984
    :cond_4
    iget-boolean v3, v2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v3, :cond_9

    iget-boolean v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowZbnInternal:Z

    if-eqz v3, :cond_9

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isZbnGetInstanceMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 985
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 987
    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v13

    move v14, v11

    move v15, v14

    .line 988
    :goto_0
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v7

    if-ge v14, v7, :cond_7

    .line 989
    invoke-interface {v13, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 990
    invoke-virtual {v7}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v8

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->RETURN_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v8, v9, :cond_6

    if-lez v14, :cond_5

    add-int/lit8 v8, v14, -0x1

    .line 991
    invoke-static {v13, v8, v6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isHookInvokeAt(Ljava/util/List;ILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto :goto_1

    .line 994
    :cond_5
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v7

    .line 995
    new-instance v8, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v15, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v11, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInjectZbn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v8, v15, v7, v12, v11}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v3, v14, v8}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v14, v14, 0x1

    .line 997
    new-instance v8, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    invoke-direct {v8, v9, v7}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    invoke-virtual {v3, v14, v8}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    move v15, v12

    :cond_6
    :goto_1
    add-int/2addr v14, v12

    const/4 v8, 0x4

    const/4 v9, 0x3

    const/4 v11, 0x0

    goto :goto_0

    :cond_7
    if-eqz v15, :cond_9

    .line 1003
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1004
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v2, v12

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1005
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v2, :cond_8

    iget-object v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInjectZbn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1006
    :cond_8
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    return-object v0

    .line 1009
    :cond_9
    iget-boolean v2, v2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v2, :cond_31

    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowSignInInternal:Z

    if-eqz v2, :cond_31

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v2

    if-lt v2, v10, :cond_31

    .line 1010
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->callsMahaanMethod(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_31

    .line 1011
    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->findTasksForResultRef(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object v26

    if-eqz v26, :cond_31

    .line 1013
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v2, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 1014
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v3

    sub-int/2addr v3, v12

    const/4 v4, 0x0

    .line 1015
    invoke-virtual {v2, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabelForIndex(I)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v5

    .line 1016
    new-instance v6, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetAcctFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v6, v7, v3, v12, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v4, v6}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1018
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v6, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    invoke-virtual {v2, v12, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1019
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->IF_EQZ:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v7, v4, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/builder/Label;)V

    invoke-virtual {v2, v10, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1020
    new-instance v18, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    sget-object v19, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-direct/range {v18 .. v26}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    move-object/from16 v4, v18

    move-object/from16 v3, v26

    const/4 v5, 0x3

    invoke-virtual {v2, v5, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1022
    new-instance v4, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    const/4 v5, 0x0

    invoke-direct {v4, v6, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    const/4 v6, 0x4

    invoke-virtual {v2, v6, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1023
    new-instance v4, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->RETURN_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v4, v6, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    const/4 v5, 0x5

    invoke-virtual {v2, v5, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1024
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1025
    iget v4, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v4, v12

    iput v4, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1026
    iget-boolean v4, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v4, :cond_a

    .line 1027
    iget-object v4, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetAcctFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1028
    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1030
    :cond_a
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    return-object v0

    .line 1036
    :cond_b
    iget-boolean v3, v2, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;->patchToken:Z

    if-eqz v3, :cond_13

    iget-boolean v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowContractHook:Z

    if-eqz v3, :cond_13

    .line 1037
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isParseResultContractMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 1038
    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->callsMahaanMethod(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto/16 :goto_1f

    .line 1041
    :cond_c
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v2, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 1042
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getRegisterCount()I

    move-result v3

    sub-int/2addr v3, v12

    const/4 v5, 0x0

    .line 1043
    invoke-virtual {v2, v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->newLabelForIndex(I)Lcom/android/tools/smali/dexlib2/builder/Label;

    move-result-object v4

    .line 1044
    new-instance v6, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetAcctFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v6, v7, v3, v12, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v5, v6}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1046
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v6, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    invoke-virtual {v2, v12, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1047
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->IF_EQZ:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v6, v5, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction21t;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/builder/Label;)V

    invoke-virtual {v2, v10, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1048
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    sget-object v4, Lcom/android/tools/smali/dexlib2/Opcode;->RETURN_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {v3, v4, v5}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    const/4 v5, 0x3

    invoke-virtual {v2, v5, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1049
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1050
    iget v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v3, v12

    iput v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1051
    iget-boolean v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v3, :cond_d

    iget-object v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetAcctFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1052
    :cond_d
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    return-object v0

    :cond_e
    const/4 v5, 0x0

    .line 1054
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isCreateIntentContractMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)Z

    move-result v3

    if-eqz v3, :cond_14

    .line 1055
    new-instance v2, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v2, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 1056
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v3

    move v11, v5

    .line 1058
    :goto_2
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    if-ge v11, v4, :cond_11

    .line 1059
    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 1060
    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v6

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->RETURN_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v6, v7, :cond_10

    if-lez v11, :cond_f

    add-int/lit8 v6, v11, -0x1

    .line 1061
    const-string v8, "rewriteNoImplIfReady"

    invoke-static {v3, v6, v8}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isHookInvokeAt(Ljava/util/List;ILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f

    goto :goto_3

    .line 1064
    :cond_f
    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v4

    .line 1065
    new-instance v5, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refRewriteNoImpl:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v5, v6, v4, v12, v8}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v2, v11, v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v11, v11, 0x1

    .line 1067
    new-instance v5, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;

    invoke-direct {v5, v7, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction11x;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;I)V

    invoke-virtual {v2, v11, v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    move v5, v12

    :cond_10
    :goto_3
    add-int/2addr v11, v12

    goto :goto_2

    :cond_11
    if-eqz v5, :cond_31

    .line 1073
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1074
    iget v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v3, v12

    iput v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1075
    iget-boolean v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v3, :cond_12

    iget-object v3, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refRewriteNoImpl:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1076
    :cond_12
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    return-object v0

    :cond_13
    const/4 v5, 0x0

    .line 1083
    :cond_14
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_31

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 1084
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v8

    iget v8, v8, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_30

    instance-of v8, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v8, :cond_30

    .line 1085
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v7

    .line 1086
    instance-of v8, v7, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v8, :cond_30

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-static {v7, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->matchTarget(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)I

    move-result v7

    if-eqz v7, :cond_30

    .line 1094
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    invoke-direct {v3, v4}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;-><init>(Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    .line 1095
    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v4

    move v7, v5

    move v8, v7

    .line 1097
    :goto_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_2f

    .line 1098
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    .line 1099
    invoke-virtual {v9}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v11

    iget v11, v11, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    const/4 v13, 0x3

    if-ne v11, v13, :cond_15

    instance-of v11, v9, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-nez v11, :cond_16

    :cond_15
    :goto_6
    move/from16 v18, v12

    goto/16 :goto_8

    .line 1100
    :cond_16
    move-object v11, v9

    check-cast v11, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v11}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v11

    .line 1101
    instance-of v14, v11, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-nez v14, :cond_17

    goto :goto_6

    .line 1102
    :cond_17
    check-cast v11, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 1103
    invoke-static {v11, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->matchTarget(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;)I

    move-result v14

    if-nez v14, :cond_18

    goto :goto_6

    .line 1106
    :cond_18
    invoke-virtual {v9}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v15

    const/16 v5, 0x14

    if-ne v14, v5, :cond_1d

    .line 1109
    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v15, v5, :cond_19

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v5, :cond_15

    :cond_19
    add-int/lit8 v5, v7, 0x1

    .line 1110
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-ge v5, v9, :cond_15

    .line 1111
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;

    invoke-virtual {v9}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v9

    sget-object v11, Lcom/android/tools/smali/dexlib2/Opcode;->MOVE_RESULT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v9, v11, :cond_15

    add-int/lit8 v9, v7, 0x2

    .line 1112
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    if-ge v9, v11, :cond_1a

    invoke-static {v4, v9, v6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isHookInvokeAt(Ljava/util/List;ILjava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1a

    goto :goto_6

    .line 1115
    :cond_1a
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;

    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v5

    .line 1116
    new-instance v7, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v8, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v11, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInjectZbn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v7, v8, v5, v12, v11}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v3, v9, v7}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1119
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1121
    iget v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v5, v12

    iput v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1122
    iget-boolean v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v5, :cond_1b

    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v7, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInjectZbn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v5, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1b
    move v7, v9

    :cond_1c
    :goto_7
    move v8, v12

    move/from16 v18, v8

    :goto_8
    const/4 v5, 0x4

    const/4 v10, 0x5

    goto/16 :goto_1e

    :cond_1d
    const/16 v10, 0x15

    if-ne v14, v10, :cond_20

    if-lez v7, :cond_1e

    add-int/lit8 v5, v7, -0x1

    .line 1128
    const-string v10, "prepareSignInIntent"

    invoke-static {v4, v5, v10}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->isHookInvokeAt(Ljava/util/List;ILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1e

    goto/16 :goto_6

    .line 1131
    :cond_1e
    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v5, :cond_1f

    .line 1132
    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    .line 1133
    invoke-interface {v9}, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;->getRegisterC()I

    move-result v19

    .line 1134
    new-instance v16, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v18, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v17, v5

    move-object/from16 v24, v11

    invoke-direct/range {v16 .. v24}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction35c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IIIIIILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    move-object/from16 v8, v16

    move/from16 v5, v19

    .line 1136
    new-instance v9, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object v11, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPrepareIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v9, v10, v5, v12, v11}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v3, v7, v9}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v7, v7, 0x1

    .line 1138
    invoke-virtual {v3, v7, v8}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1140
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1142
    iget v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v5, v12

    iput v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1143
    iget-boolean v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v5, :cond_1c

    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPrepareIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 1144
    :cond_1f
    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v5, :cond_15

    .line 1145
    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    .line 1146
    invoke-interface {v9}, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;->getStartRegister()I

    move-result v8

    .line 1147
    new-instance v9, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    invoke-direct {v9, v5, v8, v12, v11}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    .line 1149
    new-instance v10, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;

    iget-object v11, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPrepareIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-direct {v10, v5, v8, v12, v11}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction3rc;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;IILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    invoke-virtual {v3, v7, v10}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    add-int/lit8 v7, v7, 0x1

    .line 1151
    invoke-virtual {v3, v7, v9}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->addInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    .line 1153
    iput-boolean v12, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1155
    iget v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/2addr v5, v12

    iput v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 1156
    iget-boolean v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v5, :cond_1c

    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    iget-object v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPrepareIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v5, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_7

    :cond_20
    packed-switch v14, :pswitch_data_0

    :pswitch_0
    const/4 v10, 0x0

    move-object v5, v10

    const/4 v10, 0x0

    const/4 v13, 0x0

    goto/16 :goto_12

    .line 1189
    :pswitch_1
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refCredAsync:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    const/16 v16, 0x6

    move-object v5, v10

    move/from16 v13, v16

    :goto_9
    const/4 v10, 0x0

    goto/16 :goto_12

    .line 1188
    :pswitch_2
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refOneTapIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    :goto_a
    move-object v5, v10

    const/4 v10, 0x0

    :goto_b
    const/4 v13, 0x2

    goto/16 :goto_12

    .line 1187
    :pswitch_3
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refOneTapBegin:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1186
    :pswitch_4
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refOneTapCred:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1185
    :pswitch_5
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetSignInIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    :goto_c
    move-object v5, v10

    move v13, v12

    goto :goto_9

    .line 1184
    :pswitch_6
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSilentSignIn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_c

    .line 1183
    :pswitch_7
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInstallSourceInfo:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1182
    :pswitch_8
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refHasSigCert:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    :goto_d
    move-object v5, v10

    const/4 v10, 0x0

    :goto_e
    const/4 v13, 0x4

    goto :goto_12

    .line 1181
    :pswitch_9
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPkgInfo:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    :goto_f
    move-object v5, v10

    goto :goto_9

    .line 1180
    :pswitch_a
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAuthToken4:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-object v5, v10

    move v10, v12

    goto :goto_e

    .line 1179
    :pswitch_b
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAuthToken3:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-object v5, v10

    move v10, v12

    goto :goto_12

    .line 1178
    :pswitch_c
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGaid:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_c

    .line 1177
    :pswitch_d
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refNoopAds2:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    :goto_10
    move-object v5, v10

    move v10, v12

    goto :goto_b

    .line 1176
    :pswitch_e
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refNoopAds1:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    :goto_11
    move-object v5, v10

    move v10, v12

    move v13, v10

    goto :goto_12

    .line 1175
    :pswitch_f
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInstaller:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1174
    :pswitch_10
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSecureStr:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_10

    .line 1173
    :pswitch_11
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSetSecure:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1172
    :pswitch_12
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAddFlags:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1171
    :pswitch_13
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSetFlags:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_f

    .line 1170
    :pswitch_14
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAudioReq:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_a

    .line 1169
    :pswitch_15
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAudioLegacy:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_d

    .line 1168
    :pswitch_16
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetIdToken:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_c

    .line 1167
    :pswitch_17
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refReadFromCtx:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_10

    .line 1166
    :pswitch_18
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_11

    .line 1165
    :pswitch_19
    iget-object v10, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetLastAcct:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    goto :goto_11

    :goto_12
    if-nez v5, :cond_21

    goto/16 :goto_6

    :cond_21
    if-nez v10, :cond_23

    .line 1193
    const-string v10, "Lcom/msmods/hook/MsTokenHook;"

    invoke-interface {v11}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getDefiningClass()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_22

    goto :goto_13

    :cond_22
    const/4 v10, 0x0

    goto :goto_14

    :cond_23
    :goto_13
    const/4 v10, 0x1

    :goto_14
    if-eqz v10, :cond_26

    .line 1196
    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v10, :cond_24

    const/4 v10, 0x5

    if-gt v13, v10, :cond_24

    .line 1197
    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    invoke-static {v3, v7, v9, v13, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->replace35c(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;ILcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;ILcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    :goto_15
    const/4 v8, 0x1

    const/4 v10, 0x5

    goto :goto_1b

    .line 1199
    :cond_24
    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_STATIC_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v10, :cond_25

    .line 1200
    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    invoke-static {v3, v7, v9, v13, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->replace3rc(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;ILcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;ILcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    goto :goto_15

    :cond_25
    const/4 v10, 0x5

    goto :goto_19

    .line 1204
    :cond_26
    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v15, v10, :cond_27

    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_INTERFACE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v10, :cond_28

    :cond_27
    const/4 v10, 0x5

    goto :goto_16

    :cond_28
    const/4 v10, 0x5

    goto :goto_18

    :goto_16
    if-gt v13, v10, :cond_29

    .line 1205
    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;

    invoke-static {v3, v7, v9, v13, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->replace35c(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;ILcom/android/tools/smali/dexlib2/iface/instruction/FiveRegisterInstruction;ILcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    :goto_17
    const/4 v8, 0x1

    goto :goto_1b

    .line 1207
    :cond_29
    :goto_18
    sget-object v12, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_VIRTUAL_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eq v15, v12, :cond_2b

    sget-object v12, Lcom/android/tools/smali/dexlib2/Opcode;->INVOKE_INTERFACE_RANGE:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v12, :cond_2a

    goto :goto_1a

    :cond_2a
    :goto_19
    const/4 v5, 0x4

    const/16 v18, 0x1

    goto :goto_1e

    .line 1208
    :cond_2b
    :goto_1a
    check-cast v9, Lcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;

    invoke-static {v3, v7, v9, v13, v5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->replace3rc(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;ILcom/android/tools/smali/dexlib2/iface/instruction/RegisterRangeInstruction;ILcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    goto :goto_17

    .line 1213
    :goto_1b
    iput-boolean v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 1215
    iget-boolean v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    if-eqz v8, :cond_2c

    .line 1216
    iget-object v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {v8, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1217
    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->candidateDroppableOldRefs:Ljava/util/Set;

    invoke-interface {v5, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2c
    const/4 v5, 0x4

    if-le v14, v5, :cond_2d

    const/16 v8, 0xf

    if-eq v14, v8, :cond_2d

    const/16 v8, 0x10

    if-eq v14, v8, :cond_2d

    const/16 v8, 0x14

    if-lt v14, v8, :cond_2e

    :cond_2d
    const/16 v18, 0x1

    goto :goto_1c

    .line 1220
    :cond_2e
    iget v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->otherHooks:I

    const/16 v18, 0x1

    add-int/lit8 v8, v8, 0x1

    iput v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->otherHooks:I

    goto :goto_1d

    .line 1219
    :goto_1c
    iget v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    add-int/lit8 v8, v8, 0x1

    iput v8, v1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    :goto_1d
    move/from16 v8, v18

    :goto_1e
    add-int/lit8 v7, v7, 0x1

    move/from16 v12, v18

    const/4 v5, 0x0

    const/4 v10, 0x2

    goto/16 :goto_5

    :cond_2f
    if-eqz v8, :cond_31

    .line 1224
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->rebuildMethod(Lcom/android/tools/smali/dexlib2/iface/Method;Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)Lcom/android/tools/smali/dexlib2/iface/Method;

    move-result-object v0

    return-object v0

    :cond_30
    move/from16 v18, v12

    const/4 v5, 0x4

    const/4 v10, 0x5

    move/from16 v12, v18

    const/4 v5, 0x0

    const/4 v10, 0x2

    goto/16 :goto_4

    :cond_31
    :goto_1f
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static willMethodRefsFit(Ljava/util/Set;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;I)Z
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ">;",
            "Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;",
            "I)Z"
        }
    .end annotation

    .line 890
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 891
    iget-object v1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getMethodSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 892
    iget-object v3, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 893
    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 896
    :cond_1
    iget-object v1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 897
    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/high16 v0, 0x10000

    sub-int v1, v0, p2

    const/4 v4, 0x1

    if-gt v3, v1, :cond_4

    return v4

    .line 903
    :cond_4
    iget-object v1, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->candidateDroppableOldRefs:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    return v2

    .line 905
    :cond_5
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 906
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 907
    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getMethods()Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_7
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/smali/dexlib2/iface/Method;

    .line 908
    new-instance v7, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;

    .line 909
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Method;->getDefiningClass()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Method;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object v10

    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Method;->getReturnType()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v7, v8, v9, v10, v11}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Iterable;Ljava/lang/String;)V

    .line 910
    iget-object v8, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->candidateDroppableOldRefs:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 911
    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 913
    :cond_8
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/Method;->getImplementation()Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;

    move-result-object v6

    if-nez v6, :cond_9

    goto :goto_2

    .line 915
    :cond_9
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;->getInstructions()Ljava/lang/Iterable;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_a
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 916
    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v8

    iget v8, v8, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    const/4 v9, 0x3

    if-ne v8, v9, :cond_a

    instance-of v8, v7, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    if-eqz v8, :cond_a

    .line 917
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    invoke-interface {v7}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v7

    .line 918
    instance-of v8, v7, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v8, :cond_a

    iget-object v8, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->candidateDroppableOldRefs:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    .line 919
    check-cast v7, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 926
    :cond_b
    iget-object p0, p1, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->candidateDroppableOldRefs:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p1, v2

    :cond_c
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 927
    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    :cond_d
    sub-int/2addr p2, p1

    add-int/2addr p2, v3

    if-gt p2, v0, :cond_e

    return v4

    :cond_e
    return v2
.end method
