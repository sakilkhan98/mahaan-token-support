.class Lcom/mahaan/tokensupport/AppScanner$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppScanner;->listAllUserAppsForPatching(Landroid/content/Context;)Ljava/util/List;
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

    .line 628
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)I
    .locals 4

    .line 631
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v0, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->OTHER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p0, v0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    move p0, v1

    .line 632
    :goto_0
    iget-object v3, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-eq v3, v0, :cond_1

    move v1, v2

    :cond_1
    if-eq p0, v1, :cond_3

    if-eqz p0, :cond_2

    const/4 p0, -0x1

    return p0

    :cond_2
    return v2

    .line 634
    :cond_3
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-object v0, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_4

    return p0

    .line 635
    :cond_4
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object p1, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 628
    check-cast p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    check-cast p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-virtual {p0, p1, p2}, Lcom/mahaan/tokensupport/AppScanner$3;->compare(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)I

    move-result p0

    return p0
.end method
