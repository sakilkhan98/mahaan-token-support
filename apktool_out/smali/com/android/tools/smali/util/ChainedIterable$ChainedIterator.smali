.class public final Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final synthetic $r8$classId:I

.field public final iteratorA:Ljava/util/Iterator;

.field public final iteratorB:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Iterator;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->$r8$classId:I

    iput-object p1, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorA:Ljava/util/Iterator;

    iput-object p2, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorB:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/function/Function;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->$r8$classId:I

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorA:Ljava/util/Iterator;

    .line 72
    iput-object p2, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorB:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 1

    iget v0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    .line 83
    iget-object p0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorA:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0

    .line 71
    :pswitch_0
    iget-object v0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorA:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorB:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->$r8$classId:I

    iget-object v1, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorA:Ljava/util/Iterator;

    iget-object p0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorB:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    .line 88
    check-cast p0, Ljava/util/function/Function;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 76
    :pswitch_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    .line 79
    :cond_0
    check-cast p0, Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 1

    iget v0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->$r8$classId:I

    packed-switch v0, :pswitch_data_0

    .line 93
    iget-object p0, p0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->iteratorA:Ljava/util/Iterator;

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    return-void

    .line 84
    :pswitch_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
