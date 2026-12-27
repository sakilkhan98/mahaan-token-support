.class Lcom/mahaan/tokensupport/premium/SettingsActivity$4;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildPremiumPlanCardLegacy(Landroid/widget/LinearLayout;)V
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

    .line 415
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 418
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyInput:Landroid/widget/EditText;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$100(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyInput:Landroid/widget/EditText;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$100(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-nez p1, :cond_15

    goto :goto_24

    :cond_15
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyInput:Landroid/widget/EditText;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$100(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_26

    :cond_24
    :goto_24
    const-string p1, ""

    .line 419
    :goto_26
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/premium/LicenseManager;->unlock(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    .line 422
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    .line 419
    if-eqz p1, :cond_46

    .line 420
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v1, "premium_unlocked"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {p1, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 421
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->recreate()V

    goto :goto_67

    .line 422
    :cond_46
    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyError:Landroid/widget/TextView;
    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$300(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    if-eqz p1, :cond_67

    .line 423
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyError:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$300(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v1, "invalid_key"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    # getter for: Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyError:Landroid/widget/TextView;
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$300(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 426
    :cond_67
    :goto_67
    return-void
.end method
