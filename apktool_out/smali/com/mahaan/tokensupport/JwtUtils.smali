.class public final Lcom/mahaan/tokensupport/JwtUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/JwtUtils$ParseResult;,
        Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    }
.end annotation


# static fields
.field public static final SHARECHAT_CLIENT_ID:Ljava/lang/String; = "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 8

    .line 302
    const-string v0, ""

    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils;->looksLikeJwt(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 306
    :cond_0
    :try_start_0
    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    .line 307
    aget-object v1, v1, v3

    const/16 v3, 0xb

    invoke-static {v1, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    .line 308
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 310
    new-instance v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;-><init>()V

    .line 311
    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    .line 312
    const-string p0, "email"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    .line 313
    const-string p0, "name"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    .line 314
    const-string p0, "sub"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    .line 315
    const-string p0, "aud"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    .line 316
    const-string p0, "iss"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    .line 317
    const-string p0, "picture"

    invoke-virtual {v3, p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    .line 318
    const-string p0, "iat"

    const-wide/16 v4, 0x0

    invoke-virtual {v3, p0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v6

    iput-wide v6, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    .line 319
    const-string p0, "exp"

    invoke-virtual {v3, p0, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 320
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    if-eqz p1, :cond_1

    goto :goto_0

    .line 321
    :cond_1
    const-string p1, "OAuth Capture"

    :goto_0
    iput-object p1, v1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    return-object v2
.end method

.method private static extractParamsSegment(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 337
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x23

    .line 338
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/16 v1, 0x3f

    .line 339
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 340
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    if-ltz v1, :cond_1

    add-int/lit8 v3, v1, 0x1

    .line 341
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    if-le v0, v1, :cond_0

    move v1, v0

    goto :goto_0

    .line 342
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    :goto_0
    if-le v1, v3, :cond_1

    .line 344
    invoke-virtual {v2, p0, v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_1
    const/4 v1, 0x1

    if-ltz v0, :cond_3

    add-int/2addr v0, v1

    .line 347
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_3

    .line 348
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_2

    const/16 v3, 0x26

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 349
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v2, p0, v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 351
    :cond_3
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 352
    :cond_4
    :goto_1
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    return-object p0

    .line 353
    :cond_6
    :goto_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1
.end method

.method public static formatDuration(J)Ljava/lang/String;
    .locals 8

    const-wide/16 v0, 0x0

    .line 377
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v2, 0xe10

    .line 378
    div-long v4, p0, v2

    .line 379
    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    .line 380
    rem-long/2addr p0, v6

    cmp-long v6, v4, v0

    if-lez v6, :cond_0

    .line 382
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%dh %02dm"

    invoke-static {p0, v0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    cmp-long v0, v2, v0

    if-lez v0, :cond_1

    .line 385
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%dm %02ds"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 387
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "s"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static looksLikeJwt(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 332
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\."

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 333
    array-length v1, p0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    aget-object p0, p0, v1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    return v1

    :cond_1
    return v0
.end method

.method public static maskToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_2

    .line 367
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 370
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_1

    return-object p0

    .line 373
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x8

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 368
    :cond_2
    :goto_0
    const-string p0, "(empty)"

    return-object p0
.end method

.method public static parseOAuthPayload(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;
    .locals 13

    .line 220
    const-string v0, "Empty input."

    if-nez p0, :cond_0

    .line 221
    invoke-static {v0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    .line 223
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 224
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_3

    const-string v1, "\""

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 225
    :cond_1
    const-string v1, "\'"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 226
    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 228
    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 229
    invoke-static {v0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    .line 233
    :cond_4
    const-string v0, "="

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils;->looksLikeJwt(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 234
    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/JwtUtils;->decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p0

    if-eqz p0, :cond_5

    .line 235
    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->ok(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    :cond_5
    const-string p0, "Could not decode JWT payload."

    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    .line 239
    :cond_6
    const-string v0, "{"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "access_token"

    const-string v2, "credential"

    const-string v3, "id_token"

    const-string v4, ""

    if-eqz v0, :cond_7

    .line 241
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 242
    const-string v5, "idToken"

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 243
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    .line 244
    invoke-static {v5, p1}, Lcom/mahaan/tokensupport/JwtUtils;->decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v5

    if-eqz v5, :cond_7

    .line 246
    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    .line 247
    invoke-static {v5}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->ok(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 254
    :catchall_0
    :cond_7
    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils;->extractParamsSegment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 260
    const-string v0, "&"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 261
    array-length v0, p0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v9, v5

    move-object v7, v6

    move-object v8, v7

    :goto_0
    if-ge v9, v0, :cond_f

    aget-object v10, p0, v9

    .line 262
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_8

    goto :goto_1

    :cond_8
    const/16 v11, 0x3d

    .line 265
    invoke-virtual {v10, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-gtz v11, :cond_9

    goto :goto_1

    .line 269
    :cond_9
    invoke-virtual {v10, v5, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/mahaan/tokensupport/JwtUtils;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    .line 270
    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/mahaan/tokensupport/JwtUtils;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 271
    invoke-virtual {v3, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    :cond_a
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_b

    move-object v6, v10

    goto :goto_1

    .line 273
    :cond_b
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_c

    move-object v4, v10

    goto :goto_1

    .line 275
    :cond_c
    const-string v11, "error"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_d

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_d

    move-object v7, v10

    goto :goto_1

    .line 277
    :cond_d
    const-string v11, "error_description"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_e

    move-object v8, v10

    :cond_e
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_f
    if-eqz v6, :cond_12

    .line 282
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_10

    goto :goto_2

    .line 293
    :cond_10
    invoke-static {v6, p1}, Lcom/mahaan/tokensupport/JwtUtils;->decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p0

    if-nez p0, :cond_11

    .line 295
    const-string p0, "Invalid id_token JWT structure."

    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    .line 297
    :cond_11
    iput-object v4, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    .line 298
    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->ok(Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_2
    if-eqz v7, :cond_14

    .line 284
    const-string p0, "Google OAuth error: "

    invoke-virtual {p0, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz v8, :cond_13

    .line 285
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_13

    .line 286
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " ("

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 288
    :cond_13
    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0

    .line 290
    :cond_14
    const-string p0, "No id_token found in redirect/input."

    invoke-static {p0}, Lcom/mahaan/tokensupport/JwtUtils$ParseResult;->fail(Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$ParseResult;

    move-result-object p0

    return-object p0
.end method

.method private static urlDecode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 360
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object p0
.end method
