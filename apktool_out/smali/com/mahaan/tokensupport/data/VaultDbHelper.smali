.class public final Lcom/mahaan/tokensupport/data/VaultDbHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;
    }
.end annotation


# static fields
.field private static final DB_NAME:Ljava/lang/String; = "mahaan_vault.db"

.field private static final DB_VERSION:I = 0x3

.field private static volatile instance:Lcom/mahaan/tokensupport/data/VaultDbHelper;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x3

    .line 53
    const-string v2, "mahaan_vault.db"

    invoke-direct {p0, p1, v2, v0, v1}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    return-void
.end method

.method public static get(Landroid/content/Context;)Lcom/mahaan/tokensupport/data/VaultDbHelper;
    .locals 2

    .line 42
    sget-object v0, Lcom/mahaan/tokensupport/data/VaultDbHelper;->instance:Lcom/mahaan/tokensupport/data/VaultDbHelper;

    if-nez v0, :cond_1

    .line 43
    const-class v0, Lcom/mahaan/tokensupport/data/VaultDbHelper;

    monitor-enter v0

    .line 44
    :try_start_0
    sget-object v1, Lcom/mahaan/tokensupport/data/VaultDbHelper;->instance:Lcom/mahaan/tokensupport/data/VaultDbHelper;

    if-nez v1, :cond_0

    .line 45
    new-instance v1, Lcom/mahaan/tokensupport/data/VaultDbHelper;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mahaan/tokensupport/data/VaultDbHelper;->instance:Lcom/mahaan/tokensupport/data/VaultDbHelper;

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    .line 47
    :cond_0
    :goto_0
    monitor-exit v0

    goto :goto_2

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 49
    :cond_1
    :goto_2
    sget-object p0, Lcom/mahaan/tokensupport/data/VaultDbHelper;->instance:Lcom/mahaan/tokensupport/data/VaultDbHelper;

    return-object p0
.end method

.method private static hasColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 157
    const-string v0, "PRAGMA table_info("

    const/4 v1, 0x0

    .line 159
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 160
    const-string p0, "name"

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    .line 161
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 162
    invoke-interface {v1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 166
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_1

    :catchall_0
    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return p0
.end method

.method private static insertRecipe(Landroid/database/sqlite/SQLiteDatabase;Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    .locals 5

    .line 197
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 198
    const-string v1, "name"

    iget-object v2, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    invoke-virtual {p1}, Lcom/mahaan/tokensupport/data/CloneRecipe;->toJson()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "options_json"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    iget-wide v1, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    const-wide/16 v3, 0x0

    cmp-long p1, v1, v3

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    :goto_0
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const-string v1, "created_ms"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const/4 p1, 0x0

    const/4 v1, 0x5

    .line 201
    const-string v2, "clone_recipes"

    invoke-virtual {p0, v2, p1, v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    return-void
.end method

.method private static readAccountFromCursor(Landroid/database/Cursor;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 3

    .line 229
    new-instance v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;-><init>()V

    .line 230
    const-string v1, "id_token"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    .line 231
    const-string v1, "access_token"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    .line 232
    const-string v1, "email"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    .line 233
    const-string v1, "name"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    .line 234
    const-string v1, "subject"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    .line 235
    const-string v1, "audience"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    .line 236
    const-string v1, "issuer"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    .line 237
    const-string v1, "picture_url"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    .line 238
    const-string v1, "issued_at_sec"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    .line 239
    const-string v1, "expires_at_sec"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 240
    const-string v1, "captured_at_ms"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    .line 241
    const-string v1, "source_label"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;

    .line 242
    const-string v1, "nickname"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    .line 243
    const-string v1, "login_count"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    .line 244
    const-string v1, "last_used_ms"

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    return-object v0
.end method

.method private static s(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_0

    return-object p0

    .line 578
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private static seedDefaultRecipes(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4

    .line 173
    :try_start_0
    new-instance v0, Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/CloneRecipe;-><init>()V

    .line 174
    const-string v1, "Gaming Lightweight"

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    const/4 v1, 0x1

    .line 175
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    .line 176
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 177
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAds:Z

    .line 178
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 179
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->disableAudioFocus:Z

    .line 180
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    .line 181
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->insertRecipe(Landroid/database/sqlite/SQLiteDatabase;Lcom/mahaan/tokensupport/data/CloneRecipe;)V

    .line 183
    new-instance v0, Lcom/mahaan/tokensupport/data/CloneRecipe;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/CloneRecipe;-><init>()V

    .line 184
    const-string v2, "Clean Isolated Clone"

    iput-object v2, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    .line 185
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->patchToken:Z

    .line 186
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->arm64Only:Z

    .line 187
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->spoofAndroidId:Z

    .line 188
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->stripDeepLinks:Z

    .line 189
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->rewriteCollisions:Z

    .line 190
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/mahaan/tokensupport/data/CloneRecipe;->createdMs:J

    .line 191
    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->insertRecipe(Landroid/database/sqlite/SQLiteDatabase;Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public declared-synchronized clearAccounts()V
    .locals 3

    monitor-enter p0

    .line 318
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "accounts"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 319
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized clearPullEvents()V
    .locals 3

    monitor-enter p0

    .line 455
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "pull_events"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 456
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized deleteAccount(Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    if-nez p1, :cond_0

    .line 309
    monitor-exit p0

    return-void

    .line 310
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 311
    const-string v1, "accounts"

    const-string v2, "LOWER(account_key)=LOWER(?)"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 312
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 313
    const-string v2, "pinned_email"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 314
    const-string v2, "app_settings"

    const-string v3, "LOWER(pinned_email)=LOWER(?)"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, v1, v3, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 315
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized deletePatchProfile(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 573
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 574
    :cond_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "patch_profiles"

    const-string v2, "source_pkg=?"

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 575
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 573
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized deleteRecipe(Ljava/lang/String;)V
    .locals 3

    monitor-enter p0

    if-nez p1, :cond_0

    .line 480
    monitor-exit p0

    return-void

    .line 481
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    const-string v1, "clone_recipes"

    const-string v2, "name=?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 482
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized getAccountByKey(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 249
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 250
    :cond_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT * FROM accounts WHERE LOWER(account_key)=LOWER(?) LIMIT 1"

    .line 252
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 250
    invoke-virtual {v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 254
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 255
    invoke-static {p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->readAccountFromCursor(Landroid/database/Cursor;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 258
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 255
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_0

    .line 258
    :cond_1
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 260
    monitor-exit p0

    return-object v0

    .line 258
    :goto_0
    :try_start_4
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 259
    throw v0

    :goto_1
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1

    .line 249
    :cond_2
    :goto_2
    monitor-exit p0

    return-object v0
.end method

.method public declared-synchronized getAllAccounts()Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 264
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    invoke-virtual/range {p0 .. p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 266
    const-string v2, "SELECT * FROM accounts"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 268
    :try_start_1
    const-string v2, "id_token"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 269
    const-string v3, "access_token"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 270
    const-string v4, "email"

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 271
    const-string v5, "name"

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 272
    const-string v6, "subject"

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 273
    const-string v7, "audience"

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 274
    const-string v8, "issuer"

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 275
    const-string v9, "picture_url"

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 276
    const-string v10, "issued_at_sec"

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 277
    const-string v11, "expires_at_sec"

    invoke-interface {v1, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    .line 278
    const-string v12, "captured_at_ms"

    invoke-interface {v1, v12}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v12

    .line 279
    const-string v13, "source_label"

    invoke-interface {v1, v13}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v13

    .line 280
    const-string v14, "nickname"

    invoke-interface {v1, v14}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v14

    .line 281
    const-string v15, "login_count"

    invoke-interface {v1, v15}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v15

    move-object/from16 v16, v0

    .line 282
    const-string v0, "last_used_ms"

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    .line 283
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v17

    if-eqz v17, :cond_0

    move/from16 v17, v0

    .line 284
    new-instance v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;-><init>()V

    .line 285
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    move/from16 v19, v2

    invoke-static/range {v18 .. v18}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    .line 286
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    .line 287
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    .line 288
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    .line 289
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    .line 290
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    .line 291
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    .line 292
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    move/from16 v18, v3

    .line 293
    invoke-interface {v1, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    .line 294
    invoke-interface {v1, v11}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 295
    invoke-interface {v1, v12}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    iput-wide v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    .line 296
    invoke-interface {v1, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;

    .line 297
    invoke-interface {v1, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    .line 298
    invoke-interface {v1, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    move/from16 v2, v17

    move/from16 v17, v4

    .line 299
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    move-object/from16 v3, v16

    .line 300
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v0, v2

    move-object/from16 v16, v3

    move/from16 v4, v17

    move/from16 v3, v18

    move/from16 v2, v19

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    move-object/from16 v3, v16

    .line 303
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 305
    monitor-exit p0

    return-object v3

    :catchall_1
    move-exception v0

    goto :goto_2

    .line 303
    :goto_1
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 304
    throw v0

    :goto_2
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public declared-synchronized getAllAppConfigs()Ljava/util/Map;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 354
    :try_start_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 355
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT * FROM app_settings"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 357
    :try_start_1
    const-string v2, "pkg"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v2

    .line 358
    const-string v3, "pinned_email"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 359
    const-string v4, "pinned_client_id"

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v4

    .line 360
    const-string v5, "workspace_tag"

    invoke-interface {v1, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 361
    const-string v6, "ask_on_launch"

    invoke-interface {v1, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 362
    const-string v7, "is_favorite"

    invoke-interface {v1, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 363
    const-string v8, "fallback_on_expiry"

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 364
    const-string v9, "pool_mode"

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 365
    :cond_0
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 366
    new-instance v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    invoke-direct {v10}, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;-><init>()V

    .line 367
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    .line 368
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    .line 369
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    .line 370
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    .line 371
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v11, :cond_1

    move v11, v13

    goto :goto_1

    :cond_1
    move v11, v12

    :goto_1
    iput-boolean v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    .line 372
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    if-eqz v11, :cond_2

    move v11, v13

    goto :goto_2

    :cond_2
    move v11, v12

    :goto_2
    iput-boolean v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    if-ltz v8, :cond_3

    .line 373
    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    if-eqz v11, :cond_3

    move v11, v13

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_3
    move v11, v12

    :goto_3
    iput-boolean v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    if-ltz v9, :cond_4

    .line 374
    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    :cond_4
    if-nez v12, :cond_5

    .line 375
    iget-boolean v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    if-eqz v11, :cond_5

    move v12, v13

    :cond_5
    iput v12, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    if-lez v12, :cond_6

    .line 376
    iput-boolean v13, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    .line 377
    :cond_6
    iget-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_0

    iget-object v11, v10, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-interface {v0, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 380
    :cond_7
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 382
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_5

    .line 380
    :goto_4
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 381
    throw v0

    :goto_5
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public declared-synchronized getAllPatchProfiles()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/data/PatchProfile;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 540
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 541
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT profile_json FROM patch_profiles ORDER BY updated_ms DESC"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 544
    :catchall_0
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v2, :cond_1

    .line 546
    :try_start_2
    new-instance v2, Lorg/json/JSONObject;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/PatchProfile;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/PatchProfile;

    move-result-object v2

    .line 547
    iget-object v3, v2, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 552
    :cond_1
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 554
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 552
    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 553
    throw v0

    :goto_1
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public declared-synchronized getAllRecipes()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/data/CloneRecipe;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 464
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 465
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT options_json FROM clone_recipes ORDER BY created_ms DESC"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 467
    :catchall_0
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v2, :cond_0

    .line 469
    :try_start_2
    new-instance v2, Lorg/json/JSONObject;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/CloneRecipe;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/CloneRecipe;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 474
    :cond_0
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 476
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 474
    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 475
    throw v0

    :goto_1
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

.method public declared-synchronized getAllWorkspaces()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 401
    :try_start_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 402
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT DISTINCT workspace_tag FROM app_settings WHERE workspace_tag IS NOT NULL AND workspace_tag != \'\'"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 406
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    .line 407
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 408
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    .line 411
    :cond_1
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 413
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_2

    .line 411
    :goto_1
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 412
    throw v0

    :goto_2
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public declared-synchronized getAppConfig(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;
    .locals 4

    monitor-enter p0

    .line 329
    :try_start_0
    new-instance v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;-><init>()V

    if-eqz p1, :cond_7

    .line 330
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 331
    :cond_0
    iput-object p1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    .line 332
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT * FROM app_settings WHERE pkg=?"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 334
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 335
    const-string v1, "pinned_email"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    .line 336
    const-string v1, "pinned_client_id"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    .line 337
    const-string v1, "workspace_tag"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    .line 338
    const-string v1, "ask_on_launch"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    .line 339
    const-string v1, "is_favorite"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_2

    move v1, v3

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    .line 340
    const-string v1, "fallback_on_expiry"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_3

    .line 341
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    if-eqz v1, :cond_3

    move v1, v3

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_2
    iput-boolean v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    .line 342
    const-string v1, "pool_mode"

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_4

    .line 343
    invoke-interface {p1, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    :cond_4
    if-nez v2, :cond_5

    .line 344
    iget-boolean v1, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    if-eqz v1, :cond_5

    move v2, v3

    :cond_5
    iput v2, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    if-lez v2, :cond_6

    .line 345
    iput-boolean v3, v0, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 348
    :cond_6
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 350
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception p1

    goto :goto_5

    .line 348
    :goto_3
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 349
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 330
    :cond_7
    :goto_4
    monitor-exit p0

    return-object v0

    :goto_5
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public declared-synchronized getBuildHistory()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/data/BuildRecord;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 504
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 505
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT id, file_name, file_path, source_pkg, target_pkg, app_label, size_bytes, hooks_count, verified, created_ms, source_version_code FROM build_history ORDER BY id DESC"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 509
    :goto_0
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 510
    new-instance v2, Lcom/mahaan/tokensupport/data/BuildRecord;

    invoke-direct {v2}, Lcom/mahaan/tokensupport/data/BuildRecord;-><init>()V

    const/4 v3, 0x0

    .line 511
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4

    iput-wide v4, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->id:J

    const/4 v4, 0x1

    .line 512
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    const/4 v5, 0x2

    .line 513
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->filePath:Ljava/lang/String;

    const/4 v5, 0x3

    .line 514
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    const/4 v5, 0x4

    .line 515
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    const/4 v5, 0x5

    .line 516
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    const/4 v5, 0x6

    .line 517
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    iput-wide v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->sizeBytes:J

    const/4 v5, 0x7

    .line 518
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    iput v5, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    const/16 v5, 0x8

    .line 519
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_0

    move v3, v4

    :cond_0
    iput-boolean v3, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    const/16 v3, 0x9

    .line 520
    invoke-interface {v1, v3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->createdMs:J

    .line 521
    invoke-interface {v1}, Landroid/database/Cursor;->getColumnCount()I

    move-result v3

    const/16 v4, 0xa

    if-le v3, v4, :cond_1

    invoke-interface {v1, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    const-wide/16 v3, 0x0

    :goto_1
    iput-wide v3, v2, Lcom/mahaan/tokensupport/data/BuildRecord;->sourceVersionCode:J

    .line 522
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 525
    :cond_2
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 527
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_3

    .line 525
    :goto_2
    :try_start_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 526
    throw v0

    :goto_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public declared-synchronized getPatchProfile(Ljava/lang/String;)Lcom/mahaan/tokensupport/data/PatchProfile;
    .locals 3

    monitor-enter p0

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 558
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 559
    :cond_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT profile_json FROM patch_profiles WHERE source_pkg=?"

    .line 560
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 559
    invoke-virtual {v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 562
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 563
    new-instance v1, Lorg/json/JSONObject;

    const/4 v2, 0x0

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/mahaan/tokensupport/data/PatchProfile;->fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/data/PatchProfile;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 567
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 563
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 567
    :catchall_1
    :cond_1
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 569
    monitor-exit p0

    return-object v0

    :goto_0
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1

    .line 558
    :cond_2
    :goto_1
    monitor-exit p0

    return-object v0
.end method

.method public declared-synchronized getPullEvents(I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/TokenVault$PullEvent;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 432
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 433
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "SELECT ts_ms, caller_pkg, uri_path, email, outcome, bound, detail FROM pull_events ORDER BY id DESC LIMIT ?"

    .line 435
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 433
    invoke-virtual {v1, v2, p1}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 437
    :goto_0
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 438
    new-instance v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/TokenVault$PullEvent;-><init>()V

    const/4 v2, 0x0

    .line 439
    invoke-interface {p1, v2}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    iput-wide v3, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    const/4 v3, 0x1

    .line 440
    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    const/4 v4, 0x2

    .line 441
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->uriPath:Ljava/lang/String;

    const/4 v4, 0x3

    .line 442
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    const/4 v4, 0x4

    .line 443
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    const/4 v4, 0x5

    .line 444
    invoke-interface {p1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    if-eqz v4, :cond_0

    move v2, v3

    :cond_0
    iput-boolean v2, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->bound:Z

    .line 445
    invoke-interface {p1}, Landroid/database/Cursor;->getColumnCount()I

    move-result v2

    const/4 v3, 0x6

    if-le v2, v3, :cond_1

    invoke-interface {p1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    const-string v2, ""

    :goto_1
    iput-object v2, v1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    .line 446
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 449
    :cond_2
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 451
    monitor-exit p0

    return-object v0

    :catchall_1
    move-exception p1

    goto :goto_3

    .line 449
    :goto_2
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 450
    throw v0

    :goto_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public declared-synchronized insertBuildRecord(Lcom/mahaan/tokensupport/data/BuildRecord;)V
    .locals 7

    monitor-enter p0

    if-nez p1, :cond_0

    .line 485
    monitor-exit p0

    return-void

    .line 486
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 487
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 488
    const-string v2, "file_name"

    iget-object v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->fileName:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    const-string v2, "file_path"

    iget-object v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->filePath:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    const-string v2, "source_pkg"

    iget-object v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->sourcePkg:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    const-string v2, "target_pkg"

    iget-object v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->targetPkg:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    const-string v2, "app_label"

    iget-object v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    const-string v2, "size_bytes"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->sizeBytes:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 494
    const-string v2, "hooks_count"

    iget v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->hooksCount:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 495
    const-string v2, "verified"

    iget-boolean v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->verified:Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 496
    const-string v2, "created_ms"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->createdMs:J

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    :goto_0
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 497
    const-string v2, "source_version_code"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/data/BuildRecord;->sourceVersionCode:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 498
    const-string p1, "build_history"

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 499
    const-string p1, "DELETE FROM build_history WHERE id NOT IN (SELECT id FROM build_history ORDER BY id DESC LIMIT 60)"

    invoke-virtual {v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 501
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized insertPullEvent(Lcom/mahaan/tokensupport/TokenVault$PullEvent;)V
    .locals 5

    monitor-enter p0

    .line 417
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 418
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 419
    const-string v2, "ts_ms"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 420
    const-string v2, "caller_pkg"

    iget-object v3, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->callerPkg:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 421
    const-string v2, "uri_path"

    iget-object v3, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->uriPath:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    const-string v2, "email"

    iget-object v3, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 423
    const-string v2, "outcome"

    iget-object v3, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->outcome:Ljava/lang/String;

    invoke-static {v3}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    const-string v2, "bound"

    iget-boolean v3, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->bound:Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 425
    const-string v2, "detail"

    iget-object p1, p1, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->detail:Ljava/lang/String;

    invoke-static {p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 426
    const-string p1, "pull_events"

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    .line 427
    const-string p1, "DELETE FROM pull_events WHERE id NOT IN (SELECT id FROM pull_events ORDER BY id DESC LIMIT 200)"

    invoke-virtual {v0, p1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 429
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized markAccountUsed(Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 322
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 323
    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 324
    const-string v1, "last_used_ms"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 325
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    const-string v2, "accounts"

    const-string v3, "LOWER(account_key)=LOWER(?)"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, v0, v3, p1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 322
    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0

    .line 58
    const-string p0, "CREATE TABLE IF NOT EXISTS accounts (account_key TEXT PRIMARY KEY,id_token TEXT NOT NULL,access_token TEXT,email TEXT,name TEXT,subject TEXT,audience TEXT,issuer TEXT,picture_url TEXT,issued_at_sec INTEGER,expires_at_sec INTEGER,captured_at_ms INTEGER,source_label TEXT,nickname TEXT,login_count INTEGER,last_used_ms INTEGER DEFAULT 0)"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 76
    const-string p0, "CREATE TABLE IF NOT EXISTS app_settings (pkg TEXT PRIMARY KEY,pinned_email TEXT,pinned_client_id TEXT,workspace_tag TEXT,ask_on_launch INTEGER DEFAULT 0,is_favorite INTEGER DEFAULT 0,fallback_on_expiry INTEGER DEFAULT 0,pool_mode INTEGER DEFAULT 0)"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 86
    const-string p0, "CREATE TABLE IF NOT EXISTS patch_profiles (source_pkg TEXT PRIMARY KEY,profile_json TEXT NOT NULL,updated_ms INTEGER)"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 91
    const-string p0, "CREATE TABLE IF NOT EXISTS pull_events (id INTEGER PRIMARY KEY AUTOINCREMENT,ts_ms INTEGER,caller_pkg TEXT,uri_path TEXT,email TEXT,outcome TEXT,bound INTEGER DEFAULT 0,detail TEXT DEFAULT \'\')"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 101
    const-string p0, "CREATE TABLE IF NOT EXISTS clone_recipes (name TEXT PRIMARY KEY,options_json TEXT NOT NULL,created_ms INTEGER)"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 106
    const-string p0, "CREATE TABLE IF NOT EXISTS build_history (id INTEGER PRIMARY KEY AUTOINCREMENT,file_name TEXT,file_path TEXT,source_pkg TEXT,target_pkg TEXT,app_label TEXT,size_bytes INTEGER,hooks_count INTEGER,verified INTEGER,created_ms INTEGER,source_version_code INTEGER DEFAULT 0)"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 119
    invoke-static {p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->seedDefaultRecipes(Landroid/database/sqlite/SQLiteDatabase;)V

    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 0

    .line 124
    invoke-virtual {p0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    const/4 p0, 0x2

    .line 125
    const-string p3, "app_settings"

    if-ge p2, p0, :cond_0

    .line 126
    const-string p0, "fallback_on_expiry"

    invoke-static {p1, p3, p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->hasColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 128
    :try_start_0
    const-string p0, "ALTER TABLE app_settings ADD COLUMN fallback_on_expiry INTEGER DEFAULT 0"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/4 p0, 0x3

    if-ge p2, p0, :cond_3

    .line 134
    const-string p0, "pool_mode"

    invoke-static {p1, p3, p0}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->hasColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 136
    :try_start_1
    const-string p0, "ALTER TABLE app_settings ADD COLUMN pool_mode INTEGER DEFAULT 0"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 137
    const-string p0, "UPDATE app_settings SET pool_mode = 1 WHERE fallback_on_expiry = 1 AND pool_mode = 0"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 141
    :catchall_1
    :cond_1
    const-string p0, "pull_events"

    const-string p2, "detail"

    invoke-static {p1, p0, p2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->hasColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 143
    :try_start_2
    const-string p0, "ALTER TABLE pull_events ADD COLUMN detail TEXT DEFAULT \'\'"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 147
    :catchall_2
    :cond_2
    const-string p0, "build_history"

    const-string p2, "source_version_code"

    invoke-static {p1, p0, p2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->hasColumn(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_3

    .line 149
    :try_start_3
    const-string p0, "ALTER TABLE build_history ADD COLUMN source_version_code INTEGER DEFAULT 0"

    invoke-virtual {p1, p0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_3
    return-void
.end method

.method public declared-synchronized saveAppConfig(Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;)V
    .locals 4

    monitor-enter p0

    if-eqz p1, :cond_4

    .line 386
    :try_start_0
    iget-object v0, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 387
    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 388
    const-string v1, "pkg"

    iget-object v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 389
    const-string v1, "pinned_email"

    iget-object v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedEmail:Ljava/lang/String;

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    const-string v1, "pinned_client_id"

    iget-object v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->pinnedClientId:Ljava/lang/String;

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    const-string v1, "workspace_tag"

    iget-object v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->workspaceTag:Ljava/lang/String;

    invoke-static {v2}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    const-string v1, "ask_on_launch"

    iget-boolean v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->askOnLaunch:Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 393
    const-string v1, "is_favorite"

    iget-boolean v2, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->isFavorite:Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 394
    iget v1, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->poolMode:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    iget-boolean p1, p1, Lcom/mahaan/tokensupport/data/VaultDbHelper$AppConfig;->fallbackOnExpiry:Z

    if-eqz p1, :cond_2

    move v1, v3

    goto :goto_0

    :cond_2
    move v1, v2

    .line 395
    :goto_0
    const-string p1, "fallback_on_expiry"

    if-lez v1, :cond_3

    move v2, v3

    :cond_3
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 396
    const-string p1, "pool_mode"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 397
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const-string v1, "app_settings"

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 386
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_4
    :goto_1
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized savePatchProfile(Lcom/mahaan/tokensupport/data/PatchProfile;)V
    .locals 6

    monitor-enter p0

    if-eqz p1, :cond_2

    .line 531
    :try_start_0
    iget-object v0, p1, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 532
    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 533
    const-string v1, "source_pkg"

    iget-object v2, p1, Lcom/mahaan/tokensupport/data/PatchProfile;->sourcePkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 534
    const-string v1, "profile_json"

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/data/PatchProfile;->toJson()Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    const-string v1, "updated_ms"

    iget-wide v2, p1, Lcom/mahaan/tokensupport/data/PatchProfile;->updatedMs:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 536
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    const-string v1, "patch_profiles"

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 537
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 531
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_2
    :goto_1
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized saveRecipe(Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_1

    .line 459
    :try_start_0
    iget-object v0, p1, Lcom/mahaan/tokensupport/data/CloneRecipe;->name:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 460
    :cond_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mahaan/tokensupport/data/VaultDbHelper;->insertRecipe(Landroid/database/sqlite/SQLiteDatabase;Lcom/mahaan/tokensupport/data/CloneRecipe;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 461
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 459
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_1
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized upsertAccount(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 5

    monitor-enter p0

    if-eqz p1, :cond_a

    .line 205
    :try_start_0
    iget-object v0, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_9

    .line 206
    :cond_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 207
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->accountKey(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Ljava/lang/String;

    move-result-object v1

    .line 208
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 209
    const-string v3, "account_key"

    invoke-virtual {v2, v3, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    const-string v1, "id_token"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    const-string v1, "access_token"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v3, ""

    :goto_0
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    const-string v1, "email"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    const-string v3, ""

    :goto_1
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    const-string v1, "name"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    if-eqz v3, :cond_3

    goto :goto_2

    :cond_3
    const-string v3, ""

    :goto_2
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    const-string v1, "subject"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    const-string v3, ""

    :goto_3
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    const-string v1, "audience"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    const-string v3, ""

    :goto_4
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    const-string v1, "issuer"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    if-eqz v3, :cond_6

    goto :goto_5

    :cond_6
    const-string v3, ""

    :goto_5
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    const-string v1, "picture_url"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    if-eqz v3, :cond_7

    goto :goto_6

    :cond_7
    const-string v3, ""

    :goto_6
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    const-string v1, "issued_at_sec"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 219
    const-string v1, "expires_at_sec"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 220
    const-string v1, "captured_at_ms"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 221
    const-string v1, "source_label"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;

    if-eqz v3, :cond_8

    goto :goto_7

    :cond_8
    const-string v3, ""

    :goto_7
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 222
    const-string v1, "nickname"

    iget-object v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    if-eqz v3, :cond_9

    goto :goto_8

    :cond_9
    const-string v3, ""

    :goto_8
    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    const-string v1, "login_count"

    iget v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    const/4 v4, 0x1

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 224
    const-string v1, "last_used_ms"

    iget-wide v3, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v2, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 225
    const-string p1, "accounts"

    const/4 v1, 0x0

    const/4 v3, 0x5

    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    .line 205
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_a
    :goto_9
    monitor-exit p0

    return-void
.end method
