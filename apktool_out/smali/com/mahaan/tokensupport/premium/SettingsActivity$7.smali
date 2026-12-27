.class Lcom/mahaan/tokensupport/premium/SettingsActivity$7;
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

    .line 670
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$7;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 673
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$7;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const/4 v0, 0x1

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->checkUpdates(Z)V
    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$400(Lcom/mahaan/tokensupport/premium/SettingsActivity;Z)V

    .line 674
    return-void
.end method
