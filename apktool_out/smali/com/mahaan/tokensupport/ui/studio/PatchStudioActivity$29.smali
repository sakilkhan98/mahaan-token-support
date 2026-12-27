.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildOptionsCard(Landroid/content/SharedPreferences;)V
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

    .line 1522
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1525
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6000()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$5902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 1526
    check-cast p1, Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Rotate Device Seed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$5900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1527
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "New clone ID seed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$29;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$5900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1528
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
