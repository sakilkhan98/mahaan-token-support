.class public final Lcom/mahaan/tokensupport/BottomSheets;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;,
        Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;,
        Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addAccountRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/Runnable;)V
    .locals 10

    .line 417
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 418
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 419
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p5, :cond_0

    .line 421
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowActive(Landroid/content/Context;)I

    move-result v3

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v3

    :goto_0
    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x1a

    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v5

    .line 420
    invoke-static {v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0xa

    .line 422
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x9

    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/view/View;->setPadding(IIII)V

    .line 423
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x2

    .line 425
    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v4, v2, v7, v2, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 426
    new-instance v7, Lcom/mahaan/tokensupport/BottomSheets$21;

    move-object/from16 v8, p8

    invoke-direct {v7, v8}, Lcom/mahaan/tokensupport/BottomSheets$21;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v7, 0x24

    move/from16 v8, p6

    move/from16 v9, p7

    .line 433
    invoke-static {p0, p2, v8, v9, v7}, Lcom/mahaan/tokensupport/UiKit;->circleAvatar(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object p2

    .line 434
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-direct {v8, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 435
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v8, v2, v2, v3, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 436
    invoke-virtual {p2, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 437
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 439
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 440
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 441
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 443
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41580000    # 13.5f

    .line 444
    invoke-virtual {v2, v5, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 445
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 446
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 447
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 449
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 450
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41300000    # 11.0f

    .line 451
    invoke-virtual {p3, v5, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 452
    const-string v2, "Expired"

    invoke-virtual {p4, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v0

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v0

    :goto_1
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 453
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 454
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz p5, :cond_2

    .line 457
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result p2

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result p3

    const-string v0, "Selected"

    invoke-static {p0, v0, p2, p3}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 459
    :cond_2
    invoke-virtual {p1, v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static addDockButton(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;IILjava/lang/Runnable;)V
    .locals 5

    .line 209
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 210
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 211
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xc

    .line 212
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, -0x1

    if-ne p5, v3, :cond_0

    const v3, 0x33ffffff

    goto :goto_0

    :cond_0
    const/16 v3, 0x22

    .line 213
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v3

    .line 212
    :goto_0
    invoke-static {p4, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object p4

    invoke-virtual {v0, p4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p4, 0x8

    .line 214
    invoke-static {p0, p4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xb

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, p4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result p4

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v0, v2, v4, p4, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 215
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p4, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 216
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v2, 0x6

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p4, v2, v1, v1, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 217
    :cond_1
    new-instance v2, Lcom/mahaan/tokensupport/BottomSheets$15;

    invoke-direct {v2, p6}, Lcom/mahaan/tokensupport/BottomSheets$15;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 221
    new-instance p6, Landroid/widget/ImageView;

    invoke-direct {p6, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 222
    invoke-virtual {p6, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 223
    invoke-virtual {p6, p5}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 224
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x10

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-direct {p2, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x5

    .line 225
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p2, v1, v1, v2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 226
    invoke-virtual {v0, p6, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 229
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    const/high16 p3, 0x41480000    # 12.5f

    .line 230
    invoke-virtual {p2, p0, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 231
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 232
    invoke-virtual {p2, p5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 233
    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 234
    invoke-virtual {p1, v0, p4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V
    .locals 10

    .line 358
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 359
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 360
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 361
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v3

    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x1a

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v3, v5, v6}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0x8

    .line 362
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v1, v5, v6, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 363
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v6, 0x2

    .line 365
    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v5, v2, v8, v2, v9}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 366
    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$20;

    move-object/from16 v9, p8

    invoke-direct {v8, v9}, Lcom/mahaan/tokensupport/BottomSheets$20;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 373
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 374
    invoke-virtual {v8, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    move/from16 p2, p6

    .line 375
    invoke-virtual {v8, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    const/16 p2, 0xa

    .line 376
    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-static {p5, p2, v2, v2}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v8, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p2, 0x22

    .line 377
    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result p2

    .line 378
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 379
    invoke-virtual {v8, v3, v3, v3, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 380
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 381
    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result p2

    invoke-virtual {v3, v2, v2, p2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 382
    invoke-virtual {v8, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 385
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 386
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 387
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 389
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 390
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p3, 0x41600000    # 14.0f

    .line 391
    invoke-virtual {v2, v6, p3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 392
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p7, :cond_0

    .line 393
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result p3

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result p3

    :goto_0
    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 394
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz p4, :cond_1

    .line 396
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_1

    .line 397
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 398
    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41300000    # 11.0f

    .line 399
    invoke-virtual {p3, v6, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 400
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 401
    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 403
    :cond_1
    invoke-virtual {v1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 404
    invoke-virtual {p1, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 463
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;",
            "Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p4

    move-object/from16 v1, p6

    .line 245
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 246
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    new-array v11, v2, [Landroid/app/Dialog;

    const/4 v12, 0x0

    if-eqz p3, :cond_2

    if-eqz v0, :cond_1

    .line 250
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move v7, v12

    goto :goto_1

    :cond_1
    :goto_0
    move v7, v2

    .line 254
    :goto_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v8

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v9

    new-instance v10, Lcom/mahaan/tokensupport/BottomSheets$16;

    invoke-direct {v10, v11, v1}, Lcom/mahaan/tokensupport/BottomSheets$16;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V

    .line 251
    const-string v4, "G"

    const-string v5, "Follow Global Active Account"

    const-string v6, "Uses whichever Gmail you last activated"

    move-object v2, p0

    invoke-static/range {v2 .. v10}, Lcom/mahaan/tokensupport/BottomSheets;->addAccountRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/Runnable;)V

    .line 260
    :cond_2
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 261
    invoke-static {v2}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v4

    .line 262
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    .line 263
    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayWithNickname()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v8, 0x0

    .line 264
    invoke-virtual {v2, v8, v9}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 265
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "Expired ("

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_3
    move-object v6, v2

    goto :goto_4

    .line 266
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " (valid)"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    .line 268
    :goto_4
    invoke-static {v4}, Lcom/mahaan/tokensupport/UiKit;->avatarBgForKey(Ljava/lang/String;)I

    move-result v8

    invoke-static {v4}, Lcom/mahaan/tokensupport/UiKit;->avatarFgForKey(Ljava/lang/String;)I

    move-result v9

    new-instance v10, Lcom/mahaan/tokensupport/BottomSheets$17;

    invoke-direct {v10, v11, v1, v4}, Lcom/mahaan/tokensupport/BottomSheets$17;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;Ljava/lang/String;)V

    move-object v2, p0

    .line 267
    invoke-static/range {v2 .. v10}, Lcom/mahaan/tokensupport/BottomSheets;->addAccountRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/Runnable;)V

    goto :goto_2

    :cond_4
    move-object/from16 v4, p2

    .line 274
    invoke-static {p0, p1, v4, v3}, Lcom/mahaan/tokensupport/UiKit;->showBottomSheet(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object p0

    aput-object p0, v11, v12

    return-void
.end method

.method public static showAppActions(Landroid/content/Context;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIZLcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v11, p6

    move-object/from16 v12, p8

    .line 62
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 63
    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 65
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    .line 66
    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 67
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 68
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v2

    const/16 v3, 0xe

    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v5

    invoke-static {v2, v3, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v2, 0xa

    .line 69
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 70
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    .line 72
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v15, v15, v15, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 73
    invoke-virtual {v13, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    iget-object v3, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    const/16 v4, 0x2c

    invoke-static {v0, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v3

    .line 76
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v0, v4}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 77
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v6, v15, v15, v2, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 78
    invoke-virtual {v3, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 79
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 81
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v3, v15, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 84
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 85
    iget-object v4, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x41700000    # 15.0f

    const/4 v5, 0x2

    .line 86
    invoke-virtual {v3, v5, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 87
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 88
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 91
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    iget-object v4, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "  \u00b7  v"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    const-string v4, ""

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 93
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 94
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 95
    invoke-virtual {v4, v5, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 96
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 97
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 98
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 101
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 102
    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 103
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    .line 105
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v15, v15, v15, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 106
    invoke-virtual {v13, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-array v2, v14, [Landroid/app/Dialog;

    move/from16 v17, v4

    .line 111
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    move/from16 v16, v6

    new-instance v6, Lcom/mahaan/tokensupport/BottomSheets$1;

    invoke-direct {v6, v2, v12}, Lcom/mahaan/tokensupport/BottomSheets$1;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    move-object v3, v2

    const v2, 0x7f01000f

    move-object/from16 v18, v3

    .line 110
    const-string v3, "Open"

    move/from16 v19, v5

    const/4 v5, -0x1

    move-object/from16 v14, v18

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->addDockButton(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;IILjava/lang/Runnable;)V

    .line 115
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    new-instance v6, Lcom/mahaan/tokensupport/BottomSheets$2;

    invoke-direct {v6, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$2;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f010016

    .line 114
    const-string v3, "Switch"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->addDockButton(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;IILjava/lang/Runnable;)V

    .line 118
    iget-boolean v0, v7, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-nez v0, :cond_1

    .line 120
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    new-instance v6, Lcom/mahaan/tokensupport/BottomSheets$3;

    invoke-direct {v6, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$3;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f010002

    .line 119
    const-string v3, "+1 Clone"

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/BottomSheets;->addDockButton(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;IILjava/lang/Runnable;)V

    goto :goto_1

    :cond_1
    move-object/from16 v0, p0

    .line 126
    :goto_1
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 127
    invoke-virtual {v1, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 128
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    .line 130
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v2, v15, v15, v15, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 131
    invoke-virtual {v13, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p7, :cond_2

    .line 133
    const-string v2, "\u2605 Favorited"

    goto :goto_2

    :cond_2
    const-string v2, "\u2606 Favorite"

    :goto_2
    if-eqz p7, :cond_3

    .line 134
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v3

    goto :goto_3

    :cond_3
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    :goto_3
    if-eqz p7, :cond_4

    .line 135
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v4

    goto :goto_4

    :cond_4
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    .line 133
    :goto_4
    invoke-static {v0, v1, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/BottomSheets$4;

    invoke-direct {v3, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$4;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    .line 136
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz p5, :cond_5

    .line 139
    const-string v2, "\u2713 Ask Gmail"

    goto :goto_5

    :cond_5
    const-string v2, "Ask Gmail"

    :goto_5
    if-eqz p5, :cond_6

    .line 140
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    goto :goto_6

    :cond_6
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    :goto_6
    if-eqz p5, :cond_7

    .line 141
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    goto :goto_7

    :cond_7
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    .line 139
    :goto_7
    invoke-static {v0, v1, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/BottomSheets$5;

    invoke-direct {v3, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$5;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    .line 142
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x2

    if-ne v11, v2, :cond_8

    .line 145
    const-string v3, "\u21bb Auto-Pool"

    move-object v4, v3

    const/4 v3, 0x1

    goto :goto_8

    :cond_8
    const/4 v3, 0x1

    if-ne v11, v3, :cond_9

    .line 146
    const-string v4, "\u2713 Fallback"

    goto :goto_8

    :cond_9
    const-string v4, "Strict Pool"

    :goto_8
    if-ne v11, v2, :cond_a

    .line 147
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v5

    goto :goto_9

    :cond_a
    if-ne v11, v3, :cond_b

    .line 148
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v5

    goto :goto_9

    :cond_b
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    :goto_9
    if-ne v11, v2, :cond_c

    .line 149
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v2

    goto :goto_a

    :cond_c
    if-ne v11, v3, :cond_d

    .line 150
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    goto :goto_a

    :cond_d
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v2

    .line 151
    :goto_a
    invoke-static {v0, v1, v4, v5, v2}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/BottomSheets$6;

    invoke-direct {v3, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$6;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    .line 152
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    if-eqz v10, :cond_f

    .line 155
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_b

    :cond_e
    const-string v2, "#"

    invoke-virtual {v2, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_c

    :cond_f
    :goto_b
    const-string v2, "# Workspace"

    :goto_c
    if-eqz v10, :cond_11

    .line 157
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_10

    goto :goto_d

    :cond_10
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    goto :goto_e

    :cond_11
    :goto_d
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    :goto_e
    if-eqz v10, :cond_13

    .line 158
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_12

    goto :goto_f

    :cond_12
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    goto :goto_10

    :cond_13
    :goto_f
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v4

    .line 156
    :goto_10
    invoke-static {v0, v1, v2, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/BottomSheets$7;

    invoke-direct {v2, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$7;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    .line 159
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    const-string v10, "Pinned: "

    if-eqz v8, :cond_14

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v10, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_11
    move-object v4, v1

    goto :goto_12

    :cond_14
    const-string v1, "Follow global active account"

    goto :goto_11

    .line 165
    :goto_12
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$8;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$8;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f01000c

    .line 163
    const-string v3, "Pin Specific Gmail Account"

    const/4 v7, 0x0

    move-object v1, v13

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    if-eqz v9, :cond_15

    .line 170
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {v10, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_13
    move-object v4, v0

    goto :goto_14

    :cond_15
    const-string v0, "Follow active Client ID"

    goto :goto_13

    .line 171
    :goto_14
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$9;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$9;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f010006

    .line 169
    const-string v3, "OAuth Client ID"

    const/4 v7, 0x0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    .line 177
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$10;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$10;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f01000e

    .line 175
    const-string v3, "Patch & Icon Studio"

    const-string v4, "Customize options, icon tint/badge, conflicts & rebuild"

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    .line 183
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$11;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$11;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f01000b

    .line 181
    const-string v3, "Add Home Screen Shortcut"

    const-string v4, "Pin direct launch icon to your launcher"

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    .line 189
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$12;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$12;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f010005

    .line 187
    const-string v3, "Export / Share Installed APK"

    const-string v4, "Save or send clean APK copy from this phone"

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    .line 195
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v5

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$13;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$13;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f010012

    .line 193
    const-string v3, "APK Doctor & App Info"

    const-string v4, "Live token/hook/Client ID check & Android system settings"

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    .line 200
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v5

    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v6

    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$14;

    invoke-direct {v8, v14, v12}, Lcom/mahaan/tokensupport/BottomSheets$14;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V

    const v2, 0x7f010003

    .line 199
    const-string v3, "Uninstall App"

    const/4 v4, 0x0

    const/4 v7, 0x1

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    const/4 v2, 0x0

    .line 204
    invoke-static {v0, v2, v2, v1}, Lcom/mahaan/tokensupport/UiKit;->showBottomSheet(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    aput-object v0, v14, v15

    return-void
.end method

.method public static showBrowserPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$BrowserOption;",
            ">;",
            "Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v9, p3

    move-object/from16 v10, p5

    .line 284
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 285
    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 286
    new-array v12, v11, [Landroid/app/Dialog;

    const/4 v13, 0x0

    if-eqz v9, :cond_1

    .line 288
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    move v2, v13

    goto :goto_1

    :cond_1
    :goto_0
    move v2, v11

    :goto_1
    if-eqz v2, :cond_2

    .line 290
    const-string v3, "Currently active"

    :goto_2
    move-object v4, v3

    goto :goto_3

    :cond_2
    const-string v3, "Auto-pick best installed browser"

    goto :goto_2

    :goto_3
    if-eqz v2, :cond_3

    .line 291
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    :goto_4
    move v5, v3

    goto :goto_5

    :cond_3
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v3

    goto :goto_4

    :goto_5
    if-eqz v2, :cond_4

    .line 292
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    :goto_6
    move v6, v2

    goto :goto_7

    :cond_4
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v2

    goto :goto_6

    :goto_7
    new-instance v8, Lcom/mahaan/tokensupport/BottomSheets$18;

    invoke-direct {v8, v12, v10}, Lcom/mahaan/tokensupport/BottomSheets$18;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V

    const v2, 0x7f01000b

    .line 289
    const-string v3, "System Default Browser"

    const/4 v7, 0x0

    invoke-static/range {v0 .. v8}, Lcom/mahaan/tokensupport/BottomSheets;->addSheetVectorAction(Landroid/content/Context;Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;IIZLjava/lang/Runnable;)V

    .line 297
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;

    .line 298
    iget-object v4, v3, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 299
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 300
    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 301
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v4, :cond_5

    .line 303
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowActive(Landroid/content/Context;)I

    move-result v6

    goto :goto_9

    :cond_5
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v6

    :goto_9
    const/16 v7, 0xc

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x1a

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v8

    .line 302
    invoke-static {v6, v7, v8}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v6, 0xa

    .line 304
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0x8

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-virtual {v5, v7, v14, v15, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 305
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v14, -0x2

    invoke-direct {v7, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x2

    .line 307
    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v7, v13, v15, v13, v14}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 308
    new-instance v14, Lcom/mahaan/tokensupport/BottomSheets$19;

    invoke-direct {v14, v12, v10, v3}, Lcom/mahaan/tokensupport/BottomSheets$19;-><init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;Lcom/mahaan/tokensupport/AppScanner$BrowserOption;)V

    invoke-virtual {v5, v14}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 316
    iget-object v14, v3, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->packageName:Ljava/lang/String;

    const/16 v15, 0x24

    invoke-static {v0, v14, v15}, Lcom/mahaan/tokensupport/UiKit;->asyncAppIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v14

    .line 317
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v15

    invoke-direct {v8, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 318
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/BottomSheets;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v8, v13, v13, v6, v13}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 319
    invoke-virtual {v14, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 320
    invoke-virtual {v5, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 322
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 323
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 324
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v11, v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    iget-object v14, v3, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->label:Ljava/lang/String;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v14, 0x41580000    # 13.5f

    const/4 v15, 0x2

    .line 327
    invoke-virtual {v11, v15, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 328
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 329
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 330
    invoke-virtual {v6, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 332
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 333
    iget-object v3, v3, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->packageName:Ljava/lang/String;

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 334
    invoke-virtual {v11, v15, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 335
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 336
    invoke-virtual {v6, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 337
    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v4, :cond_6

    .line 340
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v6, "Active"

    invoke-static {v0, v6, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 342
    :cond_6
    invoke-virtual {v1, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v11, v8

    goto/16 :goto_8

    :cond_7
    move-object/from16 v3, p1

    move-object/from16 v4, p2

    .line 345
    invoke-static {v0, v3, v4, v1}, Lcom/mahaan/tokensupport/UiKit;->showBottomSheet(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)Landroid/app/Dialog;

    move-result-object v0

    aput-object v0, v12, v13

    return-void
.end method
