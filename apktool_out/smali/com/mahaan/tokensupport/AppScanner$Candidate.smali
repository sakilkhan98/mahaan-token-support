.class final Lcom/mahaan/tokensupport/AppScanner$Candidate;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/AppScanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Candidate"
.end annotation


# instance fields
.field ai:Landroid/content/pm/ApplicationInfo;

.field label:Ljava/lang/String;

.field looksRelevant:Z

.field pi:Landroid/content/pm/PackageInfo;

.field pkg:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/AppScanner$1;)V
    .locals 0

    .line 219
    invoke-direct {p0}, Lcom/mahaan/tokensupport/AppScanner$Candidate;-><init>()V

    return-void
.end method
