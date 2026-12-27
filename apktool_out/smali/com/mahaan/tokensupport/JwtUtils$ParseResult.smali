.class public final Lcom/mahaan/tokensupport/JwtUtils$ParseResult;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/JwtUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ParseResult"
.end annotation


# instance fields
.field public final error:Ljava/lang/String;

.field public final token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;


# direct methods
.method private constructor <init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Ljava/lang/String;)V
    .locals 0

    .line 202
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 203
    iput-object p1, p0, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 204
    iput-object p2, p0, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->error:Ljava/lang/String;

    return-void
.end method

.method public static fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;
    .locals 2

    .line 212
    new-instance v0, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Ljava/lang/String;)V

    return-object v0
.end method

.method public static ok(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;
    .locals 2

    .line 208
    new-instance v0, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;-><init>(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Ljava/lang/String;)V

    return-object v0
.end method
