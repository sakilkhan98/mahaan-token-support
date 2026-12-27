.class Lcom/mahaan/tokensupport/TokenVault$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;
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


# instance fields
.field final synthetic val$active:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/mahaan/tokensupport/TokenVault$1;->val$active:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)I
    .locals 5

    .line 284
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/TokenVault$1;->val$active:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    .line 285
    invoke-static {p2}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenVault$1;->val$active:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-eq v0, p0, :cond_1

    if-eqz v0, :cond_0

    return v2

    :cond_0
    return v1

    :cond_1
    const-wide/16 v3, 0x0

    .line 287
    invoke-virtual {p1, v3, v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result p0

    .line 288
    invoke-virtual {p2, v3, v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v0

    if-eq p0, v0, :cond_3

    if-eqz p0, :cond_2

    return v1

    :cond_2
    return v2

    .line 290
    :cond_3
    iget-wide v0, p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    iget-wide p0, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 281
    check-cast p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    check-cast p2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {p0, p1, p2}, Lcom/mahaan/tokensupport/TokenVault$1;->compare(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)I

    move-result p0

    return p0
.end method
