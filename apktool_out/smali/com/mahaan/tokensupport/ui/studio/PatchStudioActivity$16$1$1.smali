.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;

.field final synthetic val$ren:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1193
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->this$2:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->val$ren:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1196
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->val$ren:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1197
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->this$2:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p2, p2, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 1198
    :cond_0
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->this$2:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object v0, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p2, p2, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-static {v0, p2}, Lcom/mahaan/tokensupport/TokenVault;->deleteCloneRecipe(Landroid/content/Context;Ljava/lang/String;)V

    .line 1199
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->this$2:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object v0, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iput-object p1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    .line 1200
    iget-object p1, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->saveCloneRecipe(Landroid/content/Context;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    .line 1201
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;->this$2:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    :cond_1
    :goto_0
    return-void
.end method
