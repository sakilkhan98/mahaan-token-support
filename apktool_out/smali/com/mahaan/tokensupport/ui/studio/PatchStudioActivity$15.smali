.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->refreshRecipesBar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1161
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1164
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    .line 1165
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Applied preset: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$15;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p0, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
