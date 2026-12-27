.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 673
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 676
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 677
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed reading APK: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->val$t:Ljava/lang/Throwable;

    .line 678
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    .line 677
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 678
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 679
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$7;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_1
    :goto_0
    return-void
.end method
