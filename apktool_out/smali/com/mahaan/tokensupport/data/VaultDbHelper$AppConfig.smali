.class public final Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/data/VaultDbHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AppConfig"
.end annotation


# instance fields
.field public askOnLaunch:Z

.field public fallbackOnExpiry:Z

.field public isFavorite:Z

.field public pinnedClientId:Ljava/lang/String;

.field public pinnedEmail:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public poolMode:I

.field public workspaceTag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    .line 36
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    .line 37
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    .line 38
    iput v0, p0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    return-void
.end method
