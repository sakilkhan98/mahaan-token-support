.class Lcom/mahaan/hook/x/a$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->fetchAndProceed(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 565
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 567
    invoke-static {}, Lcom/mahaan/hook/x/a;->fetchConfigBlocking()Lorg/json/JSONObject;

    move-result-object v0

    .line 569
    sget-object v1, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/hook/x/a$2$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/hook/x/a$2$1;-><init>(Lcom/mahaan/hook/x/a$2;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
