.class final Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DexInspectOutcome"
.end annotation


# instance fields
.field final clientIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field discovery:Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$DexOptions$DiscoveryResult;

.field hasMahaanHelper:Z

.field hasMahaanHook:Z

.field hasProvider:Z

.field hasV10:Z

.field hasV11:Z

.field hasV12:Z

.field hasV8:Z

.field hasV9:Z


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 1419
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1428
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;->clientIds:Ljava/util/Set;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V
    .locals 0

    .line 1419
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$DexInspectOutcome;-><init>()V

    return-void
.end method
