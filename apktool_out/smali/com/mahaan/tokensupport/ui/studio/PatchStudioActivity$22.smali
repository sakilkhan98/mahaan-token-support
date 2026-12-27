.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 1306
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1309
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3902(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Z)Z

    .line 1310
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/util/Set;

    move-result-object v0

    const-string v1, "in.mohalla.sticker"

    invoke-static {p1, v1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4100(Landroid/content/pm/PackageManager;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    .line 1311
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4200(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1312
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, "Sticker Clone"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1313
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 1314
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$22;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    return-void
.end method
