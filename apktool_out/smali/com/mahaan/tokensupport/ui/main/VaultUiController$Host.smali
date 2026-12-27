.class public interface abstract Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Host"
.end annotation


# virtual methods
.method public abstract activity()Landroid/app/Activity;
.end method

.method public abstract copyText(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract log(Ljava/lang/String;)V
.end method

.method public abstract onToolsMetaChanged()V
.end method

.method public abstract onVaultChanged(Z)V
.end method

.method public abstract queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract readClipboardText()Ljava/lang/String;
.end method

.method public abstract resolveApkPath(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;
.end method

.method public abstract startDocumentExportToken()V
.end method

.method public abstract startDocumentExportVault(Ljava/lang/String;)V
.end method

.method public abstract startDocumentImportVault()V
.end method

.method public abstract uiHandler()Landroid/os/Handler;
.end method
