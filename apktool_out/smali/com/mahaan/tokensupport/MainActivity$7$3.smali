.class public abstract synthetic Lcom/mahaan/tokensupport/MainActivity$7$3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static bridge synthetic m(Landroid/graphics/Insets;)I
    .locals 0

    iget p0, p0, Landroid/graphics/Insets;->top:I

    return p0
.end method

.method public static bridge synthetic m(Landroid/service/quicksettings/Tile;Ljava/lang/String;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroid/service/quicksettings/Tile;->setSubtitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static bridge synthetic m(Lcom/mahaan/tokensupport/TokenServerService;Landroid/app/Notification;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method public static bridge synthetic m(Lcom/mahaan/tokensupport/service/PatchBuildService;Landroid/app/Notification;)V
    .locals 2

    const/16 v0, 0x7d1

    const/4 v1, 0x1

    invoke-virtual {p0, v0, p1, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method public static bridge synthetic m$1(Landroid/graphics/Insets;)I
    .locals 0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    return p0
.end method
