.class Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

.field final synthetic val$dst:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->val$dst:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 71
    const-string v0, "Export "

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 72
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "content://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iget-object v2, v2, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".fileprovider/exports/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->val$dst:Ljava/io/File;

    .line 73
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 72
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 74
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 75
    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 76
    const-string v3, "android.intent.extra.STREAM"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 77
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->val$dst:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v1, 0x1

    .line 78
    invoke-virtual {v2, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 80
    :try_start_0
    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iget-object v3, v3, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 82
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;->this$0:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Share failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    return-void
.end method
