.class public final Lcom/mahaan/tokensupport/TokenVault$ResolveResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/TokenVault;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ResolveResult"
.end annotation


# instance fields
.field public final expiredBlocked:Z

.field public final fromAutoPool:Z

.field public final fromBinding:Z

.field public final fromFallback:Z

.field public final token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZ)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    .line 101
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V

    return-void
.end method

.method public constructor <init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZ)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 106
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V

    return-void
.end method

.method public constructor <init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZZZ)V
    .locals 0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-object p1, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 116
    iput-boolean p2, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->expiredBlocked:Z

    .line 117
    iput-boolean p3, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromBinding:Z

    .line 118
    iput-boolean p4, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromFallback:Z

    .line 119
    iput-boolean p5, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromAutoPool:Z

    return-void
.end method


# virtual methods
.method public canServe()Z
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->expiredBlocked:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
