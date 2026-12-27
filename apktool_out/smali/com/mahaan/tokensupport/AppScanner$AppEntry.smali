.class public final Lcom/mahaan/tokensupport/AppScanner$AppEntry;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/AppScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AppEntry"
.end annotation


# instance fields
.field public hasLegacyExtra:Z

.field public hasLegacyFile:Z

.field public hasMahaanHelper:Z

.field public hasMahaanHook:Z

.field public hasMahaanHookV10:Z

.field public hasMahaanHookV11:Z

.field public hasMahaanHookV12:Z

.field public hasMahaanHookV8:Z

.field public hasMahaanHookV9:Z

.field public hasMsHook:Z

.field public hasProviderMarker:Z

.field public hasVmpShield:Z

.field public isSplitApk:Z

.field public label:Ljava/lang/String;

.field public mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

.field public packageName:Ljava/lang/String;

.field public sourceDir:Ljava/lang/String;

.field public splitSourceDirs:[Ljava/lang/String;

.field public versionCode:J

.field public versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
