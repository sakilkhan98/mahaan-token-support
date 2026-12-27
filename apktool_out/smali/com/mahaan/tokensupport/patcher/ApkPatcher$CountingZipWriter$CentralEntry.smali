.class final Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CentralEntry"
.end annotation


# instance fields
.field compSize:I

.field crc:J

.field headerOffset:J

.field method:I

.field nameBytes:[B

.field uncompSize:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1666
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$1;)V
    .locals 0

    .line 1666
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$CountingZipWriter$CentralEntry;-><init>()V

    return-void
.end method
