.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2677
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2680
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$2;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;

    iget-object v0, v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Save failed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$2;->val$t:Ljava/lang/Throwable;

    .line 2681
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    .line 2680
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 2681
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
