.class public final Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "UpdateInfo"
.end annotation


# instance fields
.field public apkSize:J

.field public apkUrl:Ljava/lang/String;

.field public available:Z

.field public error:Z

.field public errorMessage:Ljava/lang/String;

.field public htmlUrl:Ljava/lang/String;

.field public noRelease:Z

.field public notes:Ljava/lang/String;

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->version:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->notes:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkUrl:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->htmlUrl:Ljava/lang/String;

    .line 49
    iput-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->errorMessage:Ljava/lang/String;

    .line 50
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;->apkSize:J

    return-void
.end method
