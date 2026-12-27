.class public final Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/JwtUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TokenInfo"
.end annotation


# instance fields
.field public accessToken:Ljava/lang/String;

.field public audience:Ljava/lang/String;

.field public capturedAtMs:J

.field public email:Ljava/lang/String;

.field public expiresAtSec:J

.field public idToken:Ljava/lang/String;

.field public issuedAtSec:J

.field public issuer:Ljava/lang/String;

.field public lastUsedMs:J

.field public loginCount:I

.field public name:Ljava/lang/String;

.field public nickname:Ljava/lang/String;

.field public pictureUrl:Ljava/lang/String;

.field public sourceLabel:Ljava/lang/String;

.field public subject:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    .line 22
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    .line 23
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    .line 25
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    .line 27
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    .line 28
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 29
    iput-wide v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    .line 30
    iput-wide v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 31
    iput-wide v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    .line 32
    iput-wide v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    .line 33
    const-string v1, "OAuth Capture"

    iput-object v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;

    .line 34
    iput-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    const/4 v0, 0x1

    .line 35
    iput v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    return-void
.end method

.method public static fromJson(Lorg/json/JSONObject;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 166
    :cond_0
    const-string v1, "idToken"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 167
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v0

    .line 170
    :cond_1
    const-string v0, "sourceLabel"

    const-string v3, "Saved"

    invoke-virtual {p0, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/mahaan/tokensupport/JwtUtils;->decodeJwt(Ljava/lang/String;Ljava/lang/String;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object v0

    if-nez v0, :cond_2

    .line 172
    new-instance v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;-><init>()V

    .line 173
    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    .line 175
    :cond_2
    const-string v1, "accessToken"

    iget-object v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    .line 176
    const-string v1, "email"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    .line 177
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    .line 179
    :cond_3
    const-string v1, "name"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 180
    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    .line 182
    :cond_4
    iget-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "subject"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    .line 183
    :cond_5
    iget-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "audience"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    .line 184
    :cond_6
    iget-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "issuer"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    .line 185
    :cond_7
    iget-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "pictureUrl"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    .line 186
    :cond_8
    iget-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-gtz v1, :cond_9

    const-string v1, "issuedAtSec"

    invoke-virtual {p0, v1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    .line 187
    :cond_9
    const-string v1, "expiresAtSec"

    invoke-virtual {p0, v1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long v3, v3, v5

    if-lez v3, :cond_a

    .line 188
    invoke-virtual {p0, v1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    .line 190
    :cond_a
    const-string v1, "capturedAtMs"

    iget-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    invoke-virtual {p0, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    .line 191
    const-string v1, "lastUsedMs"

    invoke-virtual {p0, v1, v5, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    iput-wide v3, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    .line 192
    const-string v1, "nickname"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    .line 193
    const-string v1, "loginCount"

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iput p0, v0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    return-object v0
.end method


# virtual methods
.method public displayEmail()Ljava/lang/String;
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 62
    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    return-object p0

    .line 64
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sub:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 67
    :cond_1
    const-string p0, "google-account"

    return-object p0
.end method

.method public displayWithNickname()Ljava/lang/String;
    .locals 3

    .line 71
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v0

    .line 72
    iget-object v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 73
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "] "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public formatExpiryClock()Ljava/lang/String;
    .locals 6

    .line 103
    iget-wide v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 104
    const-string p0, "?"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    .line 106
    invoke-static {v0}, Ljava/text/DateFormat;->getTimeInstance(I)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public formatPrettyReport()Ljava/lang/String;
    .locals 11

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Account: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->displayEmail()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 112
    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 113
    const-string v2, "Name: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 115
    :cond_0
    const-string v2, "Source: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\nStatus: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x0

    .line 116
    invoke-virtual {p0, v2, v3}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->isExpired(J)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "EXPIRED"

    goto :goto_0

    :cond_1
    const-string v4, "VALID"

    :goto_0
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    const-string v4, " ("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->formatShortRemaining()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ")\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 118
    iget-wide v5, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    cmp-long v5, v5, v2

    const-wide/16 v6, 0x3e8

    if-lez v5, :cond_2

    .line 119
    const-string v5, "Issued: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v5

    new-instance v8, Ljava/util/Date;

    iget-wide v9, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    mul-long/2addr v9, v6

    invoke-direct {v8, v9, v10}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v5, v8}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 121
    :cond_2
    iget-wide v8, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    cmp-long v2, v8, v2

    if-lez v2, :cond_3

    .line 122
    const-string v2, "Expires: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v2

    new-instance v3, Ljava/util/Date;

    iget-wide v8, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    mul-long/2addr v8, v6

    invoke-direct {v3, v8, v9}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v2, v3}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 124
    :cond_3
    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 125
    const-string v2, "Issuer (iss): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 127
    :cond_4
    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    .line 128
    const-string v2, "Audience (aud): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->matchesExpectedAudience()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "  [ShareChat Match]"

    goto :goto_1

    :cond_5
    const-string v2, "  [Mismatch!]"

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 131
    :cond_6
    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 132
    const-string v2, "Subject (sub): "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 134
    :cond_7
    const-string v1, "Access Token: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, " chars)"

    if-eqz v1, :cond_8

    const-string v1, "none"

    goto :goto_2

    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "present ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nID Token: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    iget-object v1, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-static {v1}, Lcom/mahaan/tokensupport/JwtUtils;->maskToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public formatShortRemaining()Ljava/lang/String;
    .locals 4

    .line 92
    iget-wide v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 93
    const-string p0, "unknown TTL"

    return-object p0

    .line 95
    :cond_0
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_1

    .line 97
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "expired "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    neg-long v0, v0

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/JwtUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ago"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 99
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0, v1}, Lcom/mahaan/tokensupport/JwtUtils;->formatDuration(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " left"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isExpired(J)Z
    .locals 6

    .line 38
    iget-wide v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 41
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 42
    iget-wide v4, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    add-long/2addr v4, p1

    cmp-long p0, v2, v4

    if-ltz p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v1
.end method

.method public matchesClientId(Ljava/lang/String;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 57
    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public matchesExpectedAudience()Z
    .locals 1

    .line 53
    const-string v0, "412826138735-6o0drbg0d3nbsk9d1hoe8asuhgpnr4gg.apps.googleusercontent.com"

    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public remainingSeconds()J
    .locals 6

    .line 46
    iget-wide v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gtz p0, :cond_0

    return-wide v2

    .line 49
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public toJson()Lorg/json/JSONObject;
    .locals 4

    .line 140
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 142
    :try_start_0
    const-string v1, "idToken"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->idToken:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 143
    const-string v1, "accessToken"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->accessToken:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 144
    const-string v1, "email"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 145
    const-string v1, "name"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 146
    const-string v1, "subject"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->subject:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 147
    const-string v1, "audience"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->audience:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 148
    const-string v1, "issuer"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuer:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 149
    const-string v1, "pictureUrl"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->pictureUrl:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 150
    const-string v1, "issuedAtSec"

    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 151
    const-string v1, "expiresAtSec"

    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 152
    const-string v1, "capturedAtMs"

    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->capturedAtMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 153
    const-string v1, "lastUsedMs"

    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->lastUsedMs:J

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 154
    const-string v1, "sourceLabel"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->sourceLabel:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 155
    const-string v1, "nickname"

    iget-object v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->nickname:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 156
    const-string v1, "loginCount"

    iget p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->loginCount:I

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-object v0
.end method

.method public ttlFraction()F
    .locals 8

    .line 79
    iget-wide v0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 82
    :cond_0
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->remainingSeconds()J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-gtz v0, :cond_1

    return v1

    .line 86
    :cond_1
    iget-wide v6, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->issuedAtSec:J

    cmp-long v0, v6, v2

    if-lez v0, :cond_2

    iget-wide v2, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->expiresAtSec:J

    cmp-long p0, v2, v6

    if-lez p0, :cond_2

    sub-long/2addr v2, v6

    goto :goto_0

    :cond_2
    const-wide/16 v2, 0xe10

    :goto_0
    long-to-float p0, v4

    long-to-float v0, v2

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 88
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method
