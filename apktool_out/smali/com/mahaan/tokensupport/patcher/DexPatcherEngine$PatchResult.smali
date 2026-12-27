.class public final Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/DexPatcherEngine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PatchResult"
.end annotation


# instance fields
.field public final dexBytes:[B

.field public final modified:Z

.field public final otherHooks:I

.field public final tokenHooks:I


# direct methods
.method public constructor <init>([BZII)V
    .locals 0

    .line 192
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->dexBytes:[B

    .line 194
    iput-boolean p2, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->modified:Z

    .line 195
    iput p3, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->tokenHooks:I

    .line 196
    iput p4, p0, Lcom/mahaan/tokensupport/patcher/DexPatcherEngine$PatchResult;->otherHooks:I

    return-void
.end method
