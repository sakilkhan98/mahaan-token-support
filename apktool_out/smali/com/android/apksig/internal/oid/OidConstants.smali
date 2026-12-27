.class public Lcom/android/apksig/internal/oid/OidConstants;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/internal/oid/OidConstants$OidToUserFriendlyNameMapper;
    }
.end annotation


# static fields
.field public static final OID_DIGEST_MD5:Ljava/lang/String; = "1.2.840.113549.2.5"

.field public static final OID_DIGEST_SHA1:Ljava/lang/String; = "1.3.14.3.2.26"

.field public static final OID_DIGEST_SHA224:Ljava/lang/String; = "2.16.840.1.101.3.4.2.4"

.field public static final OID_DIGEST_SHA256:Ljava/lang/String; = "2.16.840.1.101.3.4.2.1"

.field public static final OID_DIGEST_SHA384:Ljava/lang/String; = "2.16.840.1.101.3.4.2.2"

.field public static final OID_DIGEST_SHA512:Ljava/lang/String; = "2.16.840.1.101.3.4.2.3"

.field public static final OID_SIG_DSA:Ljava/lang/String; = "1.2.840.10040.4.1"

.field public static final OID_SIG_EC_PUBLIC_KEY:Ljava/lang/String; = "1.2.840.10045.2.1"

.field public static final OID_SIG_MD5_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.4"

.field public static final OID_SIG_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.1"

.field public static final OID_SIG_SHA1_WITH_DSA:Ljava/lang/String; = "1.2.840.10040.4.3"

.field public static final OID_SIG_SHA1_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.1"

.field public static final OID_SIG_SHA1_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.5"

.field public static final OID_SIG_SHA224_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.1"

.field public static final OID_SIG_SHA224_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.1"

.field public static final OID_SIG_SHA224_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.14"

.field public static final OID_SIG_SHA256_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.2"

.field public static final OID_SIG_SHA256_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.2"

.field public static final OID_SIG_SHA256_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.11"

.field public static final OID_SIG_SHA384_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.3"

.field public static final OID_SIG_SHA384_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.3"

.field public static final OID_SIG_SHA384_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.12"

.field public static final OID_SIG_SHA512_WITH_DSA:Ljava/lang/String; = "2.16.840.1.101.3.4.3.4"

.field public static final OID_SIG_SHA512_WITH_ECDSA:Ljava/lang/String; = "1.2.840.10045.4.3.4"

.field public static final OID_SIG_SHA512_WITH_RSA:Ljava/lang/String; = "1.2.840.113549.1.1.13"

.field public static final OID_TO_JCA_DIGEST_ALG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final OID_TO_JCA_SIGNATURE_ALG:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/util/InclusiveIntRange;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 23

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/apksig/internal/oid/OidConstants;->SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;

    const/4 v0, 0x0

    .line 62
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v1

    filled-new-array {v1}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v1

    .line 60
    const-string v2, "1.2.840.113549.2.5"

    const-string v3, "1.2.840.113549.1.1.1"

    invoke-static {v2, v3, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v1, 0x8

    .line 65
    invoke-static {v0, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v1

    const/16 v3, 0x15

    invoke-static {v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v4

    filled-new-array {v1, v4}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v1

    .line 63
    const-string v4, "1.2.840.113549.1.1.4"

    invoke-static {v2, v4, v1}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v1, 0x17

    .line 68
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 66
    const-string v6, "1.2.840.113549.1.1.5"

    invoke-static {v2, v6, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 71
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 69
    const-string v7, "1.2.840.113549.1.1.14"

    invoke-static {v2, v7, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 74
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 72
    const-string v8, "1.2.840.113549.1.1.11"

    invoke-static {v2, v8, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 77
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 75
    const-string v9, "1.2.840.113549.1.1.12"

    invoke-static {v2, v9, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 80
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 78
    const-string v10, "1.2.840.113549.1.1.13"

    invoke-static {v2, v10, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 84
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 82
    const-string v11, "1.3.14.3.2.26"

    const-string v12, "1.2.840.113549.1.1.1"

    invoke-static {v11, v12, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 87
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 85
    invoke-static {v11, v4, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 90
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 88
    invoke-static {v11, v6, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 93
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 91
    invoke-static {v11, v7, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 96
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 94
    invoke-static {v11, v8, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 99
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 97
    invoke-static {v11, v9, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 102
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 100
    invoke-static {v11, v10, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v5, 0x8

    .line 106
    invoke-static {v0, v5}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    invoke-static {v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v12

    filled-new-array {v5, v12}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 104
    const-string v12, "2.16.840.1.101.3.4.2.4"

    const-string v13, "1.2.840.113549.1.1.1"

    invoke-static {v12, v13, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 109
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 107
    invoke-static {v12, v4, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 112
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 110
    invoke-static {v12, v6, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v5, 0x8

    .line 115
    invoke-static {v0, v5}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    invoke-static {v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v13

    filled-new-array {v5, v13}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 113
    invoke-static {v12, v7, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 118
    invoke-static {v3, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 116
    invoke-static {v12, v8, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 121
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 119
    invoke-static {v12, v9, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 124
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 122
    invoke-static {v12, v10, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v5, 0x8

    .line 128
    invoke-static {v0, v5}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    const/16 v13, 0x12

    invoke-static {v13}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v14

    filled-new-array {v5, v14}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 126
    const-string v14, "2.16.840.1.101.3.4.2.1"

    const-string v15, "1.2.840.113549.1.1.1"

    invoke-static {v14, v15, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 131
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 129
    invoke-static {v14, v4, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 134
    invoke-static {v3, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 132
    invoke-static {v14, v6, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 137
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 135
    invoke-static {v14, v7, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v5, 0x8

    .line 140
    invoke-static {v0, v5}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    invoke-static {v13}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v15

    filled-new-array {v5, v15}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 138
    invoke-static {v14, v8, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 143
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 141
    invoke-static {v14, v9, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 146
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 144
    invoke-static {v14, v10, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 150
    invoke-static {v13}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    filled-new-array {v5}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v5

    .line 148
    const-string v15, "2.16.840.1.101.3.4.2.2"

    move/from16 v16, v0

    const-string v0, "1.2.840.113549.1.1.1"

    invoke-static {v15, v0, v5}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 153
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 151
    invoke-static {v15, v4, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 156
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 154
    invoke-static {v15, v6, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 159
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 157
    invoke-static {v15, v7, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 162
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 160
    invoke-static {v15, v8, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 165
    invoke-static {v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 163
    invoke-static {v15, v9, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 168
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 166
    invoke-static {v15, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 172
    invoke-static {v13}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 170
    const-string v5, "2.16.840.1.101.3.4.2.3"

    move/from16 v17, v13

    const-string v13, "1.2.840.113549.1.1.1"

    invoke-static {v5, v13, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 175
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 173
    invoke-static {v5, v4, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 178
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 176
    invoke-static {v5, v6, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 181
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 179
    invoke-static {v5, v7, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 184
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 182
    invoke-static {v5, v8, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 187
    invoke-static {v3, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 185
    invoke-static {v5, v9, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 190
    invoke-static {v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 188
    invoke-static {v5, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 194
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 192
    const-string v13, "1.2.840.10040.4.3"

    invoke-static {v2, v13, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 197
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    move-object/from16 v18, v10

    .line 195
    const-string v10, "2.16.840.1.101.3.4.3.1"

    invoke-static {v2, v10, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 200
    invoke-static {v3, v1}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 198
    const-string v1, "2.16.840.1.101.3.4.3.2"

    invoke-static {v2, v1, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 204
    invoke-static/range {v16 .. v16}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 202
    const-string v3, "1.2.840.10040.4.1"

    invoke-static {v11, v3, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v0, 0x9

    .line 207
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 205
    invoke-static {v11, v13, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v0, 0x15

    const/16 v3, 0x17

    .line 210
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v16

    move-object/from16 v20, v9

    filled-new-array/range {v16 .. v16}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v9

    .line 208
    invoke-static {v11, v10, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 213
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v9

    filled-new-array {v9}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v9

    .line 211
    invoke-static {v11, v1, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v9, 0x16

    .line 217
    invoke-static {v9}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v9

    filled-new-array {v9}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v9

    move-object/from16 v21, v8

    .line 215
    const-string v8, "1.2.840.10040.4.1"

    invoke-static {v12, v8, v9}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 220
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 218
    invoke-static {v12, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 223
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 221
    invoke-static {v12, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 226
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 224
    invoke-static {v12, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v8, 0x16

    .line 230
    invoke-static {v8}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 228
    const-string v9, "1.2.840.10040.4.1"

    invoke-static {v14, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 233
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 231
    invoke-static {v14, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 236
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 234
    invoke-static {v14, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 239
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 237
    invoke-static {v14, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 243
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 241
    invoke-static {v15, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 246
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 244
    invoke-static {v15, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 249
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 247
    invoke-static {v15, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 253
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 251
    invoke-static {v5, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 256
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 254
    invoke-static {v5, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 259
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    .line 257
    invoke-static {v5, v1, v3}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 263
    invoke-static/range {v17 .. v17}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    filled-new-array {v3}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    .line 261
    const-string v8, "1.2.840.10045.2.1"

    invoke-static {v11, v8, v3}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 266
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    filled-new-array {v3}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 264
    const-string v3, "1.2.840.10045.2.1"

    invoke-static {v12, v3, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 269
    invoke-static/range {v17 .. v17}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 267
    const-string v3, "1.2.840.10045.2.1"

    invoke-static {v14, v3, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 272
    invoke-static/range {v17 .. v17}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 270
    const-string v3, "1.2.840.10045.2.1"

    invoke-static {v15, v3, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 275
    invoke-static/range {v17 .. v17}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 273
    const-string v3, "1.2.840.10045.2.1"

    invoke-static {v5, v3, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    const/16 v0, 0x15

    const/16 v3, 0x17

    .line 279
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 277
    const-string v9, "1.2.840.10045.4.1"

    invoke-static {v2, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 282
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    move-object/from16 v16, v1

    .line 280
    const-string v1, "1.2.840.10045.4.3.1"

    invoke-static {v2, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 285
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    move-object/from16 v19, v10

    .line 283
    const-string v10, "1.2.840.10045.4.3.2"

    invoke-static {v2, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 288
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    move-object/from16 v22, v13

    .line 286
    const-string v13, "1.2.840.10045.4.3.3"

    invoke-static {v2, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 291
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 289
    const-string v13, "1.2.840.10045.4.3.4"

    invoke-static {v2, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 295
    invoke-static/range {v17 .. v17}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 293
    invoke-static {v11, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 298
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 296
    invoke-static {v11, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 301
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 299
    invoke-static {v11, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 304
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 302
    const-string v13, "1.2.840.10045.4.3.3"

    invoke-static {v11, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 307
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 305
    const-string v13, "1.2.840.10045.4.3.4"

    invoke-static {v11, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 311
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 309
    invoke-static {v12, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 314
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 312
    invoke-static {v12, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 317
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 315
    invoke-static {v12, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 320
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 318
    const-string v13, "1.2.840.10045.4.3.3"

    invoke-static {v12, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 323
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 321
    const-string v13, "1.2.840.10045.4.3.4"

    invoke-static {v12, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 327
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 325
    invoke-static {v14, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 330
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 328
    invoke-static {v14, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 333
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 331
    invoke-static {v14, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 336
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 334
    const-string v13, "1.2.840.10045.4.3.3"

    invoke-static {v14, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 339
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 337
    const-string v13, "1.2.840.10045.4.3.4"

    invoke-static {v14, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 343
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 341
    invoke-static {v15, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 346
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 344
    invoke-static {v15, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 349
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 347
    invoke-static {v15, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 352
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 350
    const-string v13, "1.2.840.10045.4.3.3"

    invoke-static {v15, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 355
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 353
    const-string v13, "1.2.840.10045.4.3.4"

    invoke-static {v15, v13, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 359
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 357
    invoke-static {v5, v9, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 362
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 360
    invoke-static {v5, v1, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 365
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    filled-new-array {v8}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v8

    .line 363
    invoke-static {v5, v10, v8}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 368
    invoke-static {v0, v3}, Lcom/android/apksig/internal/util/InclusiveIntRange;->fromTo(II)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    filled-new-array {v3}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v3

    .line 366
    const-string v8, "1.2.840.10045.4.3.3"

    invoke-static {v5, v8, v3}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 371
    invoke-static {v0}, Lcom/android/apksig/internal/util/InclusiveIntRange;->from(I)Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    filled-new-array {v0}, [Lcom/android/apksig/internal/util/InclusiveIntRange;

    move-result-object v0

    .line 369
    const-string v3, "1.2.840.10045.4.3.4"

    invoke-static {v5, v3, v0}, Lcom/android/apksig/internal/oid/OidConstants;->addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V

    .line 432
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/apksig/internal/oid/OidConstants;->OID_TO_JCA_DIGEST_ALG:Ljava/util/Map;

    .line 434
    const-string v3, "MD5"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    const-string v2, "SHA-1"

    invoke-interface {v0, v11, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    const-string v2, "SHA-224"

    invoke-interface {v0, v12, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    const-string v2, "SHA-256"

    invoke-interface {v0, v14, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    const-string v2, "SHA-384"

    invoke-interface {v0, v15, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    const-string v2, "SHA-512"

    invoke-interface {v0, v5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/android/apksig/internal/oid/OidConstants;->OID_TO_JCA_SIGNATURE_ALG:Ljava/util/Map;

    .line 444
    const-string v2, "MD5withRSA"

    invoke-interface {v0, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    const-string v2, "SHA1withRSA"

    invoke-interface {v0, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    const-string v2, "SHA224withRSA"

    invoke-interface {v0, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 447
    const-string v2, "SHA256withRSA"

    move-object/from16 v3, v21

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 448
    const-string v2, "SHA384withRSA"

    move-object/from16 v3, v20

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    const-string v2, "SHA512withRSA"

    move-object/from16 v3, v18

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    const-string v2, "SHA1withDSA"

    move-object/from16 v3, v22

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 452
    const-string v2, "SHA224withDSA"

    move-object/from16 v3, v19

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    const-string v2, "SHA256withDSA"

    move-object/from16 v3, v16

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 455
    const-string v2, "SHA1withECDSA"

    invoke-interface {v0, v9, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    const-string v2, "SHA224withECDSA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    const-string v1, "SHA256withECDSA"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    const-string v1, "1.2.840.10045.4.3.3"

    const-string v2, "SHA384withECDSA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    const-string v1, "1.2.840.10045.4.3.4"

    const-string v2, "SHA512withECDSA"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 462
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs addSupportedSigAlg(Ljava/lang/String;Ljava/lang/String;[Lcom/android/apksig/internal/util/InclusiveIntRange;)V
    .locals 2

    .line 378
    sget-object v0, Lcom/android/apksig/internal/oid/OidConstants;->SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "with"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 380
    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 378
    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static getSigAlgSupportedApiLevels(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/android/apksig/internal/util/InclusiveIntRange;",
            ">;"
        }
    .end annotation

    .line 386
    sget-object v0, Lcom/android/apksig/internal/oid/OidConstants;->SUPPORTED_SIG_ALG_OIDS:Ljava/util/Map;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "with"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 387
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_0

    return-object p0

    .line 388
    :cond_0
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method
