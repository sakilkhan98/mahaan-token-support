.class public final Lcom/mahaan/tokensupport/ui/BatchRefreshManager;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private index:I

.field private final queue:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private running:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    .line 15
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->running:Z

    return-void
.end method


# virtual methods
.method public advanceAfterCapture()Ljava/lang/String;
    .locals 3

    .line 55
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->isRunning()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 56
    :cond_0
    iget v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    .line 57
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_1

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->running:Z

    return-object v1

    .line 61
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    iget p0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public currentEmail()Ljava/lang/String;
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 31
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    iget p0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public currentPosition()I
    .locals 1

    .line 26
    iget v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    add-int/lit8 v0, v0, 0x1

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method public formatStatus()Ljava/lang/String;
    .locals 2

    .line 78
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p0, ""

    return-object p0

    .line 79
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Refreshing "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->currentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->currentEmail()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isRunning()Z
    .locals 1

    .line 18
    iget-boolean v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->running:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public skipCurrent()Ljava/lang/String;
    .locals 0

    .line 68
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->advanceAfterCapture()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public start(Ljava/util/List;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;)Z"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    .line 37
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->running:Z

    if-eqz p1, :cond_6

    .line 38
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 39
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v1, :cond_2

    goto :goto_0

    .line 41
    :cond_2
    iget-object v2, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v1, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    goto :goto_1

    :cond_3
    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    .line 42
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 43
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 46
    :cond_4
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    return v0

    :cond_5
    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->running:Z

    return p1

    :cond_6
    :goto_2
    return v0
.end method

.method public stop()V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 73
    iput v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->index:I

    .line 74
    iput-boolean v0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->running:Z

    return-void
.end method

.method public totalCount()I
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/BatchRefreshManager;->queue:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method
