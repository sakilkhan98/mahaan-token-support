.class public final Lcom/mahaan/tokensupport/ui/main/VaultUiController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;
    }
.end annotation


# instance fields
.field private pendingExportPassword:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->pendingExportPassword:Ljava/lang/String;

    return-void
.end method

.method public static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$100(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showAddClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    return-void
.end method

.method public static synthetic access$200(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->showRemoveClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic access$300(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->extractClientIdsFromEntry(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method

.method public static synthetic access$402(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->pendingExportPassword:Ljava/lang/String;

    return-object p1
.end method

.method private extractClientIdsFromEntry(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 8

    .line 312
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v4

    .line 313
    invoke-interface {p1, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->resolveApkPath(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 315
    const-string p0, "APK not readable."

    invoke-static {v4, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 318
    :cond_0
    invoke-static {v4}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Extracting Client IDs"

    .line 319
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Scanning "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "..."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 320
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 321
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 322
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v5

    .line 323
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;

    move-object v1, p0

    move-object v3, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$12;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Ljava/lang/String;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/app/Activity;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    const-string p0, "mahaan-cid-extract"

    invoke-direct {v7, v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 372
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showAddClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 7

    .line 264
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 265
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 266
    const-string v2, "123456-xxxx.apps.googleusercontent.com"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    .line 267
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const v2, 0x80001

    .line 268
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setInputType(I)V

    .line 269
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x12

    .line 270
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x8

    invoke-static {v0, v5}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v5, v3, v6}, Landroid/view/View;->setPadding(IIII)V

    .line 271
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "Add OAuth Client ID"

    .line 275
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 276
    invoke-virtual {v3, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$10;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/widget/EditText;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 277
    const-string p0, "Save & Activate"

    invoke-virtual {v2, p0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 291
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 292
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showRemoveClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 296
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 297
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Remove Custom Client ID"

    .line 298
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    .line 299
    invoke-interface {p2, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;

    invoke-direct {v3, p0, v0, p2, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$11;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/app/Activity;Ljava/util/List;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 307
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 308
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 507
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public importManualToken(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/lang/String;)V
    .locals 3

    .line 143
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object p0

    .line 144
    const-string v0, "Manual Import"

    invoke-static {p2, v0}, Lcom/mahaan/tokensupport/JwtUtils;->parseOAuthPayload(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p2

    .line 145
    iget-object v0, p2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v0, :cond_1

    .line 146
    iget-object p2, p2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->error:Ljava/lang/String;

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "Invalid token input."

    .line 147
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Import failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->log(Ljava/lang/String;)V

    .line 148
    invoke-static {p0, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 151
    invoke-static {p0, v0, v1, v2}, Lcom/mahaan/tokensupport/TokenVault;->saveOrUpdateAccount(Landroid/content/Context;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;ZZ)J

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Imported token for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    iget-object v1, p2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesExpectedAudience()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, ""

    goto :goto_1

    :cond_2
    const-string v1, " [WARNING: aud mismatch]"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-interface {p1, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->log(Ljava/lang/String;)V

    .line 154
    invoke-interface {p1, v2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onVaultChanged(Z)V

    .line 155
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Imported "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public promptExportVaultOptions(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 6

    .line 376
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 377
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllAccounts(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 378
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getCloneRecipes(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    .line 379
    invoke-static {v0}, Lcom/mahaan/tokensupport/TokenVault;->getAllPatchProfiles(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 380
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Includes "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Gmail(s), "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " Studio profile(s), "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " clone recipe(s), bindings, tags & settings.\n\nChoose AES-256 encrypted (.mahaan) or plain JSON:"

    .line 0
    invoke-static {v4, v2, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 384
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Export Full Vault (v4)"

    .line 385
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 386
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;

    invoke-direct {v2, p0, v0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$14;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/app/Activity;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 387
    const-string v0, "Encrypted (.mahaan)"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$13;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 415
    const-string p0, "Plain JSON"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 422
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 423
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public readVaultJsonFromUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V
    .locals 7

    .line 453
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v2

    .line 456
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p2

    if-nez p2, :cond_1

    if-eqz p2, :cond_0

    .line 467
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_3

    :cond_0
    return-void

    .line 458
    :cond_1
    :try_start_1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 459
    new-array v1, v1, [B

    const/4 v3, 0x0

    move v4, v3

    .line 461
    :goto_0
    invoke-virtual {p2, v1}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_3

    add-int/2addr v4, v5

    const/high16 v6, 0x400000

    if-gt v4, v6, :cond_2

    .line 464
    invoke-virtual {v0, v1, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p0, v0

    goto/16 :goto_1

    .line 463
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "File too large"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    move v1, v3

    .line 466
    new-instance v3, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 467
    :try_start_2
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    .line 468
    invoke-static {v3}, Lcom/mahaan/tokensupport/TokenVault;->isEncryptedPayload(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 470
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 471
    const-string p2, "Backup password"

    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/16 p2, 0x81

    .line 472
    invoke-virtual {v4, p2}, Landroid/widget/TextView;->setInputType(I)V

    .line 473
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x12

    .line 474
    invoke-static {v2, v0}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    const/16 v6, 0x8

    invoke-static {v2, v6}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v2, v0}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p2, v5, v6, v0, v1}, Landroid/view/View;->setPadding(IIII)V

    .line 475
    invoke-virtual {p2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 476
    invoke-static {v2}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Unlock Encrypted Vault"

    .line 477
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 478
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v6, "Restore"

    new-instance v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$15;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/app/Activity;Ljava/lang/String;Landroid/widget/EditText;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 479
    invoke-virtual {p2, v6, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 p2, 0x0

    .line 493
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 494
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_4
    move-object v5, p1

    .line 497
    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/TokenVault;->importVaultJson(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    .line 498
    invoke-static {v2}, Lcom/mahaan/tokensupport/ExpiryAlertReceiver;->reschedule(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 499
    invoke-interface {v5, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->onVaultChanged(Z)V

    .line 500
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Restored "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " account(s) & settings"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    .line 456
    :goto_1
    :try_start_3
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 502
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Restore failed: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p0, p1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    .line 502
    invoke-static {v2, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public showClientIdDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 10

    .line 208
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v6

    .line 209
    invoke-static {v6}, Lcom/mahaan/tokensupport/TokenVault;->getActiveClientId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 210
    invoke-static {v6}, Lcom/mahaan/tokensupport/TokenVault;->getAllClientIds(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 211
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 212
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 214
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 215
    const-string v7, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    .line 216
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 217
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    const-string v9, "\u2713 "

    goto :goto_1

    :cond_1
    const-string v9, "   "

    :goto_1
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v7, :cond_2

    const-string v7, "[Default] "

    goto :goto_2

    :cond_2
    const-string v7, "[Custom] "

    :goto_2
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 219
    :cond_3
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, -0x1

    :goto_3
    move v2, v0

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    goto :goto_3

    .line 220
    :goto_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "Remove a custom Client ID..."

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    :cond_5
    invoke-static {v6}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "OAuth Client ID"

    .line 223
    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v7

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 224
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, [Ljava/lang/CharSequence;

    new-instance v0, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$8;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;ILcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Ljava/util/List;Ljava/util/List;Landroid/app/Activity;)V

    invoke-virtual {v7, v8, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$7;

    invoke-direct {p1, v1, v3}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$7;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 237
    const-string v0, "+ Add Custom"

    invoke-virtual {p0, v0, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;

    invoke-direct {p1, v1, v3}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$6;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 243
    const-string v0, "Extract from App"

    invoke-virtual {p0, v0, p1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Close"

    const/4 v0, 0x0

    .line 249
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 250
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public showExtractClientIdFromAppDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 2

    .line 254
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 255
    new-instance v1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$9;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$9;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    const-string p0, "Extract Client ID From"

    const/4 p1, 0x0

    invoke-static {v0, p0, p1, v1}, Lcom/mahaan/tokensupport/AppPickerDialog;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V

    return-void
.end method

.method public showJwtInspectorForAccount(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 5

    .line 159
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    if-nez p2, :cond_0

    .line 161
    const-string p0, "No active token yet. Login with Gmail first."

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 164
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatPrettyReport()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n\nContentProvider Check:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    .line 165
    invoke-interface {p1, v2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->queryProviderDiagnostic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 166
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "JWT Claims & Export"

    .line 167
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 168
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/ui/main/VaultUiController$5;

    invoke-direct {v3, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$5;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 169
    const-string v4, "Export .txt"

    invoke-virtual {v1, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;

    invoke-direct {v3, p0, p1, p2, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$4;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;Landroid/app/Activity;)V

    .line 175
    const-string p0, "Copy Token"

    invoke-virtual {v1, p0, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Close"

    .line 182
    invoke-virtual {p0, p1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 183
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public showPasteTokenDialog(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V
    .locals 11

    .line 64
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object v0

    .line 65
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 66
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x14

    .line 67
    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {v0, v3}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v7, 0x4

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v1, v4, v6, v3, v7}, Landroid/view/View;->setPadding(IIII)V

    .line 69
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    const-string v4, "Paste a Google redirect URL (http://localhost:43213/#id_token=...) or raw JWT id_token:"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x2

    const/high16 v6, 0x41400000    # 12.0f

    .line 71
    invoke-virtual {v3, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 72
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 75
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 76
    const-string v7, "http://localhost:43213/#id_token=... or eyJ..."

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const v7, 0x20001

    .line 77
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setInputType(I)V

    const/4 v7, 0x3

    .line 78
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setMinLines(I)V

    const/4 v7, 0x6

    .line 79
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 80
    invoke-virtual {v3, v4, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 81
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 83
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x41380000    # 11.5f

    .line 84
    invoke-virtual {v6, v4, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 85
    invoke-static {v0, v5}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v7, 0x8

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v8

    invoke-static {v0, v5}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-virtual {v6, v4, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 86
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->rowBg(Landroid/content/Context;)I

    move-result v4

    invoke-static {v0, v5}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    .line 87
    invoke-static {v0, v2}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->cardBorder(Landroid/content/Context;)I

    move-result v8

    .line 86
    invoke-static {v4, v5, v2, v8}, Lcom/mahaan/tokensupport/UiKit;->roundedBox(IIII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->textSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    const-string v2, "Waiting for token or redirect URL..."

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x0

    .line 92
    invoke-static {v0, v7}, Lcom/mahaan/tokensupport/UiKit;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v2, v4, v5, v4, v4}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 93
    invoke-virtual {v1, v6, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v2, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;

    invoke-direct {v2, p0, v6, v0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$1;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 123
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Import URL or JWT Token"

    .line 124
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 125
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;

    invoke-direct {v1, p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$3;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;)V

    .line 126
    const-string v2, "From Clipboard"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;

    invoke-direct {v1, p0, p1, v3}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$2;-><init>(Lcom/mahaan/tokensupport/ui/main/VaultUiController;Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/widget/EditText;)V

    .line 132
    const-string p0, "Import"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 138
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 139
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public writeTokenExportToUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V
    .locals 2

    .line 187
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object p0

    .line 188
    invoke-static {p0}, Lcom/mahaan/tokensupport/TokenVault;->getActiveAccount(Landroid/content/Context;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 189
    iget-object v0, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 190
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 192
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_1

    .line 195
    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 196
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 198
    :try_start_2
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 200
    const-string p1, "Exported web_google_token.txt"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 198
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 199
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 203
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Export failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p1, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p1

    .line 203
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method

.method public writeVaultJsonToUri(Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;Landroid/net/Uri;)V
    .locals 2

    .line 427
    invoke-interface {p1}, Lcom/mahaan/tokensupport/ui/main/VaultUiController$Host;->activity()Landroid/app/Activity;

    move-result-object p1

    const/4 v0, 0x0

    .line 430
    :try_start_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->pendingExportPassword:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 431
    invoke-static {p1, v1}, Lcom/mahaan/tokensupport/TokenVault;->exportEncryptedVault(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 432
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->pendingExportPassword:Ljava/lang/String;

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_4

    .line 434
    :cond_0
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->exportVaultJson(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 441
    :goto_0
    :try_start_1
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz p0, :cond_1

    .line 443
    :try_start_2
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 444
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 445
    const-string p2, "Full Vault backup saved \u2713"

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    .line 441
    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :try_start_4
    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2

    :catchall_3
    move-exception p0

    goto :goto_3

    :cond_1
    :goto_2
    if-eqz p0, :cond_2

    .line 447
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :cond_2
    return-void

    .line 448
    :goto_3
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Backup failed: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p0, p2}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    .line 448
    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 437
    :goto_4
    iput-object v0, p0, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->pendingExportPassword:Ljava/lang/String;

    .line 438
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Encrypt error: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 0
    invoke-static {p2, p0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/Throwable;Ljava/lang/StringBuilder;)Ljava/lang/String;

    move-result-object p0

    .line 438
    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/ui/main/VaultUiController;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
