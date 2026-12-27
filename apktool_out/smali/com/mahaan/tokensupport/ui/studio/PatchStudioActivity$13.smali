.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildExpressBarCard(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 1105
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->val$origPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->val$baseLabel:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1108
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$2900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    .line 1113
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    if-nez p1, :cond_0

    .line 1109
    const-string p0, "Build already running \u2014 tap Cancel at top first."

    const/4 p1, 0x0

    invoke-static {v0, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 1110
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1113
    :cond_0
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->val$origPkg:Ljava/lang/String;

    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->val$baseLabel:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v0, v2, p1, v1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZLjava/lang/String;Ljava/lang/String;)V

    .line 1114
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$13;->val$origPkg:Ljava/lang/String;

    invoke-static {p1, p0, v2}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;I)V

    return-void
.end method
