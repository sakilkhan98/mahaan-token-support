.class public final Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;,
        Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;
    }
.end annotation


# static fields
.field private static final MAX_DEPTH:I = 0x3

.field private static final MAX_RESULTS:I = 0x3c


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;[Z)V
    .locals 0

    .line 39
    invoke-static/range {p0 .. p7}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->collectApksRecursive(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;[Z)V

    return-void
.end method

.method public static synthetic access$100(Landroid/app/Activity;Landroid/net/Uri;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-static {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->copyUriToFile(Landroid/app/Activity;Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method

.method public static synthetic access$200(Ljava/io/File;)V
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->deleteDir(Ljava/io/File;)V

    return-void
.end method

.method public static synthetic access$400(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
    .locals 0

    .line 39
    invoke-static {p0, p1, p2, p3, p4}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->appendScannedCard(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V

    return-void
.end method

.method private static appendScannedCard(Landroid/app/Activity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
    .locals 8

    .line 204
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 205
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 207
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x1a

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentAlpha(Landroid/content/Context;I)I

    move-result v3

    .line 206
    invoke-static {v1, v2, v3}, Lcom/mahaan/tokensupport/UiKit;->rippleBg(III)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xc

    .line 208
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xa

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 209
    invoke-static {p0, v1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-static {p0, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 208
    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/view/View;->setPadding(IIII)V

    .line 210
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x4

    .line 212
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v1, v5, v4, v5, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 213
    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 216
    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 217
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 218
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 220
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 221
    iget-object v2, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    const/4 v4, 0x2

    .line 222
    invoke-virtual {v1, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 223
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 224
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 228
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    if-eqz v1, :cond_6

    .line 229
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV12:Z

    if-eqz v2, :cond_0

    .line 230
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Hook v12"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    .line 231
    :cond_0
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV11:Z

    if-eqz v2, :cond_1

    .line 232
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Hook v11"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 233
    :cond_1
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV10:Z

    if-eqz v2, :cond_2

    .line 234
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Hook v10"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 235
    :cond_2
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV9:Z

    if-eqz v2, :cond_3

    .line 236
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Hook v9"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 237
    :cond_3
    iget-boolean v2, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV8:Z

    if-eqz v2, :cond_4

    .line 238
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Hook v8"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 239
    :cond_4
    iget-boolean v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    if-eqz v1, :cond_5

    .line 240
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Shielded"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 242
    :cond_5
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v1

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v2

    const-string v3, "Needs Fix"

    invoke-static {p0, v3, v1, v2}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 246
    :cond_6
    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    const-string v2, " \u00b7 "

    if-eqz v1, :cond_8

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    .line 248
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, " \u00b7 v"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    :cond_7
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 252
    :cond_8
    iget-wide v6, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->sizeBytes:J

    invoke-static {v6, v7}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 253
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    if-eqz v1, :cond_a

    .line 254
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " DEX"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    const-string v3, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 256
    const-string v1, " \u00b7 ShareChat OAuth match"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 257
    :cond_9
    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    .line 258
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p3, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;->info:Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Client ID"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    :cond_a
    :goto_1
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 263
    invoke-virtual {v1, v4, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 264
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x3

    .line 265
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v1, v5, p0, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 266
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 268
    new-instance p0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;

    invoke-direct {p0, p2, p4, p3}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$3;-><init>(Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$ScannedApkItem;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static collectApksRecursive(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;[Z)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/net/Uri;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;[Z)V"
        }
    .end annotation

    move/from16 v0, p3

    const/4 v1, 0x3

    if-gt v0, v1, :cond_7

    .line 288
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x3c

    if-ge v2, v3, :cond_7

    const/4 v2, 0x0

    aget-boolean v4, p7, v2

    if-eqz v4, :cond_0

    goto/16 :goto_5

    .line 289
    :cond_0
    invoke-static/range {p1 .. p2}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 290
    const-string v4, "mime_type"

    const-string v5, "_size"

    const-string v7, "document_id"

    const-string v8, "_display_name"

    filled-new-array {v7, v8, v4, v5}, [Ljava/lang/String;

    move-result-object v7

    .line 296
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v4, :cond_1

    if-eqz v4, :cond_7

    goto/16 :goto_2

    .line 298
    :cond_1
    :goto_0
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v5, v3, :cond_6

    aget-boolean v5, p7, v2

    if-nez v5, :cond_6

    .line 299
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v5, 0x1

    .line 300
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    .line 301
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 302
    invoke-interface {v4, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    if-eqz v9, :cond_2

    const-wide/16 v9, 0x0

    goto :goto_1

    :cond_2
    invoke-interface {v4, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 303
    :goto_1
    const-string v11, "vnd.android.document/directory"

    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    add-int/lit8 v9, v0, 0x1

    move-object v6, p0

    move-object v7, p1

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    .line 304
    invoke-static/range {v6 .. v13}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->collectApksRecursive(Landroid/app/Activity;Landroid/net/Uri;Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;[Z)V

    :cond_3
    move-object/from16 v8, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_3

    :cond_4
    if-eqz v6, :cond_3

    .line 307
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 308
    const-string v11, ".apk"

    invoke-virtual {v5, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_5

    const-string v11, ".apks"

    invoke-virtual {v5, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_5

    const-string v11, ".xapk"

    invoke-virtual {v5, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 309
    :cond_5
    invoke-static {p1, v8}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    move-object/from16 v8, p4

    invoke-interface {v8, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v11, p5

    .line 310
    invoke-interface {v11, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 311
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    move-object/from16 v12, p6

    invoke-interface {v12, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 315
    :cond_6
    :goto_2
    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-void

    .line 296
    :goto_3
    :try_start_3
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :cond_7
    :goto_5
    return-void
.end method

.method private static copyUriToFile(Landroid/app/Activity;Landroid/net/Uri;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 329
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    .line 330
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p0, :cond_1

    const p2, 0x8000

    .line 332
    :try_start_1
    new-array p2, p2, [B

    .line 334
    :goto_0
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v1, 0x0

    .line 335
    invoke-virtual {p1, p2, v1, v0}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    .line 337
    :cond_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_1
    move-exception p1

    goto :goto_3

    .line 331
    :cond_1
    :try_start_3
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot open URI"

    invoke-direct {p2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 329
    :goto_1
    :try_start_4
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_3
    if-eqz p0, :cond_2

    :try_start_6
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_4
    throw p1
.end method

.method private static deleteDir(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    .line 320
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 321
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 322
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 323
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->deleteDir(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 325
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_2
    :goto_1
    return-void
.end method

.method public static launchTreePicker(Landroid/app/Activity;I)V
    .locals 2

    .line 62
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x41

    .line 63
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 65
    :try_start_0
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Folder picker unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static show(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V
    .locals 12

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 77
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1, v0}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    :catchall_0
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v4, 0xe

    .line 85
    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0xc

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 86
    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v6}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    .line 85
    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 88
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 89
    const-string v4, "Scanning folder for APKs..."

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x2

    const/high16 v5, 0x41480000    # 12.5f

    .line 90
    invoke-virtual {v6, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 91
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 92
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 93
    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 95
    new-instance v5, Landroid/widget/ProgressBar;

    const v4, 0x1010078

    const/4 v7, 0x0

    invoke-direct {v5, p0, v7, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 96
    invoke-virtual {v5, v0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    const/4 v4, 0x6

    .line 97
    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v8, 0x8

    invoke-static {p0, v8}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v5, v9, v4, v9, v8}, Landroid/view/View;->setPadding(IIII)V

    .line 98
    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 100
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 101
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x190

    .line 102
    invoke-static {p0, v10}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 101
    invoke-virtual {v4, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 104
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    invoke-virtual {v4, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 106
    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 108
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v10, "APK Folder Scanner"

    .line 109
    invoke-virtual {v4, v10}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 110
    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "Close"

    .line 111
    invoke-virtual {v3, v4, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 112
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v3

    .line 113
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 115
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    invoke-direct {v4, v7}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 116
    new-array v0, v0, [Z

    aput-boolean v9, v0, v9

    .line 117
    new-instance v7, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;

    invoke-direct {v7, v0}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$1;-><init>([Z)V

    invoke-virtual {v3, v7}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 124
    new-instance v10, Ljava/lang/Thread;

    move-object v7, v8

    move-object v8, v3

    move-object v3, v0

    new-instance v0, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;

    move-object v2, p0

    move-object v1, p1

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$2;-><init>(Landroid/net/Uri;Landroid/app/Activity;[ZLandroid/os/Handler;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog$OnPickListener;)V

    const-string v1, "mahaan-tree-scan"

    invoke-direct {v10, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method
