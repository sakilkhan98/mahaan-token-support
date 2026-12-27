.class public interface abstract Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/BuiltApksDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Actions"
.end annotation


# virtual methods
.method public abstract onChanged()V
.end method

.method public abstract onInstallApk(Ljava/io/File;Ljava/lang/String;)V
.end method

.method public abstract onSaveApk(Ljava/io/File;)V
.end method

.method public abstract onShareApk(Ljava/io/File;)V
.end method

.method public abstract onUninstallAndInstall(Ljava/lang/String;Ljava/io/File;)V
.end method
