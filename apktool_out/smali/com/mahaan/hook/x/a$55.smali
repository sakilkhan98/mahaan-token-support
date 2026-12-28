.class Lcom/mahaan/hook/x/a$55;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->liveAfterConfig(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 2788
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 2790
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 2791
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->showLivePopups(Landroid/app/Activity;)V

    :cond_f
    return-void
.end method
