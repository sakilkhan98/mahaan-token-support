.class Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;

.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$okPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;Ljava/lang/String;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 659
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;->this$0:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver;

    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;->val$okPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;->val$appCtx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 662
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;->val$okPkg:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;->val$okPkg:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, "App"

    .line 663
    :goto_1
    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallReceiver$1;->val$appCtx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Installed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
