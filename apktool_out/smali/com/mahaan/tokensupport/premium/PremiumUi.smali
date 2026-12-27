.class public final Lcom/mahaan/tokensupport/premium/PremiumUi;
.super Ljava/lang/Object;
.source "PremiumUi.java"


# static fields
.field private static final HOOKED_ROOTS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public static final PREMIUM_VERSION:Ljava/lang/String; = "17.1"

.field private static final TAG_BADGE:Ljava/lang/String; = "premium_header_badge"

.field private static final TAG_GATE:Ljava/lang/String; = "premium_lock_overlay"

.field private static final TAG_SETTINGS_BTN:Ljava/lang/String; = "premium_settings_btn"

.field private static final TEXT_STATE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/TextView;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static translating:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->HOOKED_ROOTS:Ljava/util/Map;

    .line 38
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->TEXT_STATE:Ljava/util/Map;

    .line 39
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->translating:Z

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    return-void
.end method

.method public static appVersion(Landroid/content/Context;)Ljava/lang/String;
    .registers 4

    .line 50
    const-string v0, "17.1"

    if-nez p0, :cond_5

    .line 51
    return-object v0

    .line 54
    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 55
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_1e

    if-lez v1, :cond_1d

    .line 56
    return-object p0

    .line 59
    :cond_1d
    goto :goto_1f

    .line 58
    :catchall_1e
    move-exception p0

    .line 60
    :goto_1f
    return-object v0
.end method

.method private static attachTranslation(Landroid/app/Activity;Landroid/view/View;)V
    .registers 4

    .line 547
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->translateTree(Landroid/app/Activity;Landroid/view/View;)V

    .line 548
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcom/mahaan/tokensupport/premium/PremiumUi;->HOOKED_ROOTS:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 549
    return-void

    .line 551
    :cond_12
    sget-object v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->HOOKED_ROOTS:Ljava/util/Map;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 553
    :try_start_19
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/premium/PremiumUi$8;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/premium/PremiumUi$8;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_25
    .catchall {:try_start_19 .. :try_end_25} :catchall_26

    .line 563
    goto :goto_27

    .line 562
    :catchall_26
    move-exception p0

    .line 564
    :goto_27
    return-void
.end method

.method private static buildGate(Landroid/app/Activity;)Landroid/view/View;
    .registers 17

    .line 299
    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x10

    if-eqz v1, :cond_11

    .line 300
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 303
    :cond_11
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 304
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 305
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 306
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setClickable(Z)V

    .line 307
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setFocusable(Z)V

    .line 308
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 309
    new-instance v5, Lcom/mahaan/tokensupport/premium/PremiumUi$3;

    invoke-direct {v5}, Lcom/mahaan/tokensupport/premium/PremiumUi$3;-><init>()V

    invoke-virtual {v1, v5}, Landroid/widget/ScrollView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 316
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 317
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 318
    const/16 v6, 0x16

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/16 v8, 0x1a

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v9

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v10

    const/16 v11, 0x1e

    invoke-static {v0, v11}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v5, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 319
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v9, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v7}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 322
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 323
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 324
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 325
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 326
    const-string v12, "Gmail Clone Patch -Token Support"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    const/4 v12, 0x2

    const/high16 v13, 0x41580000    # 13.5f

    invoke-virtual {v11, v12, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 328
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 329
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 330
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    int-to-float v14, v14

    const v15, 0x3f866666    # 1.05f

    invoke-virtual {v11, v14, v15}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 331
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v4, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 332
    invoke-virtual {v7, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 333
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 334
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u2699  "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, "settings"

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v11, v12, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 336
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 337
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 338
    const/16 v14, 0x11

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 339
    const/16 v15, 0xc

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v6, 0x8

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v2

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v8

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-virtual {v11, v13, v2, v8, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 340
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 341
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 342
    const/16 v8, 0x12

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v2, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 343
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v15, 0x46

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v15

    invoke-virtual {v2, v13, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 344
    new-instance v13, Landroid/graphics/drawable/RippleDrawable;

    const/16 v15, 0x32

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v15

    invoke-static {v15}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v15

    const/4 v8, 0x0

    invoke-direct {v13, v15, v2, v8}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 345
    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 346
    new-instance v2, Lcom/mahaan/tokensupport/premium/PremiumUi$4;

    invoke-direct {v2, v0}, Lcom/mahaan/tokensupport/premium/PremiumUi$4;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 352
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 357
    const-string v7, "\ud83d\udc51"

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    const/high16 v7, 0x42080000    # 34.0f

    invoke-virtual {v2, v12, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 359
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 360
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 361
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v13, -0xc3c

    const/16 v15, -0x2ab1

    const/16 v8, -0x4d00

    filled-new-array {v13, v15, v8}, [I

    move-result-object v13

    invoke-direct {v7, v11, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 363
    invoke-virtual {v7, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 364
    const/4 v11, 0x3

    invoke-static {v0, v11}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v7, v13, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 365
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 366
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setElevation(F)V

    .line 367
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x5c

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-direct {v7, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 368
    const/16 v13, 0x1a

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    iput v13, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 369
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 370
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 373
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 374
    const-string v7, "premium_locked_title"

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    const/high16 v7, 0x41b80000    # 23.0f

    invoke-virtual {v2, v12, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 376
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 377
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 378
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 379
    const/16 v7, 0x10

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-virtual {v2, v4, v13, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 380
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 383
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "premium_edition"

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v13, "  \u00b7  v"

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 384
    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {v2, v12, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 385
    sget-object v13, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 386
    const v13, 0x3dcccccd    # 0.1f

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 387
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v13

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 388
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 389
    const/4 v13, 0x6

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-virtual {v2, v4, v15, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 390
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 393
    const-string v15, "premium_locked_desc"

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    const/high16 v15, 0x41500000    # 13.0f

    invoke-virtual {v2, v12, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 395
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v15

    invoke-virtual {v2, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 396
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 397
    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    int-to-float v15, v15

    const v7, 0x3f9c28f6    # 1.22f

    invoke-virtual {v2, v15, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 398
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v7

    const/16 v15, 0xc

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    const/4 v8, 0x4

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-virtual {v2, v7, v15, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 399
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 403
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 404
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 405
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 406
    const/16 v11, 0x16

    invoke-static {v0, v11}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v7, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 407
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v7, v11, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 408
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 409
    const/16 v7, 0x10

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v4

    invoke-virtual {v2, v11, v14, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 410
    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 411
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 412
    const/16 v7, 0x12

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    iput v11, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 413
    invoke-virtual {v5, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 415
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 416
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\ud83d\udd11  "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "enter_key"

    invoke-static {v0, v11}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    const/high16 v7, 0x41580000    # 13.5f

    invoke-virtual {v4, v12, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 418
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 419
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 420
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 423
    const-string v7, "key_hint"

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 424
    const/16 v7, 0x6e

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 425
    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v4, v12, v7}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 426
    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7, v3}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 427
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 428
    invoke-virtual {v4, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 429
    invoke-virtual {v4, v13}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 430
    const v7, 0x81001

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 431
    const v7, 0x3d75c28f    # 0.06f

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setLetterSpacing(F)V

    .line 432
    const/16 v7, 0xe

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-virtual {v4, v11, v13, v14, v15}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 433
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 434
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 435
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v11, v13}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 436
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0x50

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v14

    invoke-virtual {v11, v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 437
    invoke-virtual {v4, v11}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 438
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 439
    const/16 v13, 0xa

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 440
    invoke-virtual {v2, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 443
    const/high16 v13, 0x41380000    # 11.5f

    invoke-virtual {v11, v12, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 444
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 445
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v14

    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setTextColor(I)V

    .line 446
    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/4 v8, 0x0

    invoke-virtual {v11, v14, v15, v13, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 447
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 448
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 451
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\ud83d\udd13  "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, "unlock_premium"

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 452
    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v6, v12, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 453
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 454
    const v8, -0xd4e300

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 455
    const/16 v8, 0x11

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 456
    const/16 v8, 0x10

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0xf

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v15

    const/16 v12, 0xf

    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-virtual {v6, v13, v14, v15, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 457
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/16 v14, -0x1f7e

    const/16 v15, -0x4d00

    filled-new-array {v14, v15}, [I

    move-result-object v14

    invoke-direct {v12, v13, v14}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 459
    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    int-to-float v8, v13

    invoke-virtual {v12, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 460
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    const v13, 0x55ffffff    # 3.518437E13f

    invoke-static {v13}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v13

    const/4 v14, 0x0

    invoke-direct {v8, v13, v12, v14}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 461
    const/4 v8, 0x3

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setElevation(F)V

    .line 462
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 463
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 464
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 465
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 466
    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 469
    const-string v12, "key_help"

    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 470
    const/high16 v12, 0x41300000    # 11.0f

    const/4 v13, 0x2

    invoke-virtual {v8, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 471
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v12

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 472
    const/16 v12, 0x11

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 473
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v12

    int-to-float v12, v12

    const v13, 0x3f933333    # 1.15f

    invoke-virtual {v8, v12, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 474
    const/4 v12, 0x4

    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v13

    const/16 v14, 0xb

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v14

    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v12

    const/4 v15, 0x0

    invoke-virtual {v8, v13, v14, v12, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 475
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    new-instance v2, Lcom/mahaan/tokensupport/premium/PremiumUi$5;

    invoke-direct {v2, v4, v0, v11}, Lcom/mahaan/tokensupport/premium/PremiumUi$5;-><init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 496
    new-instance v4, Lcom/mahaan/tokensupport/premium/PremiumUi$6;

    invoke-direct {v4, v2}, Lcom/mahaan/tokensupport/premium/PremiumUi$6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 504
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 505
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u2708  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "join_telegram"

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    const/high16 v4, 0x41600000    # 14.0f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 507
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 508
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 509
    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 510
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v4

    const/16 v6, 0xd

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v6

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v8

    const/16 v11, 0xd

    invoke-static {v0, v11}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-virtual {v2, v4, v6, v8, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 511
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v6, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v8, -0xdd6127

    const v11, -0xe4733c

    filled-new-array {v8, v11}, [I

    move-result-object v8

    invoke-direct {v4, v6, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 513
    const/16 v8, 0x10

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 514
    new-instance v6, Landroid/graphics/drawable/RippleDrawable;

    const v8, 0x44ffffff    # 2047.9999f

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    const/4 v14, 0x0

    invoke-direct {v6, v8, v4, v14}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 515
    const/4 v13, 0x2

    invoke-static {v0, v13}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setElevation(F)V

    .line 516
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V

    .line 517
    new-instance v3, Lcom/mahaan/tokensupport/premium/PremiumUi$7;

    invoke-direct {v3, v0}, Lcom/mahaan/tokensupport/premium/PremiumUi$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 529
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 530
    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 533
    const-string v3, "credit"

    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/premium/LanguageManager;->tr(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    const/high16 v3, 0x41380000    # 11.5f

    const/4 v13, 0x2

    invoke-virtual {v2, v13, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 535
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 536
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 537
    const/16 v8, 0x11

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 538
    const/16 v7, 0x12

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v0

    const/4 v15, 0x0

    invoke-virtual {v2, v15, v0, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 539
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    return-object v1
.end method

.method public static dp(Landroid/app/Activity;I)I
    .registers 2

    .line 45
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static enhanceHeader(Landroid/app/Activity;Landroid/view/View;)V
    .registers 15

    .line 110
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1a3

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_1a3

    .line 113
    :cond_e
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 114
    instance-of v1, p1, Landroid/widget/LinearLayout;

    if-nez v1, :cond_18

    .line 115
    return-void

    .line 117
    :cond_18
    check-cast p1, Landroid/widget/LinearLayout;

    .line 118
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v1

    if-eqz v1, :cond_21

    .line 119
    return-void

    .line 121
    :cond_21
    nop

    .line 122
    nop

    .line 123
    const/4 v1, 0x0

    move v3, v0

    move-object v2, v1

    :goto_26
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_79

    .line 124
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 125
    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_76

    .line 126
    check-cast v4, Landroid/view/ViewGroup;

    .line 127
    move v5, v0

    :goto_37
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-ge v5, v6, :cond_76

    .line 128
    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 129
    instance-of v7, v6, Landroid/widget/TextView;

    if-eqz v7, :cond_73

    .line 130
    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 131
    const-string v8, "Mahaan Token Studio"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_72

    const-string v8, "Gmail Clone Patch"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_60

    goto :goto_72

    .line 133
    :cond_60
    const-string v8, "No-Shizuku"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_70

    const-string v8, "Premium Studio"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_73

    .line 134
    :cond_70
    move-object v2, v6

    goto :goto_73

    .line 132
    :cond_72
    :goto_72
    move-object v1, v6

    .line 127
    :cond_73
    :goto_73
    add-int/lit8 v5, v5, 0x1

    goto :goto_37

    .line 123
    :cond_76
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 140
    :cond_79
    if-nez v1, :cond_7c

    .line 141
    return-void

    .line 143
    :cond_7c
    const-string v3, "Gmail Clone Patch -Token Support"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    const/high16 v3, 0x418c0000    # 17.5f

    const/4 v4, 0x2

    invoke-virtual {v1, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 145
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 146
    const/4 v3, 0x1

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v1, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 147
    if-eqz v2, :cond_b7

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Premium Studio  \u00b7  v"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->appVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 149
    const v1, -0x33000001    # -1.3421772E8f

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 152
    :cond_b7
    const-string v1, "premium_header_badge"

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    const/16 v5, 0x10

    const/16 v6, 0x11

    const/4 v7, 0x7

    const/4 v8, -0x2

    if-nez v2, :cond_11a

    .line 153
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 155
    const/high16 v9, 0x41280000    # 10.5f

    invoke-virtual {v2, v4, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 156
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 157
    const v9, 0x3da3d70a    # 0.08f

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 158
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 159
    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v9

    const/4 v10, 0x5

    invoke-static {p0, v10}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v11

    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v12

    invoke-static {p0, v10}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v2, v9, v11, v12, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 160
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setElevation(F)V

    .line 161
    new-instance v9, Lcom/mahaan/tokensupport/premium/PremiumUi$1;

    invoke-direct {v9, p0}, Lcom/mahaan/tokensupport/premium/PremiumUi$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 167
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 169
    iput v5, v9, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 170
    const/4 v10, 0x6

    invoke-static {p0, v10}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v10

    invoke-virtual {v9, v0, v0, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 171
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->findScanIndex(Landroid/view/ViewGroup;)I

    move-result v10

    invoke-virtual {p1, v2, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 173
    :cond_11a
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->styleBadge(Landroid/app/Activity;Landroid/widget/TextView;)V

    .line 175
    const-string v1, "premium_settings_btn"

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_1a2

    .line 176
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 177
    const-string v9, "\u2699"

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    const/high16 v9, 0x41a00000    # 20.0f

    invoke-virtual {v2, v4, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 179
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 180
    const/4 v4, -0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 181
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 182
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 183
    const/16 v4, 0xa

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v4

    .line 184
    invoke-static {p0, v7}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v6

    .line 185
    invoke-virtual {v2, v4, v6, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 186
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 187
    const v6, 0x33ffffff

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 188
    const/16 v6, 0xe

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 189
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v6

    const v7, 0x66ffffff

    invoke-virtual {v4, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 190
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 191
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 192
    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setElevation(F)V

    .line 193
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 195
    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 196
    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v3

    invoke-virtual {v1, v0, v0, v3, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 197
    new-instance v0, Lcom/mahaan/tokensupport/premium/PremiumUi$2;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/premium/PremiumUi$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->findScanIndex(Landroid/view/ViewGroup;)I

    move-result p0

    invoke-virtual {p1, v2, p0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 205
    :cond_1a2
    return-void

    .line 111
    :cond_1a3
    :goto_1a3
    return-void
.end method

.method private static findScanIndex(Landroid/view/ViewGroup;)I
    .registers 5

    .line 208
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    .line 209
    const/4 v1, 0x0

    :goto_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3b

    .line 210
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 211
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_38

    .line 212
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 213
    const-string v3, "Scan"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_35

    const-string v3, "\u0938\u094d\u0915\u0948\u0928"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_35

    const-string v3, "\u09b8\u09cd\u0995\u09cd\u09af\u09be\u09a8"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 214
    :cond_35
    nop

    .line 215
    move v0, v1

    goto :goto_3b

    .line 209
    :cond_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 219
    :cond_3b
    :goto_3b
    return v0
.end method

.method public static install(Landroid/app/Activity;Landroid/view/View;)V
    .registers 2

    .line 75
    if-nez p0, :cond_3

    .line 76
    return-void

    .line 79
    :cond_3
    if-eqz p1, :cond_b

    .line 80
    :try_start_5
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->enhanceHeader(Landroid/app/Activity;Landroid/view/View;)V

    .line 81
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->attachTranslation(Landroid/app/Activity;Landroid/view/View;)V

    .line 83
    :cond_b
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->updateGate(Landroid/app/Activity;)V
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_f

    .line 85
    goto :goto_10

    .line 84
    :catchall_f
    move-exception p0

    .line 86
    :goto_10
    return-void
.end method

.method public static onResume(Landroid/app/Activity;)V
    .registers 2

    .line 90
    if-nez p0, :cond_3

    .line 91
    return-void

    .line 94
    :cond_3
    :try_start_3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_b

    const/4 v0, 0x0

    goto :goto_13

    :cond_b
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 95
    :goto_13
    if-eqz v0, :cond_18

    .line 96
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->translateTree(Landroid/app/Activity;Landroid/view/View;)V

    .line 98
    :cond_18
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->updateGate(Landroid/app/Activity;)V

    .line 99
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->refreshHeaderBadge(Landroid/app/Activity;)V

    .line 100
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 101
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/UpdateManager;->autoPrompt(Landroid/app/Activity;)V
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_28

    .line 104
    :cond_27
    goto :goto_29

    .line 103
    :catchall_28
    move-exception p0

    .line 105
    :goto_29
    return-void
.end method

.method public static openSettings(Landroid/app/Activity;)V
    .registers 3

    .line 64
    if-nez p0, :cond_3

    .line 65
    return-void

    .line 68
    :cond_3
    :try_start_3
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_e

    .line 70
    goto :goto_f

    .line 69
    :catchall_e
    move-exception p0

    .line 71
    :goto_f
    return-void
.end method

.method public static refreshHeaderBadge(Landroid/app/Activity;)V
    .registers 3

    .line 246
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_10

    :cond_8
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 247
    :goto_10
    if-nez v0, :cond_13

    .line 248
    return-void

    .line 250
    :cond_13
    const-string v1, "premium_header_badge"

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    .line 251
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_22

    .line 252
    check-cast v0, Landroid/widget/TextView;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->styleBadge(Landroid/app/Activity;Landroid/widget/TextView;)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_23

    .line 255
    :cond_22
    goto :goto_24

    .line 254
    :catchall_23
    move-exception p0

    .line 256
    :goto_24
    return-void
.end method

.method private static styleBadge(Landroid/app/Activity;Landroid/widget/TextView;)V
    .registers 6

    .line 223
    if-nez p1, :cond_3

    .line 224
    return-void

    .line 226
    :cond_3
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v0

    .line 227
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 228
    const/16 v2, 0x14

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 229
    const/4 v2, 0x1

    if-eqz v0, :cond_3e

    .line 230
    const/16 v0, -0x1f7e

    const/16 v3, -0x4d00

    filled-new-array {v0, v3}, [I

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 231
    sget-object v0, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 232
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result p0

    const/16 v0, -0xc3c

    invoke-virtual {v1, p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 233
    const-string p0, "PRO"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 234
    const p0, -0xc5d600

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_57

    .line 236
    :cond_3e
    const v0, 0x33ffffff

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 237
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/premium/PremiumUi;->dp(Landroid/app/Activity;I)I

    move-result p0

    const v0, 0x66ffffff

    invoke-virtual {v1, p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 238
    const-string p0, "\ud83d\udd12"

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 239
    const/4 p0, -0x1

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 241
    :goto_57
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 242
    return-void
.end method

.method private static translateRecursive(Landroid/app/Activity;Landroid/view/View;)V
    .registers 8

    .line 580
    instance-of v0, p1, Landroid/widget/TextView;

    const/4 v1, 0x0

    if-eqz v0, :cond_6a

    instance-of v0, p1, Landroid/widget/EditText;

    if-nez v0, :cond_6a

    .line 581
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    .line 582
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 583
    if-eqz v2, :cond_6a

    .line 584
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 585
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_6a

    .line 586
    const-string v3, "PRO"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6a

    const-string v3, "\ud83d\udd12"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2d

    goto :goto_6a

    .line 589
    :cond_2d
    sget-object v3, Lcom/mahaan/tokensupport/premium/PremiumUi;->TEXT_STATE:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 590
    const/4 v4, 0x1

    if-nez v3, :cond_45

    .line 591
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v1

    aput-object v2, v3, v4

    .line 592
    sget-object v5, Lcom/mahaan/tokensupport/premium/PremiumUi;->TEXT_STATE:Ljava/util/Map;

    invoke-interface {v5, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_59

    .line 593
    :cond_45
    aget-object v5, v3, v1

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_59

    aget-object v5, v3, v4

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_59

    .line 594
    aput-object v2, v3, v1

    .line 595
    aput-object v2, v3, v4

    .line 597
    :cond_59
    :goto_59
    aget-object v5, v3, v1

    invoke-static {p0, v5}, Lcom/mahaan/tokensupport/premium/LanguageManager;->translateUi(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 598
    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6a

    .line 599
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 600
    aput-object v5, v3, v4

    .line 606
    :cond_6a
    :goto_6a
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_83

    .line 607
    check-cast p1, Landroid/view/ViewGroup;

    .line 608
    nop

    :goto_71
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v1, v0, :cond_83

    .line 609
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 610
    if-eqz v0, :cond_80

    .line 611
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->translateRecursive(Landroid/app/Activity;Landroid/view/View;)V

    .line 608
    :cond_80
    add-int/lit8 v1, v1, 0x1

    goto :goto_71

    .line 615
    :cond_83
    return-void
.end method

.method public static translateTree(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 567
    if-eqz p0, :cond_16

    if-eqz p1, :cond_16

    sget-boolean v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->translating:Z

    if-eqz v0, :cond_9

    goto :goto_16

    .line 570
    :cond_9
    const/4 v0, 0x1

    sput-boolean v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->translating:Z

    .line 572
    const/4 v0, 0x0

    :try_start_d
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/premium/PremiumUi;->translateRecursive(Landroid/app/Activity;Landroid/view/View;)V
    :try_end_10
    .catchall {:try_start_d .. :try_end_10} :catchall_13

    .line 575
    :goto_10
    sput-boolean v0, Lcom/mahaan/tokensupport/premium/PremiumUi;->translating:Z

    .line 576
    goto :goto_15

    .line 573
    :catchall_13
    move-exception p0

    goto :goto_10

    .line 577
    :goto_15
    return-void

    .line 568
    :cond_16
    :goto_16
    return-void
.end method

.method public static updateGate(Landroid/app/Activity;)V
    .registers 8

    .line 261
    const-string v0, "premium_lock_overlay"

    if-nez p0, :cond_5

    .line 262
    return-void

    .line 265
    :cond_5
    const v1, 0x1020002

    :try_start_8
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 266
    if-nez v1, :cond_11

    .line 267
    return-void

    .line 269
    :cond_11
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    .line 270
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LicenseManager;->isUnlocked(Landroid/content/Context;)Z

    move-result v3

    .line 271
    if-eqz v3, :cond_21

    .line 272
    if-eqz v2, :cond_20

    .line 273
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 275
    :cond_20
    return-void

    .line 277
    :cond_21
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/LanguageManager;->getLanguage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 278
    if-nez v2, :cond_29

    const/4 v4, 0x0

    goto :goto_31

    :cond_29
    invoke-virtual {v2}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_7b

    .line 279
    :goto_31
    const-string v5, "gate:"

    if-eqz v2, :cond_53

    .line 280
    :try_start_35
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 281
    invoke-virtual {v2}, Landroid/view/View;->bringToFront()V

    .line 282
    return-void

    .line 284
    :cond_50
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 286
    :cond_53
    invoke-static {p0}, Lcom/mahaan/tokensupport/premium/PremiumUi;->buildGate(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p0

    .line 287
    invoke-virtual {p0, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 289
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    invoke-virtual {p0}, Landroid/view/View;->bringToFront()V
    :try_end_7a
    .catchall {:try_start_35 .. :try_end_7a} :catchall_7b

    .line 293
    goto :goto_7c

    .line 292
    :catchall_7b
    move-exception p0

    .line 294
    :goto_7c
    return-void
.end method
