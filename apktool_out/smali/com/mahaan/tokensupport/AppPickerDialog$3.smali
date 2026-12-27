.class Lcom/mahaan/tokensupport/AppPickerDialog$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;->showLoadedDialog(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$activeTab:[I

.field final synthetic val$adapter:Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;

.field final synthetic val$allApps:Ljava/util/List;

.field final synthetic val$countTv:Landroid/widget/TextView;

.field final synthetic val$filtered:Ljava/util/List;

.field final synthetic val$hideShielded:[Z

.field final synthetic val$rebuildChips:[Ljava/lang/Runnable;

.field final synthetic val$search:Lcom/mahaan/tokensupport/UiKit$SearchBar;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/UiKit$SearchBar;Ljava/util/List;Ljava/util/List;[Z[ILandroid/widget/TextView;Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;[Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 165
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$search:Lcom/mahaan/tokensupport/UiKit$SearchBar;

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$filtered:Ljava/util/List;

    iput-object p3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$allApps:Ljava/util/List;

    iput-object p4, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$hideShielded:[Z

    iput-object p5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$activeTab:[I

    iput-object p6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$countTv:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$adapter:Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;

    iput-object p8, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$rebuildChips:[Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 168
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$search:Lcom/mahaan/tokensupport/UiKit$SearchBar;

    iget-object v0, v0, Lcom/mahaan/tokensupport/UiKit$SearchBar;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 169
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$search:Lcom/mahaan/tokensupport/UiKit$SearchBar;

    iget-object v0, v0, Lcom/mahaan/tokensupport/UiKit$SearchBar;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 170
    :goto_0
    iget-object v2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$filtered:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 171
    iget-object v2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$allApps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 172
    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$hideShielded:[Z

    aget-boolean v5, v5, v4

    if-eqz v5, :cond_2

    iget-boolean v5, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-eqz v5, :cond_2

    goto :goto_1

    .line 175
    :cond_2
    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$activeTab:[I

    aget v4, v5, v4

    if-nez v4, :cond_3

    iget-object v5, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v6, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v5, v6, :cond_3

    goto :goto_1

    :cond_3
    const/4 v5, 0x2

    if-ne v4, v5, :cond_4

    .line 177
    iget-object v5, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v6, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-eq v5, v6, :cond_4

    goto :goto_1

    :cond_4
    const/4 v5, 0x3

    if-ne v4, v5, :cond_5

    .line 179
    iget-object v4, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v5, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-eq v4, v5, :cond_1

    sget-object v5, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v4, v5, :cond_5

    goto :goto_1

    .line 183
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    .line 184
    iget-object v4, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    if-eqz v4, :cond_6

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_6
    move-object v4, v1

    .line 185
    :goto_2
    iget-object v5, v3, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    if-eqz v5, :cond_7

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :cond_7
    move-object v5, v1

    .line 186
    :goto_3
    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v5, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_8

    goto :goto_1

    .line 190
    :cond_8
    iget-object v4, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$filtered:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 192
    :cond_9
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$countTv:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$filtered:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " app"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$filtered:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x1

    if-ne v3, v5, :cond_a

    goto :goto_4

    :cond_a
    const-string v1, "s"

    :goto_4
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$adapter:Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 194
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$3;->val$rebuildChips:[Ljava/lang/Runnable;

    aget-object p0, p0, v4

    if-eqz p0, :cond_b

    .line 195
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_b
    return-void
.end method
