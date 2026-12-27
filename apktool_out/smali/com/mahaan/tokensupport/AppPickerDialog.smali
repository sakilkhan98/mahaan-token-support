.class public final Lcom/mahaan/tokensupport/AppPickerDialog;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/AppPickerDialog$Callback;,
        Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;,
        Lcom/mahaan/tokensupport/AppPickerDialog$Holder;
    }
.end annotation


# static fields
.field private static final TAB_ALL:I = 0x1

.field private static final TAB_MODS:I = 0x0

.field private static final TAB_READY:I = 0x2

.field private static final TAB_UNPATCHED:I = 0x3


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
    .locals 0

    .line 37
    invoke-static {p0, p1, p2, p3, p4}, Lcom/mahaan/tokensupport/AppPickerDialog;->showLoadedDialog(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V

    return-void
.end method

.method public static synthetic access$100(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V
    .locals 0

    .line 37
    invoke-static/range {p0 .. p5}, Lcom/mahaan/tokensupport/AppPickerDialog;->addFilterChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic access$200(Landroid/content/Context;I)I
    .locals 0

    .line 37
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method private static addFilterChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V
    .locals 2

    const/4 v0, 0x0

    .line 264
    aget v1, p4, v0

    if-ne v1, p3, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-eqz v0, :cond_1

    .line 267
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->card(Landroid/content/Context;)I

    move-result v1

    :goto_0
    if-eqz v0, :cond_2

    const/4 v0, -0x1

    goto :goto_1

    .line 268
    :cond_2
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v0

    .line 265
    :goto_1
    invoke-static {p0, p1, p2, v1, v0}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p0

    .line 269
    new-instance p1, Lcom/mahaan/tokensupport/AppPickerDialog$8;

    invoke-direct {p1, p4, p3, p5}, Lcom/mahaan/tokensupport/AppPickerDialog$8;-><init>([IILjava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 399
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
    .locals 8

    .line 56
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 57
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 58
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Loading installed apps..."

    .line 59
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 60
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v3

    .line 63
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/mahaan/tokensupport/AppPickerDialog$1;

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/AppPickerDialog$1;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V

    const-string p0, "mahaan-picker-load"

    invoke-direct {v7, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 86
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static showLoadedDialog(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
            ">;",
            "Ljava/lang/Runnable;",
            "Lcom/mahaan/tokensupport/AppPickerDialog$Callback;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 95
    const-string v2, "support"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 96
    const-string v4, "hide_shielded"

    invoke-static {v2, v4, v3}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v4

    const/4 v5, 0x1

    new-array v10, v5, [Z

    aput-boolean v4, v10, v3

    .line 99
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 100
    iget-object v6, v6, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v7, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-eq v6, v7, :cond_0

    move v4, v5

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    xor-int/2addr v4, v5

    .line 105
    filled-new-array {v4}, [I

    move-result-object v11

    .line 107
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->bg(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v6, 0xe

    .line 110
    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v0, v6}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v9, 0x8

    invoke-static {v0, v9}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v4, v7, v8, v6, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 112
    const-string v6, "Search app name or package..."

    invoke-static {v0, v4, v6}, Lcom/mahaan/tokensupport/UiKit;->createSearchBar(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;)Lcom/mahaan/tokensupport/UiKit$SearchBar;

    move-result-object v7

    .line 114
    new-instance v6, Landroid/widget/HorizontalScrollView;

    invoke-direct {v6, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v6, v3}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    .line 116
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-virtual {v15, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v8, 0x2

    .line 118
    invoke-static {v0, v8}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v9

    const/4 v12, 0x6

    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-virtual {v15, v3, v9, v3, v13}, Landroid/view/View;->setPadding(IIII)V

    .line 119
    invoke-virtual {v6, v15}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 120
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 122
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 124
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v9, 0x4

    .line 125
    invoke-static {v0, v9}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v6, v3, v3, v3, v9}, Landroid/view/View;->setPadding(IIII)V

    .line 126
    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 128
    new-instance v9, Landroid/widget/CheckBox;

    invoke-direct {v9, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 129
    const-string v13, "Hide Shielded"

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v13, 0x41380000    # 11.5f

    .line 130
    invoke-virtual {v9, v8, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 131
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textPrimary(Landroid/content/Context;)I

    move-result v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    aget-boolean v13, v10, v3

    invoke-virtual {v9, v13}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 133
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v13, v3, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v13}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 136
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41300000    # 11.0f

    .line 137
    invoke-virtual {v5, v8, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 138
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 139
    invoke-virtual {v6, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    if-eqz v1, :cond_2

    .line 143
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentSoft(Landroid/content/Context;)I

    move-result v8

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result v13

    .line 142
    const-string v14, "Built APKs"

    invoke-static {v0, v6, v14, v8, v13}, Lcom/mahaan/tokensupport/UiKit;->tinyChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v6

    .line 144
    new-instance v8, Lcom/mahaan/tokensupport/AppPickerDialog$2;

    invoke-direct {v8, v1}, Lcom/mahaan/tokensupport/AppPickerDialog$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 152
    :cond_2
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 153
    new-instance v13, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;

    invoke-direct {v13, v0, v8}, Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    .line 155
    new-instance v1, Landroid/widget/ListView;

    invoke-direct {v1, v0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 156
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v6}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 157
    invoke-static {v0, v12}, Lcom/mahaan/tokensupport/AppPickerDialog;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 158
    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v6}, Landroid/widget/AbsListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 159
    invoke-virtual {v1, v13}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 160
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v6, v6

    const v12, 0x3ef5c28f    # 0.48f

    mul-float/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    .line 161
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v12, v14, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    invoke-virtual {v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v6, 0x1

    .line 164
    new-array v14, v6, [Ljava/lang/Runnable;

    .line 165
    new-instance v6, Lcom/mahaan/tokensupport/AppPickerDialog$3;

    move-object v12, v5

    move-object v5, v9

    move-object/from16 v9, p2

    invoke-direct/range {v6 .. v14}, Lcom/mahaan/tokensupport/AppPickerDialog$3;-><init>(Lcom/mahaan/tokensupport/UiKit$SearchBar;Ljava/util/List;Ljava/util/List;[Z[ILandroid/widget/TextView;Lcom/mahaan/tokensupport/AppPickerDialog$AppRowAdapter;[Ljava/lang/Runnable;)V

    .line 200
    new-instance v9, Lcom/mahaan/tokensupport/AppPickerDialog$4;

    invoke-direct {v9, v15, v0, v11, v6}, Lcom/mahaan/tokensupport/AppPickerDialog$4;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;[ILjava/lang/Runnable;)V

    aput-object v9, v14, v3

    .line 211
    new-instance v3, Lcom/mahaan/tokensupport/AppPickerDialog$5;

    invoke-direct {v3, v10, v2, v6}, Lcom/mahaan/tokensupport/AppPickerDialog$5;-><init>([ZLandroid/content/SharedPreferences;Ljava/lang/Runnable;)V

    invoke-virtual {v5, v3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 220
    iget-object v2, v7, Lcom/mahaan/tokensupport/UiKit$SearchBar;->input:Landroid/widget/EditText;

    new-instance v3, Lcom/mahaan/tokensupport/AppPickerDialog$6;

    invoke-direct {v3, v6}, Lcom/mahaan/tokensupport/AppPickerDialog$6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 235
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 237
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    move-object/from16 v2, p1

    .line 238
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 239
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Cancel"

    const/4 v3, 0x0

    .line 240
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 241
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 243
    new-instance v2, Lcom/mahaan/tokensupport/AppPickerDialog$7;

    move-object/from16 v3, p4

    invoke-direct {v2, v8, v0, v3}, Lcom/mahaan/tokensupport/AppPickerDialog$7;-><init>(Ljava/util/List;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V

    invoke-virtual {v1, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 254
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
