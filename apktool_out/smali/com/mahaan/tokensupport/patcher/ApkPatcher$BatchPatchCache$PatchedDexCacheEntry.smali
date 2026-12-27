.class final Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PatchedDexCacheEntry"
.end annotation


# instance fields
.field final crc:J

.field final deflatedPayload:[B

.field final isStandaloneHook:Z

.field final modified:Z

.field final otherHooks:I

.field final tokenHooks:I

.field final uncompSize:I


# direct methods
.method public constructor <init>(ZZ[BJIII)V
    .locals 0

    .line 176
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 177
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->isStandaloneHook:Z

    .line 178
    iput-boolean p2, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->modified:Z

    .line 179
    iput-object p3, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->deflatedPayload:[B

    .line 180
    iput-wide p4, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->crc:J

    .line 181
    iput p6, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->uncompSize:I

    .line 182
    iput p7, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->tokenHooks:I

    .line 183
    iput p8, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BatchPatchCache$PatchedDexCacheEntry;->otherHooks:I

    return-void
.end method
