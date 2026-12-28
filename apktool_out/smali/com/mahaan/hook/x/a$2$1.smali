.class Lcom/mahaan/hook/x/a$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/hook/x/a$2;

.field final synthetic val$got:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$2;Lorg/json/JSONObject;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 569
    iput-object p1, p0, Lcom/mahaan/hook/x/a$2$1;->this$0:Lcom/mahaan/hook/x/a$2;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$2$1;->val$got:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 571
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 572
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_34

    .line 573
    :cond_d
    iget-object v1, p0, Lcom/mahaan/hook/x/a$2$1;->val$got:Lorg/json/JSONObject;

    if-nez v1, :cond_2f

    .line 574
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->standaloneMode(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_21

    .line 576
    invoke-static {}, Lcom/mahaan/hook/x/a;->defaultConfig()Lorg/json/JSONObject;

    move-result-object v1

    sput-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    .line 577
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->afterConfig(Landroid/app/Activity;)V

    return-void

    .line 583
    :cond_21
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    sput-object v0, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    .line 584
    invoke-static {}, Lcom/mahaan/hook/x/a;->releaseStarting()V

    .line 585
    invoke-static {}, Lcom/mahaan/hook/x/a;->startSync()V

    return-void

    .line 588
    :cond_2f
    sput-object v1, Lcom/mahaan/hook/x/a;->config:Lorg/json/JSONObject;

    .line 589
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->afterConfig(Landroid/app/Activity;)V

    :cond_34
    :goto_34
    return-void
.end method
