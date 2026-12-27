.class Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

.field final synthetic val$e:Ljava/lang/String;

.field final synthetic val$f:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/UpdateManager$2;Ljava/lang/String;Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 349
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$e:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 352
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$e:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_43

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$f:Ljava/io/File;

    if-nez v0, :cond_a

    goto :goto_43

    .line 359
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityResumed(Landroid/app/Activity;)V

    .line 360
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$f:Ljava/io/File;

    const-string v3, "com.mahaan.tokensupport"

    invoke-static {v0, v2, v3}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->installApkOrBundle(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    .line 361
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    if-eqz v0, :cond_2b

    .line 362
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$f:Ljava/io/File;

    invoke-interface {v0, v2, v1}, Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;->onDone(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2b
    .catchall {:try_start_a .. :try_end_2b} :catchall_2c

    .line 368
    :cond_2b
    goto :goto_42

    .line 364
    :catchall_2c
    move-exception v0

    .line 365
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v2, v2, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    if-eqz v2, :cond_42

    .line 366
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v2, v2, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;->onDone(Ljava/io/File;Ljava/lang/String;)V

    .line 369
    :cond_42
    :goto_42
    return-void

    .line 353
    :cond_43
    :goto_43
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    if-eqz v0, :cond_59

    .line 354
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->this$0:Lcom/mahaan/tokensupport/premium/UpdateManager$2;

    iget-object v0, v0, Lcom/mahaan/tokensupport/premium/UpdateManager$2;->val$cb:Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$e:Ljava/lang/String;

    if-nez v2, :cond_54

    const-string v2, "Download failed"

    goto :goto_56

    :cond_54
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/UpdateManager$2$2;->val$e:Ljava/lang/String;

    :goto_56
    invoke-interface {v0, v1, v2}, Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;->onDone(Ljava/io/File;Ljava/lang/String;)V

    .line 356
    :cond_59
    return-void
.end method
