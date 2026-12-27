.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$1;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;)V
    .locals 0

    .line 2669
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2672
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$50;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const-string v0, "Saved APK to selected location!"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 2673
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
