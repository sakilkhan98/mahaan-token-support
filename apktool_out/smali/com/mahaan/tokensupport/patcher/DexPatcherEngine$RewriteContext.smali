.class final Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RewriteContext"
.end annotation


# instance fields
.field final addedRefs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            ">;"
        }
    .end annotation
.end field

.field final allowContractHook:Z

.field final allowHubHook:Z

.field final allowSignInInternal:Z

.field final allowZbnInternal:Z

.field final candidateDroppableOldRefs:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            ">;"
        }
    .end annotation
.end field

.field final dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

.field final opts:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

.field otherHooks:I

.field final refAddFlags:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refAudioLegacy:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refAudioReq:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refAuthToken3:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refAuthToken4:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refCredAsync:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refGaid:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refGetAcctFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refGetIdToken:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refGetLastAcct:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refGetSignInIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refHasSigCert:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refInjectZbn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refInstallSourceInfo:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refInstaller:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refNoopAds1:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refNoopAds2:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refOneTapBegin:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refOneTapCred:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refOneTapIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refPkgInfo:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refPrepareIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refReadFromCtx:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refRewriteNoImpl:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refSecureStr:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refSetFlags:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refSetSecure:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refSilentSignIn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field final refTryFinishHub:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

.field tokenHooks:I

.field touched:Z

.field final trackCapacity:Z


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;ZZZZZ)V
    .locals 8

    .line 765
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 752
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->addedRefs:Ljava/util/Set;

    .line 753
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->candidateDroppableOldRefs:Ljava/util/Set;

    const/4 v0, 0x0

    .line 754
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->tokenHooks:I

    .line 755
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->otherHooks:I

    .line 756
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->touched:Z

    .line 766
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 767
    iput-boolean p7, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->trackCapacity:Z

    .line 768
    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->opts:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions;

    .line 769
    iput-boolean p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowZbnInternal:Z

    .line 770
    iput-boolean p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowSignInInternal:Z

    .line 771
    iput-boolean p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowHubHook:Z

    .line 772
    iput-boolean p6, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->allowContractHook:Z

    .line 774
    const-string p1, "Landroid/content/Context;"

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 773
    const-string p3, "getLastSignedInAccount"

    const-string p4, "Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;"

    invoke-static {p3, p2, p4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p2

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetLastAcct:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 776
    const-string p2, "Landroid/content/Intent;"

    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 775
    const-string p5, "getSignedInAccountFromIntent"

    const-string p6, "Lcom/google/android/gms/tasks/Task;"

    invoke-static {p5, p3, p6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p3

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 778
    invoke-static {p4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 777
    const-string p5, "getIdToken"

    const-string p7, "Ljava/lang/String;"

    invoke-static {p5, p3, p7}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p3

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetIdToken:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 779
    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p3

    .line 780
    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    const-string p5, "[Ljava/lang/String;"

    .line 779
    const-string v0, "readFromContext"

    invoke-static {v0, p3, p5}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p3

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refReadFromCtx:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 782
    const-string p3, "Ljava/lang/Object;"

    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 781
    const-string v0, "injectZbn"

    const-string v1, "V"

    invoke-static {v0, p5, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInjectZbn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 783
    const-string p5, "getAccountFromIntent"

    .line 784
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 783
    invoke-static {p5, v0, p4}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetAcctFromIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 785
    const-string p4, "prepareSignInIntent"

    .line 786
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 785
    invoke-static {p4, p5, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPrepareIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 787
    const-string p4, "Landroid/app/Activity;"

    .line 788
    invoke-static {p4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    .line 787
    const-string p5, "tryFinishSignInHub"

    const-string v0, "Z"

    invoke-static {p5, p4, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refTryFinishHub:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 789
    const-string p4, "rewriteNoImplIfReady"

    .line 790
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 789
    invoke-static {p4, p5, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refRewriteNoImpl:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 791
    const-string p4, "Landroid/media/AudioManager;"

    const-string p5, "Landroid/media/AudioManager$OnAudioFocusChangeListener;"

    const-string v2, "I"

    filled-new-array {p4, p5, v2, v2}, [Ljava/lang/String;

    move-result-object p5

    .line 792
    invoke-static {p5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 791
    const-string v3, "requestAudioFocus"

    invoke-static {v3, p5, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAudioLegacy:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 793
    const-string p5, "Landroid/media/AudioFocusRequest;"

    filled-new-array {p4, p5}, [Ljava/lang/String;

    move-result-object p4

    .line 794
    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    .line 793
    invoke-static {v3, p4, v2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAudioReq:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 795
    const-string p4, "Landroid/view/Window;"

    filled-new-array {p4, v2, v2}, [Ljava/lang/String;

    move-result-object p5

    invoke-static {p5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    const-string v3, "setFlags"

    invoke-static {v3, p5, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSetFlags:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 796
    filled-new-array {p4, v2}, [Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    const-string p5, "addFlags"

    invoke-static {p5, p4, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAddFlags:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 797
    const-string p4, "Landroid/view/SurfaceView;"

    filled-new-array {p4, v0}, [Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    const-string p5, "setSecure"

    invoke-static {p5, p4, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSetSecure:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 798
    const-string p4, "Landroid/content/ContentResolver;"

    filled-new-array {p4, p7}, [Ljava/lang/String;

    move-result-object p4

    .line 799
    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    .line 798
    const-string p5, "getSecureString"

    invoke-static {p5, p4, p7}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p4

    iput-object p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSecureStr:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 800
    const-string p4, "Landroid/content/pm/PackageManager;"

    filled-new-array {p4, p7}, [Ljava/lang/String;

    move-result-object p5

    .line 801
    invoke-static {p5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 800
    const-string v3, "getInstallerPackageName"

    invoke-static {v3, p5, p7}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInstaller:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 802
    const-string p5, "noopAds1"

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-static {p5, v3, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refNoopAds1:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 803
    filled-new-array {p1, p3}, [Ljava/lang/String;

    move-result-object p5

    .line 804
    invoke-static {p5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 803
    const-string v3, "noopAds2"

    invoke-static {v3, p5, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refNoopAds2:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 805
    const-string p5, "getAdvertisingId"

    .line 806
    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 805
    invoke-static {p5, v3, p7}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGaid:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 807
    filled-new-array {p1, p3, p7}, [Ljava/lang/String;

    move-result-object p5

    .line 808
    invoke-static {p5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p5

    .line 807
    const-string v3, "getGoogleAuthToken3"

    invoke-static {v3, p5, p7}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p5

    iput-object p5, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAuthToken3:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 810
    const-string p5, "Landroid/os/Bundle;"

    filled-new-array {p1, p3, p7, p5}, [Ljava/lang/String;

    move-result-object p1

    .line 811
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 810
    const-string p3, "getGoogleAuthToken4"

    invoke-static {p3, p1, p7}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refAuthToken4:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 813
    filled-new-array {p4, p7, v2}, [Ljava/lang/String;

    move-result-object p1

    .line 814
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const-string p3, "Landroid/content/pm/PackageInfo;"

    .line 813
    const-string p5, "getPackageInfo"

    invoke-static {p5, p1, p3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refPkgInfo:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 816
    const-string p1, "[B"

    filled-new-array {p4, p7, p1, v2}, [Ljava/lang/String;

    move-result-object p1

    .line 817
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 816
    const-string p3, "hasSigningCertificate"

    invoke-static {p3, p1, v0}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refHasSigCert:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 819
    const-string p1, "Lcom/google/android/gms/auth/api/signin/GoogleSignInClient;"

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 818
    const-string p5, "silentSignIn"

    invoke-static {p5, p3, p6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p3

    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refSilentSignIn:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 820
    const-string p3, "getSignInIntent"

    .line 821
    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 820
    invoke-static {p3, p1, p2}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refGetSignInIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 822
    const-string p1, "Lcom/google/android/gms/auth/api/identity/SignInClient;"

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p2

    .line 823
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    const-string p3, "Lcom/google/android/gms/auth/api/identity/SignInCredential;"

    .line 822
    const-string p5, "oneTapGetCredentialFromIntent"

    invoke-static {p5, p2, p3}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p2

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refOneTapCred:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 824
    const-string p2, "Lcom/google/android/gms/auth/api/identity/BeginSignInRequest;"

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p2

    .line 825
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 824
    const-string p3, "oneTapBeginSignIn"

    invoke-static {p3, p2, p6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p2

    iput-object p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refOneTapBegin:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 826
    const-string p2, "Lcom/google/android/gms/auth/api/identity/GetSignInIntentRequest;"

    filled-new-array {p1, p2}, [Ljava/lang/String;

    move-result-object p1

    .line 827
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 826
    const-string p2, "oneTapGetSignInIntent"

    invoke-static {p2, p1, p6}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refOneTapIntent:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 828
    const-string v6, "Ljava/util/concurrent/Executor;"

    const-string v7, "Landroidx/credentials/CredentialManagerCallback;"

    const-string v2, "Landroidx/credentials/CredentialManager;"

    const-string v3, "Landroid/content/Context;"

    const-string v4, "Landroidx/credentials/GetCredentialRequest;"

    const-string v5, "Landroid/os/CancellationSignal;"

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object p1

    .line 829
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 828
    const-string p2, "getCredentialAsync"

    invoke-static {p2, p1, v1}, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;->access$000(Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refCredAsync:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 832
    new-instance p1, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;

    filled-new-array {p4, p7}, [Ljava/lang/String;

    move-result-object p2

    .line 834
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    const-string p3, "Landroid/content/pm/InstallSourceInfo;"

    const-string p4, "Lcom/mahaan/hook/HookCompat30;"

    const-string p5, "getInstallSourceInfo"

    invoke-direct {p1, p4, p5, p2, p3}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$RewriteContext;->refInstallSourceInfo:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    return-void
.end method
