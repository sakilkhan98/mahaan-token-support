.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    if-nez p2, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 238
    const-string v0, "com.mahaan.tokensupport.ACTION_BUILD_EVENT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 239
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/content/Intent;)V

    return-void

    .line 240
    :cond_1
    const-string v0, "com.mahaan.tokensupport.ACTION_INSTALL_EVENT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 241
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$1;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method
