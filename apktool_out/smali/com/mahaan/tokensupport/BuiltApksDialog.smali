.class public final Lcom/mahaan/tokensupport/BuiltApksDialog;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V
    .locals 0

    .line 28
    invoke-static {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/BuiltApksDialog;->renderList(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V

    return-void
.end method

.method public static inferPackageFromName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 209
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 210
    :cond_0
    const-string v1, "_mahaan_patched.apks"

    const-string v2, "_mahaan_patched.zip"

    const-string v3, "_mahaan_patched.apk"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x3

    if-ge v3, v4, :cond_2

    .line 213
    aget-object v4, v1, v3

    .line 214
    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 215
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static renderList(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V
    .locals 19

    move-object/from16 v6, p3

    .line 73
    invoke-virtual/range {p1 .. p1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 74
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->listBuiltApks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v7

    .line 75
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x0

    .line 76
    const-string v2, "No cached built APKs yet.\nPatch or clone an APK in Studio and it will appear here."

    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    return-void

    .line 82
    :cond_0
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 83
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/TokenVault;->getBuildHistory(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/data/BuildRecord;

    .line 84
    iget-object v2, v1, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    if-eqz v2, :cond_1

    invoke-virtual {v8, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 85
    iget-object v2, v1, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    invoke-virtual {v8, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 89
    :cond_2
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->getBuiltApksTotalBytes(Landroid/content/Context;)J

    move-result-wide v0

    .line 90
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 91
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " built file(s)  \u00b7  "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " used"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 92
    invoke-static/range {p0 .. p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const/4 v5, 0x1

    const/high16 v3, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 90
    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/UiKit;->line(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    .line 94
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 95
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/data/BuildRecord;

    if-eqz v2, :cond_3

    .line 96
    iget-object v3, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 97
    iget-object v3, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mahaan/tokensupport/BuiltApksDialog;->inferPackageFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 99
    :goto_2
    invoke-static {v0, v1, v3}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->findInstallConflict(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 100
    iget-object v5, v4, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    goto :goto_3

    :cond_4
    const-string v5, ""

    .line 101
    :goto_3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_5

    .line 102
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    invoke-static {v9, v3}, Lcom/mahaan/tokensupport/AppScanner;->isPackageInstalled(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    move v9, v10

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    :goto_4
    if-eqz v9, :cond_6

    .line 103
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isInstalledWithMahaanSigner(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_6

    move v12, v10

    goto :goto_5

    :cond_6
    const/4 v12, 0x0

    .line 105
    :goto_5
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 107
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v14

    const/16 v15, 0xe

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v15

    .line 108
    invoke-static {v0, v10}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v11

    .line 107
    invoke-static {v14, v15, v10, v11}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v10, 0xc

    .line 109
    invoke-static {v0, v10}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v11

    const/16 v14, 0xa

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v15

    .line 110
    invoke-static {v0, v10}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {v0, v14}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v14

    .line 109
    invoke-virtual {v13, v11, v15, v10, v14}, Landroid/view/View;->setPadding(IIII)V

    .line 111
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v14, -0x2

    invoke-direct {v10, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v15, 0x5

    .line 113
    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-static {v0, v15}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v15

    const/4 v14, 0x0

    invoke-virtual {v10, v14, v11, v14, v15}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    move-object/from16 v11, p1

    .line 114
    invoke-virtual {v11, v13, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x10

    .line 118
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 119
    invoke-virtual {v13, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 121
    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_7

    .line 122
    iget-object v14, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    if-eqz v14, :cond_7

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_7

    .line 123
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v7

    iget-object v7, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "  ("

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_6

    :cond_7
    move-object/from16 v17, v7

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    .line 124
    :goto_6
    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41480000    # 12.5f

    const/4 v14, 0x2

    .line 125
    invoke-virtual {v15, v14, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 126
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 127
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    move-object/from16 v18, v8

    move/from16 v16, v9

    const/4 v8, -0x2

    const/4 v9, 0x0

    invoke-direct {v7, v9, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    invoke-virtual {v10, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_b

    .line 134
    iget-boolean v7, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    if-eqz v7, :cond_8

    const-string v8, "Verified"

    goto :goto_7

    :cond_8
    const-string v8, "Check"

    :goto_7
    if-eqz v7, :cond_9

    .line 135
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->greenBg(Landroid/content/Context;)I

    move-result v7

    goto :goto_8

    :cond_9
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amberBg(Landroid/content/Context;)I

    move-result v7

    .line 136
    :goto_8
    iget-boolean v9, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    if-eqz v9, :cond_a

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v9

    goto :goto_9

    :cond_a
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v9

    .line 132
    :goto_9
    invoke-static {v0, v8, v7, v9}, Lcom/mahaan/tokensupport/UiKit;->badgePill(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v10, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 139
    :cond_b
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 140
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-static {v8, v9}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "  \u00b7  "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/mahaan/tokensupport/UiKit;->formatRelativeTime(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_c

    .line 141
    iget v9, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    if-lez v9, :cond_c

    .line 142
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " hooks"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    if-eqz v4, :cond_d

    .line 145
    const-string v2, "  \u00b7  Conflict: "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v4, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictLabel:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_b

    :cond_d
    if-eqz v16, :cond_f

    if-eqz v12, :cond_e

    .line 147
    const-string v2, "  \u00b7  Mahaan key installed"

    goto :goto_a

    :cond_e
    const-string v2, "  \u00b7  Different key installed"

    :goto_a
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    :cond_f
    :goto_b
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41300000    # 11.0f

    const/4 v8, 0x2

    .line 151
    invoke-virtual {v2, v8, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    if-eqz v4, :cond_10

    .line 152
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->amber(Landroid/content/Context;)I

    move-result v7

    goto :goto_c

    :cond_10
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    :goto_c
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    const/4 v8, 0x6

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v8

    const/4 v14, 0x0

    invoke-virtual {v2, v14, v7, v14, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 154
    invoke-virtual {v13, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 156
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 158
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 159
    invoke-virtual {v13, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v4, :cond_11

    .line 161
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_11

    .line 162
    const-string v3, "Uninstall & Install"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v4

    const/4 v7, -0x1

    invoke-static {v0, v2, v3, v4, v7}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/BuiltApksDialog$2;

    move-object/from16 v8, p2

    invoke-direct {v4, v8, v6, v5, v1}, Lcom/mahaan/tokensupport/BuiltApksDialog$2;-><init>(Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Ljava/lang/String;Ljava/io/File;)V

    .line 163
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_11
    move-object/from16 v8, p2

    const/4 v7, -0x1

    .line 171
    const-string v4, "Install"

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->green(Landroid/content/Context;)I

    move-result v5

    invoke-static {v0, v2, v4, v5, v7}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/mahaan/tokensupport/BuiltApksDialog$3;

    invoke-direct {v5, v6, v1, v3}, Lcom/mahaan/tokensupport/BuiltApksDialog$3;-><init>(Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Ljava/io/File;Ljava/lang/String;)V

    .line 172
    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 180
    :goto_d
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Share"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/BuiltApksDialog$4;

    invoke-direct {v4, v6, v1}, Lcom/mahaan/tokensupport/BuiltApksDialog$4;-><init>(Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Ljava/io/File;)V

    .line 181
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v4

    const-string v5, "Save"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->smallButton(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Lcom/mahaan/tokensupport/BuiltApksDialog$5;

    invoke-direct {v4, v6, v1}, Lcom/mahaan/tokensupport/BuiltApksDialog$5;-><init>(Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Ljava/io/File;)V

    .line 189
    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->redBg(Landroid/content/Context;)I

    move-result v3

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->red(Landroid/content/Context;)I

    move-result v4

    const-string v5, "\u2715"

    invoke-static {v0, v2, v5, v3, v4}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v7

    new-instance v0, Lcom/mahaan/tokensupport/BuiltApksDialog$6;

    move-object/from16 v3, p0

    move-object v2, v6

    move-object v5, v8

    move-object v4, v11

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/BuiltApksDialog$6;-><init>(Ljava/io/File;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;)V

    .line 197
    invoke-virtual {v7, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v0, p0

    move-object/from16 v6, p3

    move-object/from16 v7, v17

    move-object/from16 v8, v18

    goto/16 :goto_1

    :cond_12
    return-void
.end method

.method public static show(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V
    .locals 6

    .line 42
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 44
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 45
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xe

    .line 46
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xa

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 47
    invoke-static {p0, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v4}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    .line 46
    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 48
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 50
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Built APKs & History"

    .line 51
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 52
    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/mahaan/tokensupport/BuiltApksDialog$1;

    invoke-direct {v2, p0, p1}, Lcom/mahaan/tokensupport/BuiltApksDialog$1;-><init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V

    .line 53
    const-string v3, "Clear All Cache"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Close"

    const/4 v3, 0x0

    .line 61
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 64
    invoke-static {p0, v1, v0, p1}, Lcom/mahaan/tokensupport/BuiltApksDialog;->renderList(Lcom/mahaan/tokensupport/MainActivity;Landroid/widget/LinearLayout;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V

    .line 65
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
