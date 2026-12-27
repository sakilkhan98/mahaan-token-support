.class Lcom/mahaan/tokensupport/premium/SettingsActivity$8;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildUpdatesCard(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 687
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 690
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$500(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    move-result-object p1

    if-eqz p1, :cond_1f

    .line 691
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;
    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$500(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;
    invoke-static {v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;
    invoke-static {v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$700(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Lcom/mahaan/tokensupport/premium/UpdateManager;->startUpdate(Landroid/app/Activity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 693
    :cond_1f
    return-void
.end method
