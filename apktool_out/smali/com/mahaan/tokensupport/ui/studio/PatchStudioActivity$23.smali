.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1318
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->val$baseLabel:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1321
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z

    .line 1322
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "-"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x5

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1323
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, "com.mahaan.sc"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1324
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1325
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->val$baseLabel:Ljava/lang/String;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4600(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1327
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$23;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    return-void
.end method
