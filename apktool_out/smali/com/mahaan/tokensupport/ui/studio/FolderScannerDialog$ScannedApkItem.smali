.class final Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScannedApkItem"
.end annotation


# instance fields
.field info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

.field name:Ljava/lang/String;

.field sizeBytes:J

.field uri:Landroid/net/Uri;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;-><init>()V

    return-void
.end method
