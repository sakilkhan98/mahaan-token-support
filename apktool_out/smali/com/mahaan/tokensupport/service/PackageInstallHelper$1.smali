.class Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/service/PackageInstallHelper;->launchConfirmIntentOnce(Landroid/app/Activity;Landroid/content/Context;ILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$confirm:Landroid/content/Intent;

.field final synthetic val$fallbackCtx:Landroid/content/Context;

.field final synthetic val$preferredActivity:Landroid/app/Activity;

.field final synthetic val$sessionId:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/content/Intent;Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$preferredActivity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$confirm:Landroid/content/Intent;

    iput-object p3, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$fallbackCtx:Landroid/content/Context;

    iput p4, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$sessionId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 140
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$preferredActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$preferredActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 141
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$preferredActivity:Landroid/app/Activity;

    goto :goto_0

    .line 142
    :cond_0
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$000()Landroid/app/Activity;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 145
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$confirm:Landroid/content/Intent;

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 146
    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    move-result v2

    const v3, -0x10000001

    and-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 147
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 152
    :catchall_0
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$fallbackCtx:Landroid/content/Context;

    if-eqz v0, :cond_2

    .line 154
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$confirm:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const/high16 v1, 0x10000000

    .line 155
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 156
    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$fallbackCtx:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 158
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$100()Ljava/util/Set;

    move-result-object v1

    iget v2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$sessionId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 159
    iget-object v3, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$fallbackCtx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not open install prompt: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {v0, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object v7

    .line 160
    iget v8, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$sessionId:I

    const/4 v9, 0x0

    const/4 v4, 0x1

    .line 159
    const-string v5, ""

    const-string v6, ""

    invoke-static/range {v3 .. v9}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$200(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    goto :goto_1

    .line 163
    :cond_2
    invoke-static {}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$100()Ljava/util/Set;

    move-result-object v0

    iget p0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$1;->val$sessionId:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :goto_1
    return-void
.end method
