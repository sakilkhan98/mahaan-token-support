.class public final Lcom/mahaan/tokensupport/AppScanner$ScanResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/AppScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScanResult"
.end annotation


# instance fields
.field public candidates:I

.field public final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation
.end field

.field public error:Ljava/lang/String;

.field public totalPackages:I

.field public usedAllFallback:Z

.field public userApps:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->entries:Ljava/util/List;

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->totalPackages:I

    .line 79
    iput v0, p0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->userApps:I

    .line 80
    iput v0, p0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->candidates:I

    .line 81
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->usedAllFallback:Z

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lcom/mahaan/tokensupport/AppScanner$ScanResult;->error:Ljava/lang/String;

    return-void
.end method
