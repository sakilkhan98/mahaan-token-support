.class public Lcom/mahaan/tokensupport/TokenProvider;
.super Landroid/content/ContentProvider;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    .line 107
    const-string p0, "vnd.android.cursor.item/vnd.com.mahaan.tokensupport.token"

    return-object p0
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 21

    move-object/from16 v0, p1

    .line 23
    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v0, :cond_0

    .line 24
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, "/token"

    .line 25
    :goto_0
    const-string v3, "/info"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "/status"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    :goto_2
    if-eqz v3, :cond_3

    .line 28
    new-instance v6, Landroid/database/MatrixCursor;

    const-string v12, "caller"

    const-string v13, "bound"

    const-string v7, "token"

    const-string v8, "email"

    const-string v9, "exp"

    const-string v10, "name"

    const-string v11, "valid"

    filled-new-array/range {v7 .. v13}, [Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    :goto_3
    move-object v7, v6

    goto :goto_4

    .line 29
    :cond_3
    new-instance v6, Landroid/database/MatrixCursor;

    const-string v7, "token"

    const-string v8, "email"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    goto :goto_3

    :goto_4
    if-nez v1, :cond_4

    goto/16 :goto_b

    .line 35
    :cond_4
    invoke-virtual/range {p0 .. p0}, Landroid/content/ContentProvider;->getCallingPackage()Ljava/lang/String;

    move-result-object v6

    .line 36
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    if-eqz v0, :cond_5

    .line 37
    const-string v9, "test"

    invoke-virtual {v0, v9}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "1"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    const/4 v9, 0x1

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    :goto_5
    if-eqz v8, :cond_6

    if-eqz v0, :cond_6

    .line 41
    const-string v10, "pkg"

    invoke-virtual {v0, v10}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_6

    .line 42
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_6

    :cond_6
    move-object v10, v6

    :goto_6
    xor-int/lit8 v11, v8, 0x1

    .line 47
    invoke-static {v1, v10, v11}, Lcom/mahaan/tokensupport/TokenVault;->resolveTokenForCaller(Landroid/content/Context;Ljava/lang/String;Z)Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    move-result-object v11

    if-eqz v8, :cond_8

    if-eqz v9, :cond_7

    .line 48
    const-string v6, "self-test"

    goto :goto_7

    :cond_7
    const-string v6, "internal"

    .line 50
    :cond_8
    :goto_7
    const-string v12, ""

    if-eqz v3, :cond_b

    .line 51
    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v3, :cond_c

    .line 53
    invoke-virtual {v11}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v3

    if-eqz v3, :cond_9

    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v3, v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    move-object v13, v3

    goto :goto_8

    :cond_9
    move-object v13, v12

    :goto_8
    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 54
    invoke-virtual {v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v14

    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-wide v4, v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 55
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v3, v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    .line 57
    invoke-virtual {v11}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    if-eqz v6, :cond_a

    move-object/from16 v18, v6

    goto :goto_9

    :cond_a
    move-object/from16 v18, v12

    .line 59
    :goto_9
    iget-boolean v4, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromBinding:Z

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    move-object/from16 v16, v3

    filled-new-array/range {v13 .. v19}, [Ljava/lang/Object;

    move-result-object v3

    .line 52
    invoke-virtual {v7, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    goto :goto_a

    .line 62
    :cond_b
    invoke-virtual {v11}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 63
    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v4, v3, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v7, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_c
    :goto_a
    if-eqz v8, :cond_e

    if-eqz v9, :cond_d

    goto :goto_c

    :cond_d
    :goto_b
    return-object v7

    .line 69
    :cond_e
    :goto_c
    iget-object v3, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-eqz v3, :cond_f

    invoke-virtual {v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v12

    :cond_f
    move-object v3, v12

    .line 70
    iget-object v4, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    if-nez v4, :cond_10

    .line 71
    const-string v4, "EMPTY"

    goto :goto_d

    .line 72
    :cond_10
    iget-boolean v4, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->expiredBlocked:Z

    if-eqz v4, :cond_11

    .line 73
    const-string v4, "BLOCKED_EXPIRED"

    goto :goto_d

    .line 74
    :cond_11
    iget-boolean v4, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromAutoPool:Z

    if-eqz v4, :cond_12

    .line 75
    const-string v4, "SERVED_POOL"

    goto :goto_d

    .line 76
    :cond_12
    iget-boolean v4, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromFallback:Z

    if-eqz v4, :cond_13

    .line 77
    const-string v4, "SERVED_FALLBACK"

    goto :goto_d

    .line 79
    :cond_13
    iget-boolean v4, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromBinding:Z

    if-eqz v4, :cond_14

    const-string v4, "SERVED_BOUND"

    goto :goto_d

    :cond_14
    const-string v4, "SERVED"

    :goto_d
    const/4 v5, 0x0

    if-eqz v0, :cond_15

    .line 81
    const-string v8, "api"

    invoke-virtual {v0, v8}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_e

    :cond_15
    move-object v8, v5

    :goto_e
    if-eqz v0, :cond_16

    .line 82
    const-string v5, "cid"

    invoke-virtual {v0, v5}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_16
    if-eqz v5, :cond_17

    .line 83
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    .line 84
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    .line 85
    :cond_17
    invoke-static {v1, v10}, Lcom/mahaan/tokensupport/TokenVault;->resolveExpectedClientId(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 86
    :goto_f
    invoke-virtual {v11}, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->canServe()Z

    move-result v5

    if-eqz v5, :cond_18

    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object v5, v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    if-eqz v5, :cond_18

    .line 87
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_18

    if-eqz v0, :cond_18

    .line 88
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_18

    iget-object v5, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->token:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    .line 89
    invoke-virtual {v5, v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesClientId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    goto :goto_10

    :cond_18
    const/4 v0, 0x0

    .line 90
    :goto_10
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v8, :cond_19

    .line 91
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_19

    .line 92
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_19
    if-eqz v0, :cond_1b

    .line 95
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1a

    const-string v0, " \u00b7 "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    :cond_1a
    const-string v0, "AUD_MISMATCH"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    :cond_1b
    iget-boolean v0, v11, Lcom/mahaan/tokensupport/TokenVault$ResolveResult;->fromBinding:Z

    .line 99
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v20, v5

    move v5, v0

    move-object v0, v1

    move-object v1, v6

    move-object/from16 v6, v20

    .line 98
    invoke-static/range {v0 .. v6}, Lcom/mahaan/tokensupport/TokenVault;->recordProviderQuery(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    return-object v7
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
