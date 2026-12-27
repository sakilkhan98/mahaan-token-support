.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->promptSaveRecipe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$et:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2543
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->val$et:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2546
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->val$et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2547
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 2548
    :cond_0
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Lcom/mahaan/tokensupport/data/CloneRecipe;

    move-result-object p2

    .line 2549
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0, p2}, Lcom/mahaan/tokensupport/TokenVault;->saveCloneRecipe(Landroid/content/Context;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    .line 2550
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 2551
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$49;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const-string p2, "Saved preset: "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
