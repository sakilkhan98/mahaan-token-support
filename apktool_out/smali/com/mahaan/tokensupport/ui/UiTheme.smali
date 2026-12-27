.class public final Lcom/mahaan/tokensupport/ui/UiTheme;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final ACCENT_AMBER:I = 0x4

.field public static final ACCENT_BLUE:I = 0x1

.field private static final ACCENT_DARK:[I

.field public static final ACCENT_EMERALD:I = 0x2

.field private static final ACCENT_LIGHT:[I

.field public static final ACCENT_ROSE:I = 0x3

.field private static final ACCENT_SOFT_DARK:[I

.field private static final ACCENT_SOFT_LIGHT:[I

.field public static final ACCENT_VIOLET:I

.field private static final HEADER_END:[I

.field private static final HEADER_END_DARK:[I

.field private static final HEADER_START:[I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const v0, -0x83b201

    const v1, -0xda9c15

    const v2, -0xfa6997

    const v3, -0x1ee2b8

    const v4, -0x2688fa

    .line 21
    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v5

    sput-object v5, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_LIGHT:[I

    const v5, -0x48e7b

    const v6, -0x440dc

    const v7, -0x618401

    const v8, -0x9f5a06

    const v9, -0xcb2c67

    .line 24
    filled-new-array {v7, v8, v9, v5, v6}, [I

    move-result-object v5

    sput-object v5, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_DARK:[I

    const/16 v5, -0x1b1a

    const v6, -0x10c39

    const v7, -0x12180a

    const v8, -0x241502

    const v9, -0x2e051b

    .line 27
    filled-new-array {v7, v8, v9, v5, v6}, [I

    move-result-object v5

    sput-object v5, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_SOFT_LIGHT:[I

    const v5, -0xb3fae7

    const v6, -0xbae5fd

    const v7, -0xd5dfb8

    const v8, -0xe8daac

    const v9, -0xf9b1c5

    .line 30
    filled-new-array {v7, v8, v9, v5, v6}, [I

    move-result-object v5

    sput-object v5, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_SOFT_DARK:[I

    const v5, -0x77ecc9

    const v6, -0x87caf1

    const v7, -0xd5eb70

    const v8, -0xe1c576

    const v9, -0xf9a0ba

    .line 33
    filled-new-array {v7, v8, v9, v5, v6}, [I

    move-result-object v5

    sput-object v5, Lcom/mahaan/tokensupport/ui/UiTheme;->HEADER_START:[I

    .line 36
    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/ui/UiTheme;->HEADER_END:[I

    const v0, -0x41edc4

    const v1, -0x4bacf7

    const v2, -0xa4ca37

    const v3, -0xe2b128

    const v4, -0xfb87a9

    .line 39
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/ui/UiTheme;->HEADER_END_DARK:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accent(Landroid/content/Context;)I
    .locals 1

    .line 139
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result v0

    .line 140
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_DARK:[I

    aget p0, p0, v0

    return p0

    :cond_0
    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_LIGHT:[I

    aget p0, p0, v0

    return p0
.end method

.method public static accentAlpha(Landroid/content/Context;I)I
    .locals 1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    .line 150
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accent(Landroid/content/Context;)I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static accentLabel(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    .line 58
    const-string p0, "Royal Violet"

    return-object p0

    .line 57
    :cond_0
    const-string p0, "Amber Gold"

    return-object p0

    .line 56
    :cond_1
    const-string p0, "Crimson Rose"

    return-object p0

    .line 55
    :cond_2
    const-string p0, "Emerald"

    return-object p0

    .line 54
    :cond_3
    const-string p0, "Ocean Blue"

    return-object p0
.end method

.method public static accentPreset(Landroid/content/Context;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 48
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getAccentPreset(Landroid/content/Context;)I

    move-result p0

    if-ltz p0, :cond_1

    .line 49
    sget-object v1, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_LIGHT:[I

    array-length v1, v1

    if-ge p0, v1, :cond_1

    return p0

    :cond_1
    return v0
.end method

.method public static accentSoft(Landroid/content/Context;)I
    .locals 1

    .line 144
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result v0

    .line 145
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_SOFT_DARK:[I

    aget p0, p0, v0

    return p0

    :cond_0
    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_SOFT_LIGHT:[I

    aget p0, p0, v0

    return p0
.end method

.method public static accentSwatchColor(I)I
    .locals 2

    if-ltz p0, :cond_0

    .line 63
    sget-object v0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_LIGHT:[I

    array-length v1, v0

    if-ge p0, v1, :cond_0

    aget p0, v0, p0

    return p0

    :cond_0
    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_LIGHT:[I

    const/4 v0, 0x0

    aget p0, p0, v0

    return p0
.end method

.method public static amber(Landroid/content/Context;)I
    .locals 0

    .line 170
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0x440dc

    return p0

    :cond_0
    const p0, -0x2688fa

    return p0
.end method

.method public static amberBg(Landroid/content/Context;)I
    .locals 0

    .line 174
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0xccd9ef

    return p0

    :cond_0
    const p0, -0x10c39

    return p0
.end method

.method public static applyActivityTheme(Landroid/app/Activity;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 203
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x103022e

    goto :goto_0

    :cond_1
    const v0, 0x1030241

    :goto_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V

    return-void
.end method

.method public static bg(Landroid/content/Context;)I
    .locals 1

    .line 86
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/high16 p0, -0x1000000

    return p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, -0xeeefe8

    return p0

    :cond_1
    const p0, -0xa0d06

    return p0
.end method

.method public static card(Landroid/content/Context;)I
    .locals 1

    .line 93
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const p0, -0xedeee7

    return p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, -0xe3e5da

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static cardBorder(Landroid/content/Context;)I
    .locals 1

    .line 100
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const p0, -0xdcdfd0

    return p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, -0xd2d6c3

    return p0

    :cond_1
    const p0, -0x131909

    return p0
.end method

.method public static dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 2

    if-eqz p0, :cond_0

    .line 212
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 213
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x1030226

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    .line 215
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x103023a

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method public static green(Landroid/content/Context;)I
    .locals 0

    .line 162
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0xb52180

    return p0

    :cond_0
    const p0, -0xe467b5

    return p0
.end method

.method public static greenBg(Landroid/content/Context;)I
    .locals 0

    .line 166
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0xecccde

    return p0

    :cond_0
    const p0, -0x170812

    return p0
.end method

.method public static headerEnd(Landroid/content/Context;)I
    .locals 1

    .line 130
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result v0

    .line 131
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->HEADER_END_DARK:[I

    aget p0, p0, v0

    return p0

    :cond_0
    sget-object p0, Lcom/mahaan/tokensupport/ui/UiTheme;->HEADER_END:[I

    aget p0, p0, v0

    return p0
.end method

.method public static headerStart(Landroid/content/Context;)I
    .locals 2

    .line 125
    sget-object v0, Lcom/mahaan/tokensupport/ui/UiTheme;->HEADER_START:[I

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result v1

    aget v0, v0, v1

    .line 126
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isAmoled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    shr-int/lit8 p0, v0, 0x1

    const v0, 0x7f7f7f

    and-int/2addr p0, v0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    return p0

    :cond_0
    return v0
.end method

.method public static headerSub(Landroid/content/Context;)I
    .locals 0

    const p0, -0x171c01

    return p0
.end method

.method public static isAmoled(Landroid/content/Context;)Z
    .locals 1

    .line 82
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isDark(Landroid/content/Context;)Z
    .locals 1

    .line 77
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static logText(Landroid/content/Context;)I
    .locals 0

    .line 186
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0x383c2a

    return p0

    :cond_0
    const p0, -0xbbbbbc

    return p0
.end method

.method public static modeLabel(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 194
    const-string p0, "Light Clean Purple"

    return-object p0

    .line 193
    :cond_0
    const-string p0, "AMOLED Pure Black"

    return-object p0

    .line 192
    :cond_1
    const-string p0, "Dark Studio"

    return-object p0

    .line 191
    :cond_2
    const-string p0, "Follow Phone System"

    return-object p0
.end method

.method public static navBg(Landroid/content/Context;)I
    .locals 1

    .line 118
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const p0, -0xf4f5f0

    return p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, -0xe8eae0

    return p0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method public static red(Landroid/content/Context;)I
    .locals 0

    .line 178
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0x78e8f

    return p0

    :cond_0
    const p0, -0x2cd0d1

    return p0
.end method

.method public static redBg(Landroid/content/Context;)I
    .locals 0

    .line 182
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0xc9e7e6

    return p0

    :cond_0
    const p0, -0x21314

    return p0
.end method

.method public static resolvedMode(Landroid/content/Context;)I
    .locals 2

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 68
    :cond_0
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getThemeMode(Landroid/content/Context;)I

    move-result v1

    if-nez v1, :cond_2

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v1, 0x20

    if-ne p0, v1, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    return v0

    :cond_2
    return v1
.end method

.method public static rowActive(Landroid/content/Context;)I
    .locals 1

    .line 114
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_SOFT_DARK:[I

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result p0

    aget p0, v0, p0

    return p0

    :cond_0
    sget-object v0, Lcom/mahaan/tokensupport/ui/UiTheme;->ACCENT_SOFT_LIGHT:[I

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result p0

    aget p0, v0, p0

    return p0
.end method

.method public static rowBg(Landroid/content/Context;)I
    .locals 1

    .line 107
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->resolvedMode(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const p0, -0xe6e8dc

    return p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, -0xdaddcd

    return p0

    :cond_1
    const p0, -0x70904

    return p0
.end method

.method public static textPrimary(Landroid/content/Context;)I
    .locals 0

    .line 154
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0xc0f04

    return p0

    :cond_0
    const p0, -0xe4eccb

    return p0
.end method

.method public static textSecondary(Landroid/content/Context;)I
    .locals 0

    .line 158
    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/UiTheme;->isDark(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const p0, -0x595e46

    return p0

    :cond_0
    const p0, -0x949485

    return p0
.end method
