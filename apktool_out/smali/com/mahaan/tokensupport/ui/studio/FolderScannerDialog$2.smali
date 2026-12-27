.class Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->show(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$bar:Landroid/widget/ProgressBar;

.field final synthetic val$cancelled:[Z

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$listBox:Landroid/widget/LinearLayout;

.field final synthetic val$listener:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;

.field final synthetic val$statusTv:Landroid/widget/TextView;

.field final synthetic val$treeUri:Landroid/net/Uri;

.field final synthetic val$ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Landroid/app/Activity;[ZLandroid/os/Handler;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$treeUri:Landroid/net/Uri;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$cancelled:[Z

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$ui:Landroid/os/Handler;

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$bar:Landroid/widget/ProgressBar;

    iput-object p6, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$statusTv:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$listBox:Landroid/widget/LinearLayout;

    iput-object p8, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$dlg:Landroid/app/AlertDialog;

    iput-object p9, p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$listener:Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 16

    move-object/from16 v0, p0

    .line 127
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 128
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 129
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 131
    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$treeUri:Landroid/net/Uri;

    invoke-static {v1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 132
    iget-object v1, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$treeUri:Landroid/net/Uri;

    const/4 v4, 0x0

    iget-object v8, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$cancelled:[Z

    invoke-static/range {v1 .. v8}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->access$000(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;[Z)V

    .line 135
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 136
    iget-object v2, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$ui:Landroid/os/Handler;

    new-instance v3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;

    invoke-direct {v3, v0, v1}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 152
    new-instance v2, Ljava/io/File;

    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "tree_scan_"

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 153
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ".apk"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_5

    .line 154
    iget-object v8, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$cancelled:[Z

    aget-boolean v8, v8, v3

    if-nez v8, :cond_5

    .line 155
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/net/Uri;

    .line 156
    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 157
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    add-int/lit8 v12, v4, 0x1

    .line 163
    :try_start_0
    iget-object v14, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-static {v14, v8, v2}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->access$100(Landroid/app/Activity;Landroid/net/Uri;Ljava/io/File;)V

    .line 164
    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSplitBundleFile(Ljava/io/File;)Z

    move-result v14

    if-eqz v14, :cond_0

    .line 165
    new-instance v14, Ljava/io/File;

    iget-object v15, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v15}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v15

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "tree_bundle_tmp_"

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v14, v15, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    :try_start_1
    invoke-static {v2, v14}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->unpackBundle(Ljava/io/File;Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;

    move-result-object v3

    .line 167
    iget-object v3, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->baseApk:Ljava/io/File;

    iget-object v4, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    const/4 v14, 0x0

    goto :goto_2

    .line 169
    :cond_0
    :try_start_2
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v14, 0x0

    .line 173
    :goto_1
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_1
    if-eqz v14, :cond_4

    .line 174
    invoke-static {v14}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->access$200(Ljava/io/File;)V

    goto :goto_3

    .line 173
    :catchall_1
    :goto_2
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_2
    if-eqz v14, :cond_3

    .line 174
    invoke-static {v14}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->access$200(Ljava/io/File;)V

    :cond_3
    const/4 v3, 0x0

    .line 177
    :cond_4
    :goto_3
    new-instance v4, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;

    const/4 v13, 0x0

    invoke-direct {v4, v13}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;-><init>(Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;)V

    .line 178
    iput-object v8, v4, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->uri:Landroid/net/Uri;

    .line 179
    iput-object v9, v4, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->name:Ljava/lang/String;

    .line 180
    iput-wide v10, v4, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->sizeBytes:J

    .line 181
    iput-object v3, v4, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    .line 183
    iget-object v3, v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;->val$ui:Landroid/os/Handler;

    new-instance v8, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;

    invoke-direct {v8, v0, v12, v1, v4}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2$2;-><init>(Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;IILcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;)V

    invoke-virtual {v3, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move v4, v12

    const/4 v3, 0x0

    goto/16 :goto_0

    :cond_5
    return-void
.end method
