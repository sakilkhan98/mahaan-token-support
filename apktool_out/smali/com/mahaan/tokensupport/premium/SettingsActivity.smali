.class public Lcom/mahaan/tokensupport/premium/SettingsActivity;
.super Landroid/app/Activity;
.source "SettingsActivity.java"


# static fields
.field private static final MATCH:I = -0x1

.field private static final TELEGRAM_URL:Ljava/lang/String; = "https://t.me/Sharechat_ns_098"

.field private static final WRAP:I = -0x2


# instance fields
.field private keyError:Landroid/widget/TextView;

.field private keyInput:Landroid/widget/EditText;

.field private pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

.field private updateActionBtn:Landroid/widget/TextView;

.field private updateChecking:Z

.field private updateStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateChecking:Z

    return-void
.end method

.method static synthetic access$000(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->confirmDeactivate()V

    return-void
.end method

.method static synthetic access$100(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/EditText;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyInput:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mahaan/tokensupport/premium/SettingsActivity;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyError:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mahaan/tokensupport/premium/SettingsActivity;Z)V
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->checkUpdates(Z)V

    return-void
.end method

.method static synthetic access$500(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mahaan/tokensupport/premium/SettingsActivity;Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;)Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/mahaan/tokensupport/premium/SettingsActivity;)Landroid/widget/TextView;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$802(Lcom/mahaan/tokensupport/premium/SettingsActivity;Z)Z
    .registers 2

    .line 35
    iput-boolean p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateChecking:Z

    return p1
.end method

.method static synthetic access$900(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->openTelegram()V

    return-void
.end method

.method private actionButton(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 7

    .line 270
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 271
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 272
    const/4 p1, 0x2

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 273
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 274
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 275
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 276
    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p3, v1, v2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 277
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 278
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 279
    const/16 p2, 0xe

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 280
    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    const p3, 0x44ffffff    # 2047.9999f

    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    const/4 v1, 0x0

    invoke-direct {p2, p3, p1, v1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 281
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 282
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 283
    return-object v0
.end method

.method private addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;
    .registers 7

    .line 196
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 197
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 198
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 199
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 200
    const/16 p2, 0x14

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 201
    invoke-direct {p0, p4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    invoke-virtual {v1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 202
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 203
    const/16 p2, 0x10

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p3

    const/16 p4, 0xf

    invoke-direct {p0, p4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, p4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    invoke-virtual {v0, p3, v1, p2, p4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 204
    const/4 p2, 0x2

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 205
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 206
    const/4 p3, 0x6

    invoke-direct {p0, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    invoke-direct {p0, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p3

    const/4 v1, 0x0

    invoke-virtual {p2, v1, p4, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 207
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    return-object v0
.end method

.method private addDivider(Landroid/widget/LinearLayout;)V
    .registers 7

    .line 319
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 320
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 321
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 322
    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 323
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    return-void
.end method

.method private addLanguageOption(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 14

    .line 572
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->getLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 573
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 574
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 575
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 576
    const/16 v3, 0xc

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xb

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 578
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 579
    if-eqz v0, :cond_39

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    goto :goto_3d

    :cond_39
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v4

    :goto_3d
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 580
    const/16 v4, 0xe

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 581
    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v0, :cond_50

    move v6, v5

    goto :goto_51

    :cond_50
    move v6, v4

    :goto_51
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    if-eqz v0, :cond_5c

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v7

    goto :goto_60

    :cond_5c
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v7

    :goto_60
    invoke-virtual {v3, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 582
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    const/16 v7, 0x28

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct {v6, v7, v3, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 583
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 584
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 586
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 587
    if-eqz v0, :cond_86

    const-string v6, "\u25cf"

    goto :goto_88

    :cond_86
    const-string v6, "\u25cb"

    :goto_88
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 588
    const/high16 v6, 0x41900000    # 18.0f

    invoke-virtual {v3, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 589
    if-eqz v0, :cond_97

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v6

    goto :goto_9b

    :cond_97
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v6

    :goto_9b
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 590
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 591
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x1a

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 592
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 594
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 595
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 596
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v4, v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 597
    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v4, v8, v2, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 598
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 601
    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 602
    const/high16 p3, 0x41700000    # 15.0f

    invoke-virtual {v4, v5, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 603
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 604
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {v4, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 605
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 608
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    if-eqz v0, :cond_11e

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "  \u00b7  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "language_selected"

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_120

    :cond_11e
    const-string v4, ""

    :goto_120
    invoke-virtual {p4, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 609
    const/high16 p4, 0x41300000    # 11.0f

    invoke-virtual {p3, v5, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 610
    if-eqz v0, :cond_137

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result p4

    goto :goto_13b

    :cond_137
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result p4

    :goto_13b
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 611
    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    invoke-virtual {p3, v2, p4, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 612
    invoke-virtual {v3, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 613
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 615
    const/4 p3, -0x1

    if-eqz v0, :cond_15b

    .line 616
    const-string p4, "\u2713"

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v3

    invoke-direct {p0, p4, v3, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p4

    .line 617
    invoke-virtual {v1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 620
    :cond_15b
    new-instance p4, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;

    invoke-direct {p4, p0, v0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity$6;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;ZLjava/lang/String;)V

    invoke-virtual {v1, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 631
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, p3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 632
    const/4 p3, 0x5

    invoke-direct {p0, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    invoke-direct {p0, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p3

    invoke-virtual {p2, v2, p4, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 633
    invoke-virtual {p1, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 634
    return-void
.end method

.method private addModuleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
    .registers 16

    .line 501
    const/16 v0, 0xc

    const/4 v1, -0x1

    if-nez p6, :cond_9

    .line 502
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addDivider(Landroid/widget/LinearLayout;)V

    goto :goto_1d

    .line 504
    :cond_9
    new-instance p6, Landroid/view/View;

    invoke-direct {p6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 505
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p6, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    invoke-virtual {p1, p6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    :goto_1d
    new-instance p6, Landroid/widget/LinearLayout;

    invoke-direct {p6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 509
    const/4 v2, 0x0

    invoke-virtual {p6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 510
    const/16 v3, 0x30

    invoke-virtual {p6, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 512
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 513
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 514
    const/high16 p2, 0x41880000    # 17.0f

    const/4 v4, 0x2

    invoke-virtual {v3, v4, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 515
    const/16 p2, 0x11

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 516
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 517
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 518
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {p2, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 519
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 520
    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 521
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x26

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v0

    invoke-direct {p2, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    invoke-virtual {p6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 524
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 525
    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 526
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    invoke-direct {v3, v2, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 527
    const/16 v5, 0xb

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v3, v5, v2, v7, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 528
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 531
    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 532
    const/high16 p3, 0x41580000    # 13.5f

    invoke-virtual {v3, v4, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 533
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 534
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 535
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 537
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 538
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 539
    const p4, 0x41333333    # 11.2f

    invoke-virtual {p3, v4, p4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 540
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 541
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    int-to-float p4, p4

    const v0, 0x3f933333    # 1.15f

    invoke-virtual {p3, p4, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 542
    const/4 p4, 0x3

    invoke-direct {p0, p4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    invoke-virtual {p3, v2, p4, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 543
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 544
    invoke-virtual {p6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 546
    if-eqz p7, :cond_e9

    .line 547
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result p2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result p3

    invoke-direct {p0, p5, p2, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    goto :goto_f5

    .line 548
    :cond_e9
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result p2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result p3

    invoke-direct {p0, p5, p2, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    .line 549
    :goto_f5
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 550
    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    iput p4, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 551
    invoke-virtual {p6, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 553
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    return-void
.end method

.method private addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 11

    .line 212
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 213
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 214
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 216
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 217
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    const/high16 p2, 0x41800000    # 16.0f

    const/4 v3, 0x2

    invoke-virtual {v2, v3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 219
    const/16 p2, 0x11

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 220
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 221
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 222
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {p2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 223
    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 224
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 225
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x24

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {p2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 228
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 229
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    const/high16 p3, 0x41780000    # 15.5f

    invoke-virtual {p2, v3, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 231
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 232
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    invoke-direct {p3, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 234
    const/16 v2, 0xa

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {p3, v2, v1, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 235
    invoke-virtual {v0, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    if-eqz p4, :cond_9c

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_9c

    .line 238
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result p2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result p3

    invoke-direct {p0, p4, p2, p3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    :cond_9c
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    return-object v0
.end method

.method private buildAboutCard(Landroid/widget/LinearLayout;)V
    .registers 19

    .line 763
    move-object/from16 v0, p0

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v2

    const/4 v7, 0x1

    move-object/from16 v3, p1

    invoke-direct {v0, v3, v1, v2, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 764
    const-string v2, "about"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\u2728"

    const/4 v8, 0x0

    invoke-direct {v0, v1, v3, v2, v8}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 766
    const-string v2, "app_name"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/16 v6, 0xc

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    move-result-object v2

    .line 767
    const v0, 0x3c23d70a    # 0.01f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 768
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gmail Clone Patch -Token Support  \u00b7  v"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 769
    const-string v2, "about_intro"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/16 v6, 0x9

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 771
    const-string v2, "about_features_title"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/16 v6, 0xc

    const/high16 v3, 0x41480000    # 12.5f

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 772
    nop

    .line 773
    const-string v2, "feature_1"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v2, "feature_2"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v2, "feature_3"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v2, "feature_4"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 774
    const-string v2, "feature_5"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v2, "feature_6"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v2, "feature_7"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v2, "feature_8"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    filled-new-array/range {v9 .. v16}, [Ljava/lang/String;

    move-result-object v9

    .line 776
    const/4 v10, 0x0

    move v11, v10

    :goto_b4
    const/16 v2, 0x8

    if-ge v11, v2, :cond_c8

    .line 777
    aget-object v2, v9, v11

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/high16 v3, 0x41380000    # 11.5f

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 776
    add-int/lit8 v11, v11, 0x1

    goto :goto_b4

    .line 781
    :cond_c8
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 782
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 783
    const/16 v9, 0xe

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    const/16 v11, 0xd

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 784
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 785
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v6

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 786
    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 787
    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0x46

    invoke-static {v0, v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 788
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 789
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v13, -0x2

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 790
    const/16 v4, 0xb

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v10, v4, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 791
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 793
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 794
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\ud83c\udfc6  "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "credits"

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 795
    const/high16 v4, 0x41300000    # 11.0f

    const/4 v14, 0x2

    invoke-virtual {v3, v14, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 796
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 797
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 798
    const v4, 0x3d75c28f    # 0.06f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 799
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 801
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 802
    const-string v4, "credit"

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 803
    const/high16 v4, 0x41780000    # 15.5f

    invoke-virtual {v3, v14, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 804
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 805
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 806
    const/4 v4, 0x5

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v3, v10, v4, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 807
    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f933333    # 1.15f

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 808
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 811
    const-string v2, "telegram_desc"

    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    const/16 v6, 0xa

    const/high16 v3, 0x41380000    # 11.5f

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 812
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 813
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u2708  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "join_telegram"

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 814
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 815
    const/high16 v3, 0x41700000    # 15.0f

    invoke-virtual {v2, v14, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 816
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 817
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 818
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0xdd6127

    const v6, -0xe4733c

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 820
    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 821
    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    const v5, 0x44ffffff    # 2047.9999f

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-direct {v4, v5, v3, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 822
    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 823
    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setElevation(F)V

    .line 824
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setClickable(Z)V

    .line 825
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 826
    new-instance v3, Lcom/mahaan/tokensupport/premium/SettingsActivity$10;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$10;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 832
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 833
    const/16 v4, 0x9

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-direct {v0, v14}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-virtual {v3, v10, v4, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 834
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 835
    return-void
.end method

.method private buildDisclaimerCard(Landroid/widget/LinearLayout;)V
    .registers 12

    .line 838
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 839
    const-string p1, "disclaimer"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "\u26a0\ufe0f"

    invoke-direct {p0, v4, v1, p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 840
    const-string p1, "disclaimer_1"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0xa

    const/high16 v6, 0x41380000    # 11.5f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 841
    const-string p1, "disclaimer_2"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    const/4 v9, 0x7

    invoke-direct/range {v3 .. v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 842
    const-string p1, "disclaimer_3"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    invoke-direct/range {v3 .. v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 843
    return-void
.end method

.method private buildHeader()Landroid/widget/LinearLayout;
    .registers 14

    .line 130
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v0

    .line 131
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 132
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 133
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 134
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 135
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerStart(Landroid/content/Context;)I

    move-result v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->headerEnd(Landroid/content/Context;)I

    move-result v7

    filled-new-array {v6, v7}, [I

    move-result-object v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 136
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 137
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {v1, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 138
    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 140
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    const-string v4, "\u2190"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    const/high16 v4, 0x41b00000    # 22.0f

    const/4 v5, 0x2

    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 143
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 144
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    const/16 v6, 0x11

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 146
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 147
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 148
    const v7, 0x33ffffff

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 149
    const/16 v8, 0x13

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 150
    const/4 v8, 0x1

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v9

    const v10, 0x66ffffff

    invoke-virtual {v6, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 151
    new-instance v9, Landroid/graphics/drawable/RippleDrawable;

    const v11, 0x55ffffff    # 3.518437E13f

    invoke-static {v11}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v11

    const/4 v12, 0x0

    invoke-direct {v9, v11, v6, v12}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 152
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v9, 0x26

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {v6, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    new-instance v6, Lcom/mahaan/tokensupport/premium/SettingsActivity$2;

    invoke-direct {v6, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$2;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 161
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 162
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 164
    const/16 v8, 0xc

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    const/16 v9, 0xa

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v9

    invoke-virtual {v6, v8, v2, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 165
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 168
    const-string v6, "settings"

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 169
    const/high16 v6, 0x41a80000    # 21.0f

    invoke-virtual {v2, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 170
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 171
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 175
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "settings_sub"

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "  \u00b7  v"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {v2, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 177
    const v6, -0x33000001    # -1.3421772E8f

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 182
    if-eqz v0, :cond_142

    .line 183
    const-string v0, "plan_active_chip"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, -0x4d00

    const v3, -0xd4e300

    const/16 v4, -0x1f7e

    invoke-direct {p0, v0, v4, v2, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    goto :goto_14c

    .line 185
    :cond_142
    const-string v0, "plan_locked_chip"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v7, v10, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 187
    :goto_14c
    const/high16 v2, 0x41200000    # 10.0f

    invoke-virtual {v0, v5, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 188
    const v2, 0x3dcccccd    # 0.1f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 189
    const/16 v2, 0x9

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    const/4 v4, 0x5

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v6, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 190
    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setElevation(F)V

    .line 191
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    return-object v1
.end method

.method private buildLanguageCard(Landroid/widget/LinearLayout;)V
    .registers 12

    .line 559
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 560
    const-string p1, "language"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "\ud83c\udf10"

    invoke-direct {p0, v4, v1, p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 561
    const-string p1, "language_desc"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/high16 v6, 0x41380000    # 11.5f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 562
    new-instance p1, Landroid/view/View;

    invoke-direct {p1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 563
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 564
    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    const-string p1, "en"

    const-string v0, "English"

    invoke-direct {p0, v4, p1, v0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addLanguageOption(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 567
    const-string p1, "\u0939\u093f\u0928\u094d\u0926\u0940"

    const-string v0, "Hindi"

    const-string v1, "hi"

    invoke-direct {p0, v4, v1, p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addLanguageOption(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    const-string p1, "\u09ac\u09be\u0982\u09b2\u09be"

    const-string v0, "Bangla"

    const-string v1, "bn"

    invoke-direct {p0, v4, v1, p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addLanguageOption(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 569
    return-void
.end method

.method private buildPremiumPlanCard(Landroid/widget/LinearLayout;)V
    .registers 12

    .line 329
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x2

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 330
    const-string p1, "premium_plan"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "plan_active_chip"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u2713"

    invoke-direct {p0, v4, v1, p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 331
    const-string p1, "premium_unlocked_desc"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/high16 v6, 0x41400000    # 12.0f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 332
    return-void
.end method

.method private buildPremiumPlanCardLegacy(Landroid/widget/LinearLayout;)V
    .registers 15

    .line 335
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v0

    .line 336
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    .line 337
    if-eqz v0, :cond_f

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    goto :goto_13

    :cond_f
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    :goto_13
    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_19

    move v5, v3

    goto :goto_1a

    :cond_19
    move v5, v4

    .line 336
    :goto_1a
    invoke-direct {p0, p1, v1, v2, v5}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 338
    const-string p1, "premium_plan"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 339
    if-eqz v0, :cond_29

    const-string v1, "plan_active_chip"

    goto :goto_2b

    :cond_29
    const-string v1, "plan_locked_chip"

    :goto_2b
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 338
    const-string v2, "\ud83d\udc51"

    invoke-direct {p0, v7, v2, p1, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 340
    if-eqz v0, :cond_39

    const-string p1, "premium_unlocked_desc"

    goto :goto_3b

    :cond_39
    const-string p1, "premium_locked_desc"

    :goto_3b
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v8, p1

    .line 341
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v10

    .line 340
    const/high16 v9, 0x41400000    # 12.0f

    const/4 v11, 0x0

    const/16 v12, 0x8

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 343
    const p1, 0x3d75c28f    # 0.06f

    const/16 v1, 0xc

    const/4 v2, -0x2

    const/4 v5, -0x1

    const/16 v6, 0xe

    const/4 v8, 0x0

    if-eqz v0, :cond_15a

    .line 344
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 345
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 346
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v11

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v9, v10, v11, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 347
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    .line 348
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v10

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v11

    filled-new-array {v10, v11}, [I

    move-result-object v10

    invoke-direct {v1, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 349
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v1, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 350
    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    const/16 v9, 0x50

    invoke-static {p0, v9}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v1, v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 351
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 353
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 354
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\ud83d\udd11  "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v9, "active_key_label"

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 355
    const/high16 v6, 0x41280000    # 10.5f

    invoke-virtual {v1, v3, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 356
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 357
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 358
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 359
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 361
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 362
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->getMaskedKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {p1, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 364
    sget-object v1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p1, v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 365
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 366
    const v1, 0x3d4ccccd    # 0.05f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 367
    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {p1, v8, v3, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 368
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 370
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 371
    const/16 v3, 0xb

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {p1, v8, v3, v8, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 372
    invoke-virtual {v7, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u26d4  "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "deactivate_key"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v1

    invoke-direct {p0, p1, v0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->actionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 375
    new-instance v0, Lcom/mahaan/tokensupport/premium/SettingsActivity$3;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$3;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 382
    const/16 v1, 0xa

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v8, v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 383
    invoke-virtual {v7, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    goto/16 :goto_25e

    .line 385
    :cond_15a
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 386
    const-string v9, "key_hint"

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 387
    const/16 v9, 0x6e

    invoke-static {p0, v9}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 388
    const/high16 v9, 0x41700000    # 15.0f

    invoke-virtual {v0, v3, v9}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 389
    sget-object v9, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, v9, v4}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 390
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setTextColor(I)V

    .line 391
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 392
    const v9, 0x81001

    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setInputType(I)V

    .line 393
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setLetterSpacing(F)V

    .line 394
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v11

    invoke-virtual {v0, p1, v9, v10, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 395
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 396
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v9

    invoke-virtual {p1, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 397
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {p1, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 398
    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    const/16 v6, 0x5a

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {p1, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 399
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 400
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 401
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v4

    invoke-virtual {p1, v8, v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 402
    invoke-virtual {v7, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    iput-object v0, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyInput:Landroid/widget/EditText;

    .line 405
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 406
    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {p1, v3, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 407
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 408
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 409
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v0

    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {p1, v0, v6, v3, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 410
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 412
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->keyError:Landroid/widget/TextView;

    .line 414
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\ud83d\udd13  "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "unlock_premium"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, -0x4d00

    const v3, -0xd4e300

    const/16 v4, -0x1f7e

    invoke-direct {p0, p1, v4, v0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->gradientButton(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p1

    .line 415
    new-instance v0, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$4;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 429
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, v8, v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 430
    invoke-virtual {v7, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    const-string p1, "key_help"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v10

    const/4 v11, 0x0

    const/16 v12, 0xa

    const/high16 v9, 0x41300000    # 11.0f

    move-object v6, p0

    invoke-direct/range {v6 .. v12}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    move-result-object p1

    .line 433
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 435
    :goto_25e
    return-void
.end method

.method private buildRoot()Landroid/widget/LinearLayout;
    .registers 10

    .line 85
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 86
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 87
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 88
    new-instance v2, Lcom/mahaan/tokensupport/premium/SettingsActivity$1;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$1;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 98
    invoke-direct {p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildHeader()Landroid/widget/LinearLayout;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 102
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 103
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 104
    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 105
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    const/16 v1, 0xe

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    const/16 v7, 0xc

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    const/16 v8, 0x1c

    invoke-direct {p0, v8}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    invoke-virtual {v3, v6, v7, v1, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 111
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildPremiumPlanCard(Landroid/widget/LinearLayout;)V

    .line 112
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildStatusCard(Landroid/widget/LinearLayout;)V

    .line 113
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildLanguageCard(Landroid/widget/LinearLayout;)V

    .line 114
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildUpdatesCard(Landroid/widget/LinearLayout;)V

    .line 115
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildAboutCard(Landroid/widget/LinearLayout;)V

    .line 116
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildDisclaimerCard(Landroid/widget/LinearLayout;)V

    .line 118
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "made_with"

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "\n"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "app_name"

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "  \u00b7  v"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 121
    const/high16 v2, 0x41300000    # 11.0f

    const/4 v6, 0x2

    invoke-virtual {v1, v6, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 122
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const v6, 0x3f933333    # 1.15f

    invoke-virtual {v1, v2, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 124
    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v6

    const/16 v7, 0x10

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v6, v7, v8, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 125
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    return-object v0
.end method

.method private buildStatusCard(Landroid/widget/LinearLayout;)V
    .registers 14

    .line 455
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v0

    .line 456
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v2

    const/4 v3, 0x1

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 457
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 458
    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 459
    const/16 v2, 0x10

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 461
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 462
    const-string v4, "\u2713"

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    const/high16 v4, 0x41a00000    # 20.0f

    const/4 v6, 0x2

    invoke-virtual {v2, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 464
    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 465
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 466
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x24

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v7

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 467
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 469
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 470
    const-string v4, "premium_status"

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 471
    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v2, v6, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 472
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 473
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 474
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v4, v1, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 475
    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v9, v1, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 476
    invoke-virtual {p1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    if-eqz v0, :cond_95

    .line 480
    const-string v1, "premium_edition"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, -0xc33

    const v4, -0x75a600

    invoke-direct {p0, v1, v2, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    goto :goto_a7

    .line 482
    :cond_95
    const-string v1, "locked_edition"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    invoke-direct {p0, v1, v2, v4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 484
    :goto_a7
    const/high16 v2, 0x41180000    # 9.5f

    invoke-virtual {v1, v6, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 485
    const v2, 0x3d75c28f    # 0.06f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 486
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 487
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    if-eqz v0, :cond_c3

    const-string p1, "premium_status_desc"

    goto :goto_c5

    :cond_c3
    const-string p1, "locked_status_desc"

    :goto_c5
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    move-object v6, p1

    .line 490
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v8

    .line 489
    const/high16 v7, 0x41400000    # 12.0f

    const/4 v9, 0x0

    const/16 v10, 0x8

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 492
    const-string p1, "dialogue_killer"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string p1, "dialogue_killer_desc"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 493
    const-string p1, "active"

    const-string v1, "plan_locked_chip"

    if-eqz v0, :cond_ee

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_f2

    :cond_ee
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_f2
    move-object v9, v2

    .line 492
    xor-int/lit8 v11, v0, 0x1

    const-string v6, "\ud83d\udee1\ufe0f"

    const/4 v10, 0x1

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addModuleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 494
    const-string v2, "protection"

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "protection_desc"

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 495
    if-eqz v0, :cond_10f

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_113

    :cond_10f
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_113
    move-object v9, p1

    .line 494
    xor-int/lit8 v11, v0, 0x1

    const-string v6, "\ud83d\udd10"

    const/4 v10, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addModuleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 496
    const-string p1, "token_support"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string p1, "token_support_desc"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 497
    const-string p1, "ready"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 496
    const-string v6, "\ud83d\udd11"

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v11}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addModuleRow(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V

    .line 498
    return-void
.end method

.method private buildUpdatesCard(Landroid/widget/LinearLayout;)V
    .registers 13

    .line 639
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addCard(Landroid/widget/LinearLayout;III)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 640
    const-string p1, "app_updates"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "GitHub"

    const-string v1, "\u2601\ufe0f"

    invoke-direct {p0, v4, v1, p1, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->addSectionHeader(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    .line 641
    const-string p1, "app_updates_desc"

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    const/4 v8, 0x0

    const/16 v9, 0x8

    const/high16 v6, 0x41380000    # 11.5f

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;

    .line 643
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 644
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 645
    const/16 v1, 0x10

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 646
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 647
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "current_version"

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":  v"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 648
    const/high16 v5, 0x41480000    # 12.5f

    const/4 v6, 0x2

    invoke-virtual {v3, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 649
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 650
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 651
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v0, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 652
    invoke-virtual {p1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 654
    const-string v5, "sakilkhan98/mahaan-token-support"

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 655
    const/high16 v5, 0x41200000    # 10.0f

    invoke-virtual {v3, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 656
    sget-object v5, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 657
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 658
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 659
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 660
    const/16 v9, 0xb

    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v10

    invoke-virtual {v3, v0, v10, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 661
    invoke-virtual {v4, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 663
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    .line 664
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    const-string v3, "update_idle"

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 665
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    const/high16 v3, 0x41380000    # 11.5f

    invoke-virtual {p1, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 666
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 667
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f947ae1    # 1.16f

    invoke-virtual {p1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 668
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-virtual {p1, v0, v3, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 669
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 672
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 673
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 675
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u21bb  "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "check_updates"

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v6

    invoke-direct {p0, v1, v3, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->actionButton(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 676
    new-instance v3, Lcom/mahaan/tokensupport/premium/SettingsActivity$7;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$7;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 682
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 683
    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 685
    const-string v1, "update_now"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, -0x4d00

    const v6, -0xd4e300

    const/16 v10, -0x1f7e

    invoke-direct {p0, v1, v10, v3, v6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->gradientButton(Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    .line 686
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 687
    iget-object v1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    new-instance v3, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;

    invoke-direct {v3, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$8;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 695
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 696
    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v2, v0, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 697
    iget-object v2, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 699
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 700
    invoke-direct {p0, v9}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v0, v2, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 701
    invoke-virtual {v4, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 702
    return-void
.end method

.method private checkUpdates(Z)V
    .registers 3

    .line 705
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateChecking:Z

    if-eqz p1, :cond_5

    .line 706
    return-void

    .line 708
    :cond_5
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateChecking:Z

    .line 709
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pendingUpdate:Lcom/mahaan/tokensupport/premium/UpdateManager$UpdateInfo;

    .line 710
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    if-eqz p1, :cond_16

    .line 711
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateActionBtn:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 713
    :cond_16
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    if-eqz p1, :cond_25

    .line 714
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity;->updateStatus:Landroid/widget/TextView;

    const-string v0, "update_checking"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 716
    :cond_25
    new-instance p1, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;

    invoke-direct {p1, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$9;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/UpdateManager;->check(Landroid/content/Context;Lcom/mahaan/tokensupport/premium/UpdateManager$Callback;)V

    .line 758
    return-void
.end method

.method private confirmDeactivate()V
    .registers 4

    .line 438
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 439
    const-string v1, "deactivate_title"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 440
    const-string v1, "deactivate_msg"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 441
    const-string v1, "deactivate"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/premium/SettingsActivity$5;

    invoke-direct {v2, p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity$5;-><init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 448
    const-string v1, "Cancel"

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 449
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 450
    return-void
.end method

.method private dp(I)I
    .registers 3

    .line 77
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private gradientButton(Ljava/lang/String;III)Landroid/widget/TextView;
    .registers 9

    .line 287
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 288
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    const/high16 p1, 0x41680000    # 14.5f

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 290
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 291
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 292
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 293
    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p4

    const/16 v2, 0xd

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, p4, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 294
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object p4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p2, p3}, [I

    move-result-object p2

    invoke-direct {p1, p4, p2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 296
    const/16 p2, 0xf

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 297
    new-instance p2, Landroid/graphics/drawable/RippleDrawable;

    const p3, 0x44ffffff    # 2047.9999f

    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    const/4 p4, 0x0

    invoke-direct {p2, p3, p1, p4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 298
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setElevation(F)V

    .line 299
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 300
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 301
    return-object v0
.end method

.method private openTelegram()V
    .registers 4

    .line 847
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "https://t.me/Sharechat_ns_098"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 848
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 849
    invoke-virtual {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    .line 852
    goto :goto_25

    .line 850
    :catchall_16
    move-exception v0

    .line 851
    const-string v0, "telegram_error"

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 853
    :goto_25
    return-void
.end method

.method private paragraph(Landroid/widget/LinearLayout;Ljava/lang/String;FIZI)Landroid/widget/TextView;
    .registers 8

    .line 305
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 306
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    const/4 p2, 0x2

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 308
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 309
    if-eqz p5, :cond_16

    .line 310
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 312
    :cond_16
    const/4 p2, 0x1

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    const p3, 0x3f970a3d    # 1.18f

    invoke-virtual {v0, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 313
    invoke-direct {p0, p6}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    const/4 p3, 0x0

    invoke-virtual {v0, p3, p2, p3, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 314
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 p4, -0x2

    invoke-direct {p2, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 315
    return-object v0
.end method

.method private pill(Ljava/lang/String;II)Landroid/widget/TextView;
    .registers 7

    .line 245
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 246
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 247
    const/4 p1, 0x2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 248
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 249
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 250
    const p1, 0x3d4ccccd    # 0.05f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 251
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 252
    const/16 p1, 0x9

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p3

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result v1

    invoke-virtual {v0, p3, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 253
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 254
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 255
    const/16 p2, 0x14

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 256
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 257
    return-object v0
.end method

.method private pill(Ljava/lang/String;III)Landroid/widget/TextView;
    .registers 6

    .line 261
    invoke-direct {p0, p1, p2, p4}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->pill(Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    .line 262
    new-instance p4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p2, p3}, [I

    move-result-object p2

    invoke-direct {p4, v0, p2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 264
    const/16 p2, 0x14

    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p4, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 265
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 266
    return-object p1
.end method

.method private tr(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 81
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 49
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->applyActivityTheme(Landroid/app/Activity;)V

    .line 50
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 51
    const-string p1, "settings"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->setTitle(Ljava/lang/CharSequence;)V

    .line 52
    invoke-direct {p0}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->buildRoot()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->setContentView(Landroid/view/View;)V

    .line 53
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_20

    .line 54
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->checkUpdates(Z)V

    .line 56
    :cond_20
    return-void
.end method

.method protected onPause()V
    .registers 2

    .line 70
    :try_start_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityPaused(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_4

    .line 72
    goto :goto_5

    .line 71
    :catchall_4
    move-exception v0

    .line 73
    :goto_5
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 74
    return-void
.end method

.method protected onResume()V
    .registers 2

    .line 60
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 62
    :try_start_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->onActivityResumed(Landroid/app/Activity;)V
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    .line 64
    goto :goto_8

    .line 63
    :catchall_7
    move-exception v0

    .line 65
    :goto_8
    return-void
.end method
