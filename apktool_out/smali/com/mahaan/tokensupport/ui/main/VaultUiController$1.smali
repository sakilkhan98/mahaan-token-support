.class Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showPasteTokenDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$livePreview:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/widget/TextView;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->this$0:Lcom/mahaan/tokensupport/ui/main/VaultUiController;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 5

    if-eqz p1, :cond_0

    .line 100
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 101
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 102
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    const-string v0, "Waiting for token or redirect URL..."

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$act:Landroid/app/Activity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 106
    :cond_1
    const-string v0, "Preview"

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/JwtUtils;->parseOAuthPayload(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p1

    .line 107
    iget-object v0, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v0, :cond_3

    .line 108
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->error:Ljava/lang/String;

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const-string p1, "Invalid URL or JWT"

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 109
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$act:Landroid/app/Activity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_3
    const-wide/16 v1, 0x0

    .line 111
    invoke-virtual {v0, v1, v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v0

    .line 112
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$act:Landroid/app/Activity;

    invoke-static {v1}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 113
    iget-object v2, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v2, v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v1

    .line 114
    iget-object v2, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_4

    const-string v4, "EXPIRED: "

    goto :goto_2

    :cond_4
    const-string v4, "Valid \u2713: "

    :goto_2
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 115
    invoke-virtual {v4}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 116
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_5

    .line 117
    const-string p1, " \u00b7 Client ID OK"

    goto :goto_3

    :cond_5
    const-string p1, " \u00b7 Aud differs"

    :goto_3
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 114
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$livePreview:Landroid/widget/TextView;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;->val$act:Landroid/app/Activity;

    if-eqz v0, :cond_6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result p0

    goto :goto_4

    :cond_6
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result p0

    :goto_4
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
