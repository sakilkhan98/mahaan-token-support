.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->copyPickedUriThenInspect(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 636
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 639
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "studio_picked_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ".apk"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 641
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->val$uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 642
    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_3

    const v3, 0x8000

    .line 644
    :try_start_2
    new-array v3, v3, [B

    .line 646
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_0

    const/4 v5, 0x0

    .line 647
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    goto/16 :goto_3

    .line 649
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 650
    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSplitBundleFile(Ljava/io/File;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    .line 651
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "studio_bundle_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 652
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->unpackBundle(Ljava/io/File;Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;

    move-result-object v3

    .line 653
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 654
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v5, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->baseApk:Ljava/io/File;

    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;

    .line 655
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1002(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 656
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 657
    iget-object v1, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->splitApks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v4}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_1
    move-exception v1

    goto :goto_7

    .line 658
    :cond_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v2

    invoke-static {v1, v3}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1202(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z

    .line 659
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1302(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z

    goto :goto_2

    .line 661
    :cond_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;

    .line 662
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1302(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z

    .line 664
    :goto_2
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    return-void

    :catchall_2
    move-exception v2

    goto :goto_5

    .line 643
    :cond_3
    :try_start_5
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v4, "Cannot open selected APK"

    invoke-direct {v3, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 641
    :goto_3
    :try_start_6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v2

    :try_start_7
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :goto_5
    if-eqz v1, :cond_4

    :try_start_8
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v1

    :try_start_9
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_6
    throw v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 672
    :goto_7
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 673
    :cond_5
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$1500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;

    invoke-direct {v2, p0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
