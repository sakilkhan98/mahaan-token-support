.class public final enum Lcom/mahaan/tokensupport/AppScanner$SupportMode;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/AppScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SupportMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/mahaan/tokensupport/AppScanner$SupportMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/mahaan/tokensupport/AppScanner$SupportMode;

.field public static final enum CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

.field public static final enum LEGACY_FILE:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

.field public static final enum OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

.field public static final enum UNPATCHED_SHARECHAT:Lcom/mahaan/tokensupport/AppScanner$SupportMode;


# direct methods
.method private static synthetic $values()[Lcom/mahaan/tokensupport/AppScanner$SupportMode;
    .locals 4

    .line 41
    sget-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v1, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->LEGACY_FILE:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v2, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->UNPATCHED_SHARECHAT:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v3, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    filled-new-array {v0, v1, v2, v3}, [Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 42
    new-instance v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    const-string v1, "CONTENT_PROVIDER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/AppScanner$SupportMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 43
    new-instance v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    const-string v1, "LEGACY_FILE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/AppScanner$SupportMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->LEGACY_FILE:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 44
    new-instance v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    const-string v1, "UNPATCHED_SHARECHAT"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/AppScanner$SupportMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->UNPATCHED_SHARECHAT:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 45
    new-instance v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    const-string v1, "OTHER"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/AppScanner$SupportMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    .line 41
    invoke-static {}, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->$values()[Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    move-result-object v0

    sput-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->$VALUES:[Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/mahaan/tokensupport/AppScanner$SupportMode;
    .locals 1

    .line 41
    const-class v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-object p0
.end method

.method public static values()[Lcom/mahaan/tokensupport/AppScanner$SupportMode;
    .locals 1

    .line 41
    sget-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->$VALUES:[Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    invoke-virtual {v0}, [Lcom/mahaan/tokensupport/AppScanner$SupportMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    return-object v0
.end method
