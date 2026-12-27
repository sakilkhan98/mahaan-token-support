.class public final Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ManifestInfo"
.end annotation


# instance fields
.field public final authorities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final customPermissions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final deepLinkHosts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public hasQueryAllPackages:Z

.field public iconResId:I

.field public minSdkVersion:I

.field public packageName:Ljava/lang/String;

.field public roundIconResId:I

.field public targetSdkVersion:I

.field public versionCode:I

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->packageName:Ljava/lang/String;

    .line 69
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->versionName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 70
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->versionCode:I

    .line 71
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->minSdkVersion:I

    .line 72
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->targetSdkVersion:I

    .line 73
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->iconResId:I

    .line 74
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->roundIconResId:I

    .line 75
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->hasQueryAllPackages:Z

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->authorities:Ljava/util/List;

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->customPermissions:Ljava/util/List;

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->deepLinkHosts:Ljava/util/List;

    return-void
.end method
