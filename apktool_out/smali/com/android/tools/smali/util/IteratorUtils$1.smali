.class public final Lcom/android/tools/smali/util/IteratorUtils$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements Ljava/lang/Iterable;


# instance fields
.field public next:Ljava/lang/Object;

.field public state:I

.field public final synthetic val$retainIfTrue:Ljava/util/function/Predicate;

.field public final synthetic val$unfiltered:Ljava/util/Iterator;


# direct methods
.method public constructor <init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->val$unfiltered:Ljava/util/Iterator;

    iput-object p2, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->val$retainIfTrue:Ljava/util/function/Predicate;

    const/4 p1, 0x2

    .line 50
    iput p1, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 4

    .line 60
    iget v0, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x3

    if-eq v0, v2, :cond_3

    const/4 v3, 0x4

    if-eq v0, v3, :cond_2

    .line 73
    iput v3, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->val$unfiltered:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 63
    iget-object v3, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->val$retainIfTrue:Ljava/util/function/Predicate;

    invoke-interface {v3, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 54
    :cond_1
    iput v2, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    const/4 v0, 0x0

    .line 74
    :goto_0
    iput-object v0, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->next:Ljava/lang/Object;

    .line 75
    iget v0, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    if-eq v0, v2, :cond_3

    .line 76
    iput v1, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    return v1

    .line 66
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 0

    .line 95
    return-object p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    .line 84
    invoke-virtual {p0}, Lcom/android/tools/smali/util/IteratorUtils$1;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 87
    iput v0, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->state:I

    .line 88
    iget-object v0, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->next:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 89
    iput-object v1, p0, Lcom/android/tools/smali/util/IteratorUtils$1;->next:Ljava/lang/Object;

    return-object v0

    .line 85
    :cond_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
