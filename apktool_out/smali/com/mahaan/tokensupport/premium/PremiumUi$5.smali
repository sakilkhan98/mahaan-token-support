.class Lcom/mahaan/tokensupport/premium/PremiumUi$5;
.super Ljava/lang/Object;
.source "PremiumUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/PremiumUi;->buildGate(Landroid/app/Activity;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$error:Landroid/widget/TextView;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 479
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$input:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$error:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 482
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-nez v0, :cond_b

    const-string v0, ""

    goto :goto_15

    :cond_b
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 483
    :goto_15
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->unlock(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 484
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    const-string v2, "premium_unlocked"

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 485
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->updateGate(Landroid/app/Activity;)V

    .line 486
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->refreshHeaderBadge(Landroid/app/Activity;)V

    .line 487
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_43

    const/4 v0, 0x0

    goto :goto_4d

    :cond_43
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 488
    :goto_4d
    if-eqz v0, :cond_54

    .line 489
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->translateTree(Landroid/app/Activity;Landroid/view/View;)V

    .line 491
    :cond_54
    goto :goto_6d

    .line 492
    :cond_55
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$error:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$a:Landroid/app/Activity;

    const-string v2, "invalid_key"

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 493
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$error:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 494
    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/PremiumUi$5;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 496
    :goto_6d
    return-void
.end method
