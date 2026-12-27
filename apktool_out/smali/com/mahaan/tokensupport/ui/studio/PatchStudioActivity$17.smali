.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildModeAndStylerCard(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$baseLabel:Ljava/lang/String;

.field final synthetic val$origPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1231
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->val$origPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->val$baseLabel:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1234
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->val$origPkg:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->deletePatchProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1235
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3800(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1236
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Z

    move-result v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->val$origPkg:Ljava/lang/String;

    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->val$baseLabel:Ljava/lang/String;

    invoke-static {p1, v0, v1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZLjava/lang/String;Ljava/lang/String;)V

    .line 1237
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$17;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const-string p1, "Saved app profile cleared."

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
