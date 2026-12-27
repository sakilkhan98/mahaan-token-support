.class Lcom/mahaan/tokensupport/MainActivity$85;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V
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


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$favs:Ljava/util/Set;

.field final synthetic val$lastPulls:Ljava/util/Map;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/Map;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2896
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$85;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$85;->val$lastPulls:Ljava/util/Map;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$85;->val$favs:Ljava/util/Set;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)I
    .locals 7

    .line 2899
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$85;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 2900
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-object v0, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_0

    return p0

    .line 2901
    :cond_0
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object p1, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 2903
    :cond_1
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$85;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_4

    .line 2904
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$85;->val$lastPulls:Ljava/util/Map;

    iget-object v2, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    .line 2905
    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity$85;->val$lastPulls:Ljava/util/Map;

    iget-object v3, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_2

    .line 2906
    iget-wide v5, v0, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    goto :goto_0

    :cond_2
    move-wide v5, v3

    :goto_0
    if-eqz v2, :cond_3

    .line 2907
    iget-wide v3, v2, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->timestampMs:J

    :cond_3
    cmp-long v0, v5, v3

    if-eqz v0, :cond_4

    .line 2908
    invoke-static {v3, v4, v5, v6}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    .line 2910
    :cond_4
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$85;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2600(Lcom/mahaan/tokensupport/MainActivity;)I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, -0x1

    if-ne v0, v2, :cond_a

    .line 2911
    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    sget-object v2, Lcom/mahaan/tokensupport/AppScanner$SupportMode;->CONTENT_PROVIDER:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    const/4 v4, 0x0

    if-ne v0, v2, :cond_6

    invoke-static {p1}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    move v0, v4

    goto :goto_2

    :cond_6
    :goto_1
    move v0, v1

    .line 2912
    :goto_2
    iget-object v5, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    if-ne v5, v2, :cond_7

    invoke-static {p2}, Lcom/mahaan/tokensupport/AppScanner;->needsHookUpgrade(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Z

    move-result v2

    if-eqz v2, :cond_8

    :cond_7
    move v4, v1

    :cond_8
    if-eq v0, v4, :cond_a

    if-eqz v0, :cond_9

    return v3

    :cond_9
    return v1

    .line 2915
    :cond_a
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$85;->val$favs:Ljava/util/Set;

    iget-object v2, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 2916
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$85;->val$favs:Ljava/util/Set;

    iget-object v2, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {p0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eq v0, p0, :cond_c

    if-eqz v0, :cond_b

    return v3

    :cond_b
    return v1

    .line 2918
    :cond_c
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result p0

    iget-object v0, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->mode:Lcom/mahaan/tokensupport/AppScanner$SupportMode;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-static {p0, v0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    if-eqz p0, :cond_d

    return p0

    .line 2920
    :cond_d
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-object v0, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_e

    return p0

    .line 2921
    :cond_e
    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object p1, p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/AppScanner;->compareNatural(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 2896
    check-cast p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    check-cast p2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-virtual {p0, p1, p2}, Lcom/mahaan/tokensupport/MainActivity$85;->compare(Lcom/mahaan/tokensupport/AppScanner$AppEntry;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)I

    move-result p0

    return p0
.end method
