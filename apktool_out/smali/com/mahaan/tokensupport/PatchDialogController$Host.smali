.class public interface abstract Lcom/mahaan/tokensupport/PatchDialogController$Host;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/PatchDialogController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Host"
.end annotation


# virtual methods
.method public abstract launchInstallBuiltApk(Ljava/io/File;)V
.end method

.method public abstract launchLoginWithClientId(Ljava/lang/String;)V
.end method

.method public abstract launchPickApkDocument()V
.end method

.method public abstract launchPickFolderTree()V
.end method

.method public abstract launchSaveBuiltApk(Ljava/io/File;)V
.end method

.method public abstract launchShareBuiltApk(Ljava/io/File;)V
.end method

.method public abstract launchUninstallAndInstall(Ljava/lang/String;Ljava/io/File;)V
.end method

.method public abstract onPatchInstalledOrSaved()V
.end method

.method public abstract onPatchLog(Ljava/lang/String;)V
.end method

.method public abstract openBuiltApksDialog()V
.end method
