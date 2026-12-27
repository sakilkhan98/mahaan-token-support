.class public final Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/service/PackageInstallHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InstallConflict"
.end annotation


# instance fields
.field public final conflictLabel:Ljava/lang/String;

.field public final conflictPkg:Ljava/lang/String;

.field public final reason:Ljava/lang/String;

.field public final samePackage:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 365
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 366
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    if-nez p2, :cond_1

    move-object p2, v0

    .line 367
    :cond_1
    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictLabel:Ljava/lang/String;

    if-nez p3, :cond_2

    move-object p3, v0

    .line 368
    :cond_2
    iput-object p3, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->reason:Ljava/lang/String;

    .line 369
    iput-boolean p4, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->samePackage:Z

    return-void
.end method
