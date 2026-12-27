.class final Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/service/PackageInstallHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SessionMeta"
.end annotation


# instance fields
.field final expectedPkg:Ljava/lang/String;

.field final filePath:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;->expectedPkg:Ljava/lang/String;

    if-nez p2, :cond_1

    move-object p2, v0

    .line 80
    :cond_1
    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$SessionMeta;->filePath:Ljava/lang/String;

    return-void
.end method
