.class public final Lcom/android/tools/smali/util/Range$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# static fields
.field public static final INSTANCE:Lcom/android/tools/smali/util/Range$1;

.field public static final INSTANCE$1:Lcom/android/tools/smali/util/Range$1;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    .line 238
    new-instance v0, Lcom/android/tools/smali/util/Range$1;

    const/4 v1, 0x1

    .line 245
    invoke-direct {v0, v1}, Lcom/android/tools/smali/util/Range$1;-><init>(I)V

    .line 238
    sput-object v0, Lcom/android/tools/smali/util/Range$1;->INSTANCE:Lcom/android/tools/smali/util/Range$1;

    .line 227
    new-instance v0, Lcom/android/tools/smali/util/Range$1;

    const/4 v1, 0x2

    .line 234
    invoke-direct {v0, v1}, Lcom/android/tools/smali/util/Range$1;-><init>(I)V

    .line 227
    sput-object v0, Lcom/android/tools/smali/util/Range$1;->INSTANCE$1:Lcom/android/tools/smali/util/Range$1;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/android/tools/smali/util/Range$1;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    iget p0, p0, Lcom/android/tools/smali/util/Range$1;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    .line 231
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 237
    :pswitch_0
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Ljava/lang/Comparable;

    .line 242
    invoke-interface {p1, p2}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    return p0

    .line 42
    :pswitch_1
    check-cast p1, Lcom/android/tools/smali/util/Range;

    check-cast p2, Lcom/android/tools/smali/util/Range;

    .line 46
    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {p2}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_2

    .line 48
    :cond_0
    invoke-virtual {p2}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    .line 50
    :cond_1
    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {p2}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 41
    iget-object p0, p1, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    iget-object v0, p2, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 51
    invoke-interface {p0, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_3

    goto :goto_3

    .line 57
    :cond_3
    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p2}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_4

    :goto_1
    const/4 p0, 0x1

    goto :goto_3

    .line 59
    :cond_4
    invoke-virtual {p2}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_2
    const/4 p0, -0x1

    goto :goto_3

    .line 61
    :cond_5
    invoke-virtual {p1}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p2}, Lcom/android/tools/smali/util/Range;->hasUpperBound()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 41
    iget-object p0, p1, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    iget-object p1, p2, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 62
    invoke-interface {p0, p1}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result p0

    :cond_6
    :goto_3
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
