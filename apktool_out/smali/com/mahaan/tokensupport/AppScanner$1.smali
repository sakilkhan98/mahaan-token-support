.class Lcom/mahaan/tokensupport/AppScanner$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppScanner;->scanInstalledApps(Landroid/content/Context;Z)Lcom/mahaan/tokensupport/AppScanner$ScanResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 204
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)I
    .locals 1

    .line 207
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    iget-object v0, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-static {p0, v0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    if-eqz p0, :cond_0

    return p0

    .line 211
    :cond_0
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-object v0, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_1

    return p0

    .line 212
    :cond_1
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object p1, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 204
    check-cast p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    check-cast p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-virtual {p0, p1, p2}, Lcom/mahaan/tokensupport/AppScanner$1;->compare(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)I

    move-result p0

    return p0
.end method
