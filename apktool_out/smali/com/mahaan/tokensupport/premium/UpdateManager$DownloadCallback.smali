.class public interface abstract Lcom/mahaan/tokensupport/premium/UpdateManager$DownloadCallback;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/premium/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "DownloadCallback"
.end annotation


# virtual methods
.method public abstract onDone(Ljava/io/File;Ljava/lang/String;)V
.end method

.method public abstract onProgress(IJJ)V
.end method
