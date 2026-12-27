.class Lcom/mahaan/tokensupport/MainActivity$14;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildAppsTab(Landroid/widget/FrameLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 859
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 862
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$3000(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$3002(Lcom/mahaan/tokensupport/MainActivity;Z)Z

    .line 863
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$3000(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    const-string v1, "compact_mode"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 864
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$3100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$3000(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Compact \u2713"

    goto :goto_0

    :cond_0
    const-string v0, "Cards"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$3100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    .line 866
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$3000(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz v0, :cond_1

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v0

    :goto_1
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 v2, 0x8

    .line 867
    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/MainActivity;->access$3200(Lcom/mahaan/tokensupport/MainActivity;I)I

    move-result v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 v3, 0x22

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v2

    .line 865
    invoke-static {v0, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 868
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$3100(Lcom/mahaan/tokensupport/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$3000(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result v0

    .line 869
    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz v0, :cond_2

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v0

    goto :goto_2

    :cond_2
    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v0

    .line 868
    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 870
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$14;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    return-void
.end method
