.class Lcom/mahaan/tokensupport/TokenVault$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/TokenVault;->getExpiringAccounts(Landroid/content/Context;J)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 549
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)I
    .locals 2

    .line 552
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide p0

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 549
    check-cast p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    check-cast p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {p0, p1, p2}, Lcom/mahaan/tokensupport/TokenVault$3;->compare(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)I

    move-result p0

    return p0
.end method
