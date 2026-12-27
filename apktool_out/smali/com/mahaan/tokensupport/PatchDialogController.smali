.class public final Lcom/mahaan/tokensupport/PatchDialogController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/PatchDialogController$Host;
    }
.end annotation


# instance fields
.field private final activity:Lcom/mahaan/tokensupport/MainActivity;

.field private final host:Lcom/mahaan/tokensupport/PatchDialogController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/PatchDialogController$Host;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    .line 44
    iput-object p2, p0, Lcom/mahaan/tokensupport/PatchDialogController;->host:Lcom/mahaan/tokensupport/PatchDialogController$Host;

    return-void
.end method

.method public static synthetic access$000(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/PatchDialogController$Host;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->host:Lcom/mahaan/tokensupport/PatchDialogController$Host;

    return-object p0
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/PatchDialogController;Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 0

    .line 24
    invoke-direct/range {p0 .. p5}, Lcom/mahaan/tokensupport/PatchDialogController;->openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public static synthetic access$200(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/MainActivity;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    return-object p0
.end method

.method public static copyFileToUri(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Landroid/net/Uri;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 184
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 185
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_1

    const p1, 0x8000

    .line 187
    :try_start_1
    new-array p1, p1, [B

    .line 189
    :goto_0
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result p2

    if-lez p2, :cond_0

    const/4 v1, 0x0

    .line 190
    invoke-virtual {p0, p1, v1, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 192
    :cond_0
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 193
    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_1
    move-exception p0

    goto :goto_3

    .line 186
    :cond_1
    :try_start_3
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "Cannot open destination URI"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    if-eqz p0, :cond_2

    .line 184
    :try_start_4
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_3
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
.end method

.method private openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 3

    if-eqz p1, :cond_3

    .line 166
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 170
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    const-class v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 171
    const-string v1, "src_path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_1

    .line 172
    array-length v1, p2

    if-lez v1, :cond_1

    .line 173
    new-instance v1, Ljava/util/ArrayList;

    .line 175
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 173
    const-string p2, "split_paths"

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    :cond_1
    if-eqz p3, :cond_2

    goto :goto_0

    .line 177
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    :goto_0
    const-string p1, "display_title"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 178
    const-string p1, "is_split"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 179
    const-string p1, "quick_clone"

    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 180
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 167
    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    const-string p1, "APK file not readable."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public openBuiltApksDialog()V
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->host:Lcom/mahaan/tokensupport/PatchDialogController$Host;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/PatchDialogController$Host;->openBuiltApksDialog()V

    return-void
.end method

.method public openCloneUpdate(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_5

    .line 134
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    .line 138
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    const-class v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 139
    const-string v1, "src_path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_1

    .line 140
    array-length v1, p2

    if-lez v1, :cond_1

    .line 141
    new-instance v1, Ljava/util/ArrayList;

    .line 143
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 141
    const-string p2, "split_paths"

    invoke-virtual {v0, p2, v1}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    :cond_1
    if-eqz p3, :cond_2

    goto :goto_0

    .line 145
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p3

    :goto_0
    const-string p1, "display_title"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 146
    const-string p1, "is_split"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 147
    const-string p1, ""

    if-eqz p5, :cond_3

    goto :goto_1

    :cond_3
    move-object p5, p1

    :goto_1
    const-string p2, "preset_target_pkg"

    invoke-virtual {v0, p2, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p6, :cond_4

    goto :goto_2

    :cond_4
    move-object p6, p1

    .line 148
    :goto_2
    const-string p1, "preset_app_label"

    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 135
    :cond_5
    :goto_3
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    const-string p1, "Base APK file not readable."

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public openForApkFile(Ljava/io/File;Ljava/lang/String;Z)V
    .locals 6

    const/4 v2, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    .line 116
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/PatchDialogController;->openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 120
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/PatchDialogController;->openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public openFromDocumentUri(Landroid/net/Uri;)V
    .locals 1

    .line 112
    const-string v0, "Picked APK"

    invoke-virtual {p0, p1, v0}, Lcom/mahaan/tokensupport/PatchDialogController;->openFromDocumentUri(Landroid/net/Uri;Ljava/lang/String;)V

    return-void
.end method

.method public openFromDocumentUri(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 104
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    const-class v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 105
    const-string v1, "src_uri"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    if-eqz p2, :cond_1

    .line 107
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p2, "Picked APK"

    .line 106
    :goto_0
    const-string p1, "display_title"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 108
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openOutFileInStudio(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    if-eqz p1, :cond_2

    .line 153
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 154
    :cond_0
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    const-class v2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 155
    const-string v1, "out_file_wait"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_1

    goto :goto_0

    .line 156
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string p1, "display_title"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 157
    iget-object p0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public openQuickClonePlusOne(Ljava/io/File;Ljava/lang/String;Z)V
    .locals 6

    const/4 v2, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    .line 124
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/PatchDialogController;->openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public openQuickClonePlusOne(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    .line 128
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/PatchDialogController;->openForApkFile(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void
.end method

.method public showInstalledAppsPicker()V
    .locals 3

    .line 48
    iget-object v0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v1, Lcom/mahaan/tokensupport/PatchDialogController$1;

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/PatchDialogController$1;-><init>(Lcom/mahaan/tokensupport/PatchDialogController;)V

    new-instance v2, Lcom/mahaan/tokensupport/PatchDialogController$2;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/PatchDialogController$2;-><init>(Lcom/mahaan/tokensupport/PatchDialogController;)V

    const-string p0, "Choose App to Patch"

    invoke-static {v0, p0, v1, v2}, Lcom/mahaan/tokensupport/AppPickerDialog;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V

    return-void
.end method

.method public showSourceChooser()V
    .locals 4

    .line 75
    iget-object v0, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 76
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Built APKs & History ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " saved)"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Pick Installed App (Icons & Search)"

    const-string v2, "Pick .APK / Bundle from Storage"

    const-string v3, "Scan APK Folder (X-Ray)"

    filled-new-array {v1, v2, v3, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lcom/mahaan/tokensupport/PatchDialogController;->activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Patch & Clone Studio"

    .line 83
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/PatchDialogController$3;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/PatchDialogController$3;-><init>(Lcom/mahaan/tokensupport/PatchDialogController;)V

    .line 84
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "Cancel"

    const/4 v1, 0x0

    .line 98
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 99
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
