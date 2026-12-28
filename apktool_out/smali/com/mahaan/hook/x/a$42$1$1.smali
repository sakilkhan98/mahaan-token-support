.class Lcom/mahaan/hook/x/a$42$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$42$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/hook/x/a$42$1;

.field final synthetic val$found:Lcom/mahaan/hook/x/a$FoundKey;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$42$1;Lcom/mahaan/hook/x/a$FoundKey;)V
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

    .line 2182
    iput-object p1, p0, Lcom/mahaan/hook/x/a$42$1$1;->this$1:Lcom/mahaan/hook/x/a$42$1;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$42$1$1;->val$found:Lcom/mahaan/hook/x/a$FoundKey;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 2184
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1$1;->val$found:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1$1;->val$found:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$FoundKey;->obj:Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/mahaan/hook/x/a$42$1$1;->val$found:Lcom/mahaan/hook/x/a$FoundKey;

    iget-object v2, v2, Lcom/mahaan/hook/x/a$FoundKey;->canonical:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/mahaan/hook/x/a;->recordDeviceBlocking(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
