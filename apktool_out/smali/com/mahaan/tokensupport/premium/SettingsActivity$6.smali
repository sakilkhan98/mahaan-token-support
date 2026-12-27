.class Lcom/mahaan/tokensupport/premium/SettingsActivity$6;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/SettingsActivity;->addLanguageOption(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$selected:Z


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;ZLjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 620
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    iput-boolean p2, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->val$selected:Z

    iput-object p3, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 623
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->val$selected:Z

    if-nez p1, :cond_22

    .line 624
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->val$code:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->setLanguage(Landroid/content/Context;Ljava/lang/String;)V

    .line 625
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    const-string v1, "language_changed"

    # invokes: Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 626
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->recreate()V

    .line 628
    :cond_22
    return-void
.end method
