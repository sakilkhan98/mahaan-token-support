.class Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->exportAndShareInstalledApk(Landroid/app/Activity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$src:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Landroid/app/Activity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 51
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$src:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 55
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    :goto_0
    const-string v0, "[^A-Za-z0-9._-]"

    const-string v2, "_"

    .line 56
    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 57
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    goto :goto_1

    :catchall_0
    move-exception v0

    goto/16 :goto_8

    .line 58
    :cond_1
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_v"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v0, v0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    const-string v0, "0"

    :goto_2
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".apk"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 59
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/patcher/ApkFileProvider;->getExportDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 60
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$000(Ljava/io/File;)V

    .line 61
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;->val$src:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const v3, 0x8000

    .line 64
    :try_start_2
    new-array v3, v3, [B

    .line 66
    :goto_3
    invoke-virtual {v0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_3

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v2

    goto :goto_4

    .line 67
    :cond_3
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 68
    invoke-static {}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$100()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;

    invoke-direct {v1, p0, v2}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$1;-><init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :catchall_2
    move-exception v1

    goto :goto_6

    .line 62
    :goto_4
    :try_start_5
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :goto_6
    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_7

    :catchall_4
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 87
    :goto_8
    invoke-static {}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$2;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1$2;-><init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$1;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
