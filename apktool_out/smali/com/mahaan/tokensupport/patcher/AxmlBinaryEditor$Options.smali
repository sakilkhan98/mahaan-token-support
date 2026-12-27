.class public final Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Options"
.end annotation


# instance fields
.field public enableSplitScreen:Z

.field public final extraCollisionPrefixes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public forceExtractNativeLibs:Z

.field public forceLargeHeapAndAccel:Z

.field public injectQueryAllPackages:Z

.field public newAppName:Ljava/lang/String;

.field public newPackageName:Ljava/lang/String;

.field public newVersionCode:Ljava/lang/Integer;

.field public newVersionName:Ljava/lang/String;

.field public rewriteAllOwnedAuthorities:Z

.field public stripDeepLinkVerify:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 58
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->injectQueryAllPackages:Z

    .line 59
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceLargeHeapAndAccel:Z

    .line 60
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->enableSplitScreen:Z

    .line 61
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceExtractNativeLibs:Z

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->stripDeepLinkVerify:Z

    .line 63
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->rewriteAllOwnedAuthorities:Z

    .line 64
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->extraCollisionPrefixes:Ljava/util/Set;

    return-void
.end method
