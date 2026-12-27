.class final Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RawZipEntry"
.end annotation


# instance fields
.field compSize:J

.field crc:J

.field dataOffset:J

.field lfhOffset:J

.field method:I

.field name:Ljava/lang/String;

.field uncompSize:J


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 220
    iput-wide v0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;->dataOffset:J

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V
    .locals 0

    .line 213
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$RawZipEntry;-><init>()V

    return-void
.end method
