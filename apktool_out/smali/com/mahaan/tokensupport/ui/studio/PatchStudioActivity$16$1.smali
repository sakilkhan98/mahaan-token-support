.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;)V
    .locals 0

    .line 1178
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    if-nez p2, :cond_0

    .line 1182
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p2, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)Lcom/mahaan/tokensupport/data/CloneRecipe;

    move-result-object p1

    .line 1183
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->saveCloneRecipe(Landroid/content/Context;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    .line 1184
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 1185
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Updated preset: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p0, p0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1186
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1207
    :cond_0
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    .line 1188
    iget-object p2, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    const-string v0, "New recipe name"

    invoke-static {p2, v0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3600(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object p1

    .line 1189
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v0, 0xc

    invoke-static {p2, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result p2

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object v1, v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result v1

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object v3, v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v3, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result v0

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object v3, v3, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v3, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    move-result v2

    invoke-virtual {p1, p2, v1, v0, v2}, Landroid/view/View;->setPadding(IIII)V

    .line 1190
    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p2, p2, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p2}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v0, "Rename Recipe"

    .line 1191
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 1192
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;

    invoke-direct {v0, p0, p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1$1;-><init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;Landroid/widget/EditText;)V

    .line 1193
    const-string p0, "Rename"

    invoke-virtual {p2, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 1204
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 1205
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 1207
    :cond_1
    iget-object p2, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p1, p1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->val$r:Lcom/mahaan/tokensupport/data/CloneRecipe;

    iget-object p1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->deleteCloneRecipe(Landroid/content/Context;Ljava/lang/String;)V

    .line 1208
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16$1;->this$1:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$16;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    return-void
.end method
