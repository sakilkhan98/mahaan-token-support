.class Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/patcher/ApkPatcher;->patchAndBuildBundle(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/io/File;Lcom/mahaan/tokensupport/patcher/ApkPatcher$PatchConfig;Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 858
    iput-object p1, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isCancelled()Z
    .locals 0

    .line 871
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->isCancelled()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public log(Ljava/lang/String;)V
    .locals 0

    .line 861
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    invoke-interface {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->log(Ljava/lang/String;)V

    return-void
.end method

.method public progress(I)V
    .locals 0

    .line 866
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/ApkPatcher$4;->val$logger:Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;

    mul-int/lit8 p1, p1, 0x46

    div-int/lit8 p1, p1, 0x64

    invoke-interface {p0, p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher$Logger;->progress(I)V

    return-void
.end method
