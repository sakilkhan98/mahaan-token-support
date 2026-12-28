.class Lcom/mahaan/hook/x/a$7$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/hook/x/a$7;

.field final synthetic val$bannedObj:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$7;Lorg/json/JSONObject;)V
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

    .line 662
    iput-object p1, p0, Lcom/mahaan/hook/x/a$7$1;->this$0:Lcom/mahaan/hook/x/a$7;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$7$1;->val$bannedObj:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 664
    invoke-static {}, Lcom/mahaan/hook/x/a;->act()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_5c

    .line 665
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_5c

    .line 666
    :cond_d
    iget-object v1, p0, Lcom/mahaan/hook/x/a$7$1;->val$bannedObj:Lorg/json/JSONObject;

    if-eqz v1, :cond_59

    .line 667
    const-string v2, "reason"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 668
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Ei device ta admin ban koreche."

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 669
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_34

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\nKaron: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_34
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nAdmin-er sathe contact koro."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 670
    invoke-static {}, Lcom/mahaan/hook/x/a;->contactButtonText()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/mahaan/hook/x/a$7$1$1;

    invoke-direct {v5, p0}, Lcom/mahaan/hook/x/a$7$1$1;-><init>(Lcom/mahaan/hook/x/a$7$1;)V

    new-instance v7, Lcom/mahaan/hook/x/a$7$1$2;

    invoke-direct {v7, p0}, Lcom/mahaan/hook/x/a$7$1$2;-><init>(Lcom/mahaan/hook/x/a$7$1;)V

    const/4 v8, 0x1

    .line 668
    const-string v1, "\u2715"

    const-string v2, "DEVICE BANNED"

    const-string v6, "EXIT"

    invoke-static/range {v0 .. v8}, Lcom/mahaan/hook/x/a;->showInfoDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;Ljava/lang/String;Landroid/view/View$OnClickListener;Z)V

    return-void

    .line 678
    :cond_59
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->afterBannedCheck(Landroid/app/Activity;)V

    :cond_5c
    :goto_5c
    return-void
.end method
