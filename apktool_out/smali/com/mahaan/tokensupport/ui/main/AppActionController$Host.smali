.class public interface abstract Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;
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

.method public abstract currentApps()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation
.end method

.method public abstract launchTargetPackage(Ljava/lang/String;)V
.end method

.method public abstract launchUninstall(Ljava/lang/String;)V
.end method

.method public abstract openPatcherForEntry(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end method

.method public abstract openQuickClonePlusOne(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end method

.method public abstract queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract refreshGmailUi()V
.end method

.method public abstract refreshTargetsUi()V
.end method

.method public abstract refreshTokenUi()V
.end method

.method public abstract resolveApkPath(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;
.end method

.method public abstract shortcutOpenAction()Ljava/lang/String;
.end method

.method public abstract shortcutPkgExtra()Ljava/lang/String;
.end method

.method public abstract shortenText(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract startLogin(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract uiHandler()Landroid/os/Handler;
.end method
