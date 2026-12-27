.class final Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;
.super Landroid/widget/BaseAdapter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AppRowAdapter"
.end annotation


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;)V"
        }
    .end annotation

    .line 289
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 290
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    .line 291
    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->items:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 0

    .line 296
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 301
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->items:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8

    const/16 p3, 0x8

    const/4 v0, 0x0

    if-nez p2, :cond_0

    .line 314
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-direct {p2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 315
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 316
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 317
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    iget-object v2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v2

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    const/4 v4, 0x1

    invoke-static {v3, v4}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v3

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v5

    invoke-static {v1, v2, v3, v5}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 318
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v1

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3, p3}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v3

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5, v2}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v5

    iget-object v6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v6, p3}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {p2, v1, v3, v5, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 320
    new-instance v1, Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 321
    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    const/16 v5, 0x26

    invoke-static {v3, v5}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v3

    .line 322
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 323
    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v5, v0, v0, v2, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 324
    invoke-virtual {v1, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 326
    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 328
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 329
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 330
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v0, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 332
    new-instance v3, Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41500000    # 13.0f

    const/4 v6, 0x2

    .line 333
    invoke-virtual {v3, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 334
    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 335
    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 336
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 337
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 339
    new-instance v5, Landroid/widget/TextView;

    iget-object v7, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41300000    # 11.0f

    .line 340
    invoke-virtual {v5, v6, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 341
    iget-object v6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 342
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 343
    invoke-virtual {v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 345
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 346
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 347
    iget-object v6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    const/4 v7, 0x3

    invoke-static {v6, v7}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$200(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v0, v6, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 348
    invoke-virtual {v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 350
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 352
    new-instance v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;

    const/4 v6, 0x0

    invoke-direct {v2, v6}, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;-><init>(Lcom/mahaan/tokensupport/AppPickerDialog$1;)V

    .line 353
    iput-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->icon:Landroid/widget/ImageView;

    .line 354
    iput-object v3, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->title:Landroid/widget/TextView;

    .line 355
    iput-object v5, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->sub:Landroid/widget/TextView;

    .line 356
    iput-object v4, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    .line 357
    invoke-virtual {p2, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 360
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;

    .line 363
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->items:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 364
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    iget-object v3, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->icon:Landroid/widget/ImageView;

    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v1, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->bindAppIcon(Landroid/content/Context;Landroid/widget/ImageView;Ljava/lang/String;)V

    .line 365
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->title:Landroid/widget/TextView;

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  v"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->versionName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v1, ""

    .line 367
    :goto_1
    iget-object v3, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->sub:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 370
    iget-object v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v3, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v1, v3, :cond_7

    .line 371
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV12:Z

    if-eqz v1, :cond_2

    .line 372
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v5

    const-string v6, "v12 Ready"

    invoke-static {v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    .line 373
    :cond_2
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV11:Z

    if-eqz v1, :cond_3

    .line 374
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    const-string v6, "v11 \u00b7 \u2191v12"

    invoke-static {v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    .line 375
    :cond_3
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV10:Z

    if-eqz v1, :cond_4

    .line 376
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    const-string v6, "v10 \u00b7 \u2191v12"

    invoke-static {v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 377
    :cond_4
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV9:Z

    if-eqz v1, :cond_5

    .line 378
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    const-string v6, "v9 \u00b7 \u2191v12"

    invoke-static {v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 379
    :cond_5
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasMahaanHookV8:Z

    .line 382
    iget-object v3, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    .line 380
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    const-string v6, "v8 \u00b7 \u2191v12"

    invoke-static {v1, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 382
    :cond_6
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v5

    const-string v6, "Update v12"

    invoke-static {v1, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 384
    :cond_7
    sget-object v3, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->UNPATCHED_SHARECHAT:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v1, v3, :cond_8

    .line 385
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v5

    const-string v6, "Needs Patch"

    invoke-static {v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 387
    :cond_8
    :goto_2
    iget-boolean v1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->hasVmpShield:Z

    if-eqz v1, :cond_9

    .line 388
    iget-object v1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v5

    const-string v6, "Shielded"

    invoke-static {v3, v6, v4, v5}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 390
    :cond_9
    iget-boolean p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    if-eqz p1, :cond_a

    .line 391
    iget-object p1, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v3

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;->ctx:Landroid/content/Context;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result p0

    const-string v4, "Split APK"

    invoke-static {v1, v4, v3, p0}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 393
    :cond_a
    iget-object p0, v2, Lcom/mahaan/tokensupport/AppPickerDialog$Holder;->badges:Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-lez p1, :cond_b

    move p3, v0

    :cond_b
    invoke-virtual {p0, p3}, Landroid/view/View;->setVisibility(I)V

    return-object p2
.end method
