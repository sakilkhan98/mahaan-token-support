.class public final Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final BADGE_SHAPE_CIRCLE:I = 0x1

.field public static final BADGE_SHAPE_PILL:I = 0x0

.field public static final BADGE_SHAPE_RIBBON:I = 0x2

.field public static final DEFAULT_BADGE_COLOR:I = -0x83b201

.field private static final EXCLUDED_SUBSTRINGS:[Ljava/lang/String;

.field private static final ICON_BASE_NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 33
    const-string v4, "launcher_icon"

    const-string v5, "__launcher_icon"

    const-string v0, "ic_launcher"

    const-string v1, "ic_sharechat_logo"

    const-string v2, "app_icon"

    const-string v3, "ic_app_icon"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->ICON_BASE_NAMES:[Ljava/lang/String;

    .line 42
    const-string v11, "shortcut"

    const-string v12, "_small"

    const-string v1, "background"

    const-string v2, "_bg"

    const-string v3, "-bg"

    const-string v4, "monochrome"

    const-string v5, "_mono"

    const-string v6, "-mono"

    const-string v7, "splash"

    const-string v8, "notif"

    const-string v9, "status"

    const-string v10, "badge"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->EXCLUDED_SUBSTRINGS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compressCompat(Landroid/graphics/Bitmap;ZLjava/io/ByteArrayOutputStream;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 300
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1e

    const/16 v1, 0x5f

    if-lt p1, v0, :cond_0

    .line 301
    invoke-static {}, Lcom/mahaan/tokensupport/MainActivity$0;->m()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object p1

    invoke-virtual {p0, p1, v1, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    return-void

    .line 303
    :cond_0
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->WEBP:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, p1, v1, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    return-void

    .line 306
    :cond_1
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v0, 0x64

    invoke-virtual {p0, p1, v0, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    return-void
.end method

.method public static createLivePreview(Landroid/content/Context;Landroid/graphics/drawable/Drawable;ILjava/lang/String;IILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 6

    .line 161
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object v1, p1

    const/16 p1, 0x90

    invoke-static {p1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v2, p0

    .line 162
    new-instance p0, Landroid/graphics/Canvas;

    invoke-direct {p0, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    if-eqz p6, :cond_1

    .line 164
    invoke-virtual {p6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_1

    .line 165
    new-instance v1, Landroid/graphics/RectF;

    const/high16 v2, 0x43100000    # 144.0f

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 166
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    if-eqz p2, :cond_0

    .line 168
    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    const/16 v5, 0x73

    invoke-static {v5, v3, v4, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    .line 169
    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, p2, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_0
    const/4 p2, 0x0

    .line 171
    invoke-virtual {p0, p6, p2, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2

    :cond_1
    if-eqz v1, :cond_4

    .line 173
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p6

    if-eqz p6, :cond_2

    .line 174
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p6

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p6, v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p6

    invoke-virtual {p6}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p6

    goto :goto_0

    .line 175
    :cond_2
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p6

    :goto_0
    const/4 v1, 0x0

    .line 176
    invoke-virtual {p6, v1, v1, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    if-eqz p2, :cond_3

    .line 178
    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    const/16 v3, 0x78

    invoke-static {v3, v1, v2, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    .line 179
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, p2, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p6, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_1

    .line 181
    :cond_3
    invoke-virtual {p6}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    .line 183
    :goto_1
    invoke-virtual {p6, p0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_4
    :goto_2
    if-eqz p3, :cond_5

    .line 186
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5

    .line 187
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    const/4 p6, 0x0

    move p2, p1

    invoke-static/range {p0 .. p6}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->drawCornerBadge(Landroid/graphics/Canvas;IILjava/lang/String;IIZ)V

    :cond_5
    return-object v0
.end method

.method public static createLivePreview(Landroid/content/Context;Landroid/graphics/drawable/Drawable;ILjava/lang/String;ILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    .line 149
    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->createLivePreview(Landroid/content/Context;Landroid/graphics/drawable/Drawable;ILjava/lang/String;IILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static createLivePreview(Landroid/content/Context;Landroid/graphics/drawable/Drawable;ILjava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 7

    const v4, -0x83b201

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v6, p4

    .line 144
    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->createLivePreview(Landroid/content/Context;Landroid/graphics/drawable/Drawable;ILjava/lang/String;IILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static drawCornerBadge(Landroid/graphics/Canvas;IILjava/lang/String;IIZ)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p5

    .line 312
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x6

    if-le v3, v5, :cond_0

    move-object/from16 v3, p3

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object/from16 v3, p3

    :goto_0
    if-eqz p4, :cond_1

    move/from16 v5, p4

    :goto_1
    move/from16 v6, p1

    goto :goto_2

    :cond_1
    const v5, -0x83b201

    goto :goto_1

    :goto_2
    int-to-float v6, v6

    const v7, 0x3ccccccd    # 0.025f

    mul-float/2addr v7, v6

    const/high16 v8, 0x40000000    # 2.0f

    .line 314
    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 315
    new-instance v9, Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-direct {v9, v10}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v11, -0x1

    .line 316
    invoke-virtual {v9, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 317
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12, v10}, Landroid/graphics/Paint;-><init>(I)V

    .line 318
    invoke-virtual {v12, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 320
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v10}, Landroid/graphics/Paint;-><init>(I)V

    .line 321
    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 322
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 323
    sget-object v11, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v11, 0x3f1eb852    # 0.62f

    const/4 v13, 0x2

    if-ne v2, v13, :cond_7

    int-to-float v2, v1

    if-eqz p6, :cond_2

    const v4, 0x3e6147ae    # 0.22f

    :goto_3
    mul-float/2addr v2, v4

    goto :goto_4

    :cond_2
    const v4, 0x3e8f5c29    # 0.28f

    goto :goto_3

    :goto_4
    const/4 v4, 0x0

    if-eqz p6, :cond_3

    const v10, 0x3e3851ec    # 0.18f

    mul-float/2addr v10, v6

    goto :goto_5

    :cond_3
    move v10, v4

    :goto_5
    const v13, 0x3f51eb85    # 0.82f

    if-eqz p6, :cond_4

    mul-float/2addr v6, v13

    :cond_4
    int-to-float v1, v1

    if-eqz p6, :cond_5

    mul-float/2addr v1, v13

    .line 330
    :cond_5
    new-instance v13, Landroid/graphics/RectF;

    sub-float v14, v1, v2

    invoke-direct {v13, v10, v14, v6, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz p6, :cond_6

    const v1, 0x3eb33333    # 0.35f

    mul-float v4, v2, v1

    .line 332
    :cond_6
    new-instance v1, Landroid/graphics/RectF;

    iget v6, v13, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v7

    iget v10, v13, Landroid/graphics/RectF;->top:F

    sub-float/2addr v10, v7

    iget v14, v13, Landroid/graphics/RectF;->right:F

    add-float/2addr v14, v7

    iget v15, v13, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v15, v7

    invoke-direct {v1, v6, v10, v14, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    add-float/2addr v7, v4

    invoke-virtual {v0, v1, v7, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 334
    invoke-virtual {v0, v13, v4, v4, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float/2addr v2, v11

    .line 335
    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 336
    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 337
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v1

    div-float/2addr v4, v8

    sub-float/2addr v2, v4

    .line 338
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0, v3, v1, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_7
    const v14, 0x3eb851ec    # 0.36f

    const v15, 0x3f70a3d7    # 0.94f

    const v16, 0x3f4ccccd    # 0.8f

    if-ne v2, v10, :cond_e

    .line 343
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v10, 0x3

    if-le v2, v10, :cond_8

    invoke-virtual {v3, v4, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_8
    int-to-float v2, v1

    if-eqz p6, :cond_9

    const v4, 0x3e99999a    # 0.3f

    :goto_6
    mul-float/2addr v2, v4

    goto :goto_7

    :cond_9
    const v4, 0x3ec28f5c    # 0.38f

    goto :goto_6

    :goto_7
    if-eqz p6, :cond_a

    mul-float v6, v6, v16

    goto :goto_8

    :cond_a
    mul-float/2addr v6, v15

    :goto_8
    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v2

    sub-float/2addr v6, v4

    int-to-float v1, v1

    if-eqz p6, :cond_b

    mul-float v1, v1, v16

    goto :goto_9

    :cond_b
    mul-float/2addr v1, v15

    :goto_9
    sub-float/2addr v1, v4

    add-float/2addr v7, v4

    .line 347
    invoke-virtual {v0, v6, v1, v7, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 348
    invoke-virtual {v0, v6, v1, v4, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 349
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v10, :cond_c

    mul-float/2addr v2, v14

    goto :goto_b

    :cond_c
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v4, v13, :cond_d

    const v4, 0x3ee147ae    # 0.44f

    :goto_a
    mul-float/2addr v2, v4

    goto :goto_b

    :cond_d
    const v4, 0x3f0a3d71    # 0.54f

    goto :goto_a

    :goto_b
    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 350
    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    .line 351
    iget v4, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v2

    div-float/2addr v4, v8

    sub-float/2addr v1, v4

    .line 352
    invoke-virtual {v0, v3, v6, v1, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_e
    if-eqz p6, :cond_f

    mul-float v6, v6, v16

    goto :goto_c

    :cond_f
    mul-float/2addr v6, v15

    :goto_c
    int-to-float v2, v1

    if-eqz p6, :cond_10

    mul-float v2, v2, v16

    goto :goto_d

    :cond_10
    mul-float/2addr v2, v15

    :goto_d
    int-to-float v1, v1

    if-eqz p6, :cond_11

    const v4, 0x3e75c28f    # 0.24f

    :goto_e
    mul-float/2addr v1, v4

    goto :goto_f

    :cond_11
    const v4, 0x3ea3d70a    # 0.32f

    goto :goto_e

    :goto_f
    mul-float/2addr v11, v1

    .line 359
    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 361
    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    const v10, 0x3f19999a    # 0.6f

    mul-float/2addr v10, v1

    add-float/2addr v10, v4

    .line 362
    invoke-static {v1, v10}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 363
    new-instance v10, Landroid/graphics/RectF;

    sub-float v4, v6, v4

    sub-float v11, v2, v1

    invoke-direct {v10, v4, v11, v6, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    mul-float/2addr v1, v14

    .line 365
    new-instance v2, Landroid/graphics/RectF;

    iget v4, v10, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v7

    iget v6, v10, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    iget v11, v10, Landroid/graphics/RectF;->right:F

    add-float/2addr v11, v7

    iget v13, v10, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v13, v7

    invoke-direct {v2, v4, v6, v11, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    add-float/2addr v7, v1

    invoke-virtual {v0, v2, v7, v7, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 367
    invoke-virtual {v0, v10, v1, v1, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 369
    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 370
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v4, v1

    div-float/2addr v4, v8

    sub-float/2addr v2, v4

    .line 371
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v0, v3, v1, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static extractLauncherBitmap(Ljava/io/File;)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 91
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 94
    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 97
    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const/high16 v2, -0x80000000

    move-object v3, v0

    .line 98
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 99
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    .line 100
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    .line 101
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->isLauncherBitmapEntry(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_0

    .line 102
    :cond_2
    invoke-static {v5}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->scoreIconEntry(Ljava/lang/String;)I

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-le v5, v2, :cond_1

    move-object v3, v4

    move v2, v5

    goto :goto_0

    :cond_3
    if-nez v3, :cond_4

    .line 121
    :try_start_2
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    return-object v0

    .line 109
    :cond_4
    :try_start_3
    invoke-virtual {v1, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 111
    :try_start_4
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 112
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v3, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 113
    invoke-static {p0, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 115
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 121
    :catchall_1
    :try_start_6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    return-object v0

    :catchall_3
    move-exception v2

    .line 115
    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 116
    :catchall_4
    :try_start_8
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    :catchall_5
    move-object v1, v0

    :catchall_6
    if-eqz v1, :cond_5

    .line 121
    :try_start_9
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    :catchall_7
    :cond_5
    :goto_1
    return-object v0
.end method

.method public static isAdaptiveForegroundEntry(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 83
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 84
    const-string v1, "foreground"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_fg."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isLauncherBitmapEntry(Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 52
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 53
    const-string v2, ".9.png"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    .line 54
    :cond_1
    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, ".webp"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    .line 57
    :cond_2
    const-string v2, "__launcher_icon.png"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_c

    const-string v2, "__launcher_icon.webp"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "/"

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "__launcher_icon"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_3

    .line 62
    :cond_3
    const-string v2, "res/mipmap/"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "res/mipmap-"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "res/drawable/"

    .line 63
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "res/drawable-"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/16 p0, 0x2f

    .line 66
    invoke-virtual {v1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-ltz p0, :cond_5

    add-int/2addr p0, v3

    .line 67
    invoke-virtual {v1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_5
    const/16 p0, 0x2e

    .line 68
    invoke-virtual {v1, p0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-lez p0, :cond_6

    .line 69
    invoke-virtual {v1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 70
    :cond_6
    sget-object p0, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->EXCLUDED_SUBSTRINGS:[Ljava/lang/String;

    array-length v2, p0

    move v4, v0

    :goto_0
    if-ge v4, v2, :cond_8

    aget-object v5, p0, v4

    .line 71
    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_7

    return v0

    :cond_7
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 73
    :cond_8
    sget-object p0, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->ICON_BASE_NAMES:[Ljava/lang/String;

    array-length v2, p0

    move v4, v0

    :goto_1
    if-ge v4, v2, :cond_b

    aget-object v5, p0, v4

    .line 74
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_9

    goto :goto_2

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_a
    :goto_2
    return v3

    :cond_b
    return v0

    :cond_c
    :goto_3
    return v3
.end method

.method public static restyleEntry(Ljava/lang/String;[BILjava/lang/String;IILandroid/graphics/Bitmap;)[B
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p6

    if-eqz v1, :cond_e

    .line 249
    array-length v3, v1

    if-nez v3, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v3, 0x0

    .line 253
    :try_start_0
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v5, 0x1

    .line 254
    iput-boolean v5, v4, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 255
    array-length v6, v1

    const/4 v7, 0x0

    invoke-static {v1, v7, v6, v4}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 256
    iget v6, v4, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/16 v8, 0xc0

    if-lez v6, :cond_1

    move v10, v6

    goto :goto_0

    :cond_1
    move v10, v8

    .line 257
    :goto_0
    iget v4, v4, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v4, :cond_2

    move v11, v4

    goto :goto_1

    :cond_2
    move v11, v8

    .line 259
    :goto_1
    invoke-static {v0}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->isAdaptiveForegroundEntry(Ljava/lang/String;)Z

    move-result v15

    .line 260
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v11, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 261
    :try_start_1
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 262
    new-instance v6, Landroid/graphics/Paint;

    const/4 v8, 0x3

    invoke-direct {v6, v8}, Landroid/graphics/Paint;-><init>(I)V

    const/16 v8, 0x73

    const/4 v12, 0x0

    if-eqz v2, :cond_5

    .line 264
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v13

    if-nez v13, :cond_5

    if-eqz p2, :cond_3

    .line 266
    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->red(I)I

    move-result v13

    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->green(I)I

    move-result v14

    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->blue(I)I

    move-result v5

    invoke-static {v8, v13, v14, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    .line 267
    new-instance v8, Landroid/graphics/PorterDuffColorFilter;

    sget-object v13, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v8, v5, v13}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_3
    if-eqz v15, :cond_4

    int-to-float v5, v10

    const v8, 0x3e3851ec    # 0.18f

    mul-float v12, v5, v8

    .line 270
    :cond_4
    new-instance v5, Landroid/graphics/RectF;

    int-to-float v8, v10

    sub-float/2addr v8, v12

    int-to-float v13, v11

    sub-float/2addr v13, v12

    invoke-direct {v5, v12, v12, v8, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v9, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_3

    .line 272
    :cond_5
    array-length v2, v1

    invoke-static {v1, v7, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v2, :cond_7

    if-eqz v2, :cond_6

    .line 292
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    :cond_6
    if-eqz v4, :cond_e

    .line 293
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    return-object v1

    :cond_7
    if-eqz p2, :cond_8

    .line 275
    :try_start_2
    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->red(I)I

    move-result v5

    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->green(I)I

    move-result v13

    invoke-static/range {p2 .. p2}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    invoke-static {v8, v5, v13, v14}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    .line 276
    new-instance v8, Landroid/graphics/PorterDuffColorFilter;

    sget-object v13, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v8, v5, v13}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    goto :goto_2

    :catchall_0
    move-object v3, v2

    goto :goto_5

    .line 278
    :cond_8
    :goto_2
    new-instance v5, Landroid/graphics/RectF;

    int-to-float v8, v10

    int-to-float v13, v11

    invoke-direct {v5, v12, v12, v8, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v9, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v3, v2

    :goto_3
    if-eqz p3, :cond_9

    .line 281
    :try_start_3
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    .line 282
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    move/from16 v13, p4

    move/from16 v14, p5

    invoke-static/range {v9 .. v15}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->drawCornerBadge(Landroid/graphics/Canvas;IILjava/lang/String;IIZ)V

    .line 285
    :cond_9
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    array-length v5, v1

    const/16 v6, 0x1000

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    if-eqz v0, :cond_a

    .line 286
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v5, ".webp"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v5, 0x1

    goto :goto_4

    :cond_a
    move v5, v7

    .line 287
    :goto_4
    invoke-static {v4, v5, v2}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->compressCompat(Landroid/graphics/Bitmap;ZLjava/io/ByteArrayOutputStream;)V

    .line 288
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v3, :cond_b

    .line 292
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_b
    if-eqz v4, :cond_c

    .line 293
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    :cond_c
    return-object v0

    :catchall_1
    move-object v4, v3

    :catchall_2
    :goto_5
    if-eqz v3, :cond_d

    .line 292
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    :cond_d
    if-eqz v4, :cond_e

    .line 293
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    :cond_e
    :goto_6
    return-object v1
.end method

.method public static restyleEntry(Ljava/lang/String;[BILjava/lang/String;II[B)[B
    .locals 9

    const/4 v1, 0x0

    if-eqz p6, :cond_1

    .line 221
    :try_start_0
    array-length v0, p6

    if-lez v0, :cond_1

    .line 222
    array-length v0, p6

    const/4 v2, 0x0

    invoke-static {p6, v2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    if-eqz v1, :cond_0

    .line 227
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-object p1

    :cond_1
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move v6, p4

    move v7, p5

    move-object v8, v1

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_0
    move-object p0, v0

    goto :goto_2

    .line 225
    :goto_1
    :try_start_1
    invoke-static/range {v2 .. v8}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->restyleEntry(Ljava/lang/String;[BILjava/lang/String;IILandroid/graphics/Bitmap;)[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v1, v8

    if-eqz v1, :cond_2

    .line 227
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    return-object p0

    :catchall_1
    move-exception v0

    move-object v1, v8

    goto :goto_0

    :goto_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 228
    :cond_3
    throw p0
.end method

.method public static restyleEntry(Ljava/lang/String;[BILjava/lang/String;ILandroid/graphics/Bitmap;)[B
    .locals 7

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    .line 238
    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->restyleEntry(Ljava/lang/String;[BILjava/lang/String;IILandroid/graphics/Bitmap;)[B

    move-result-object p0

    return-object p0
.end method

.method public static restyleEntry(Ljava/lang/String;[BILjava/lang/String;I[B)[B
    .locals 7

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    .line 208
    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->restyleEntry(Ljava/lang/String;[BILjava/lang/String;II[B)[B

    move-result-object p0

    return-object p0
.end method

.method public static restyleEntry(Ljava/lang/String;[BILjava/lang/String;[B)[B
    .locals 7

    const v4, -0x83b201

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v6, p4

    .line 198
    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->restyleEntry(Ljava/lang/String;[BILjava/lang/String;II[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static scoreIconEntry(Ljava/lang/String;)I
    .locals 2

    .line 127
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 129
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "__launcher_icon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x5dc

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 130
    :goto_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/ApkIconPatcher;->isAdaptiveForegroundEntry(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    add-int/lit16 v0, v0, 0x3e8

    .line 131
    :cond_1
    const-string v1, "round"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    add-int/lit16 v0, v0, 0xc8

    .line 132
    :cond_2
    const-string v1, "mipmap"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    add-int/lit8 v0, v0, 0x64

    .line 133
    :cond_3
    const-string v1, "xxxhdpi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    add-int/lit8 v0, v0, 0x3c

    return v0

    .line 134
    :cond_4
    const-string v1, "xxhdpi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    add-int/lit8 v0, v0, 0x32

    return v0

    .line 135
    :cond_5
    const-string v1, "xhdpi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    add-int/lit8 v0, v0, 0x28

    return v0

    .line 136
    :cond_6
    const-string v1, "hdpi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    add-int/lit8 v0, v0, 0x1e

    return v0

    .line 137
    :cond_7
    const-string v1, "nodpi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    add-int/lit8 v0, v0, 0x19

    return v0

    .line 138
    :cond_8
    const-string v1, "mdpi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_9

    add-int/lit8 v0, v0, 0xa

    :cond_9
    return v0
.end method
