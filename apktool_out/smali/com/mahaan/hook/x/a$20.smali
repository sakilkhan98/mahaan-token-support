.class Lcom/mahaan/hook/x/a$20;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/hook/x/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1172
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const/4 v0, 0x0

    .line 1175
    :try_start_1
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_2c

    .line 1176
    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_2c

    .line 1177
    invoke-static {v1}, Lcom/mahaan/hook/x/a;->clearActivitySecure(Landroid/app/Activity;)V

    .line 1178
    sget-object v1, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_2f

    if-eqz v1, :cond_24

    .line 1181
    :try_start_14
    invoke-virtual {v1}, Landroid/app/Dialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_24

    .line 1182
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 1183
    invoke-static {v1}, Lcom/mahaan/hook/x/a;->clearSecure(Landroid/view/Window;)V

    .line 1184
    invoke-static {v1}, Lcom/mahaan/hook/x/a;->hookShotsOnWindow(Landroid/view/Window;)V
    :try_end_24
    .catchall {:try_start_14 .. :try_end_24} :catchall_24

    .line 1188
    :catchall_24
    :cond_24
    :try_start_24
    sget-object v1, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    const-wide/16 v2, 0xb4

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_31

    .line 1190
    :cond_2c
    sput-boolean v0, Lcom/mahaan/hook/x/a;->shotGuardRunning:Z
    :try_end_2e
    .catchall {:try_start_24 .. :try_end_2e} :catchall_2f

    goto :goto_31

    .line 1193
    :catchall_2f
    sput-boolean v0, Lcom/mahaan/hook/x/a;->shotGuardRunning:Z

    :goto_31
    return-void
.end method
