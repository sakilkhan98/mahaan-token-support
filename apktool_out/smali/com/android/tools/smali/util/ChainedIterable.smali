.class public final Lcom/android/tools/smali/util/ChainedIterable;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Iterable;


# instance fields
.field public final synthetic $r8$classId:I

.field public final iterableA:Ljava/lang/Iterable;

.field public final iterableB:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Iterable;Ljava/lang/Object;I)V
    .locals 0

    iput p3, p0, Lcom/android/tools/smali/util/ChainedIterable;->$r8$classId:I

    iput-object p1, p0, Lcom/android/tools/smali/util/ChainedIterable;->iterableA:Ljava/lang/Iterable;

    iput-object p2, p0, Lcom/android/tools/smali/util/ChainedIterable;->iterableB:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 3

    iget v0, p0, Lcom/android/tools/smali/util/ChainedIterable;->$r8$classId:I

    iget-object v1, p0, Lcom/android/tools/smali/util/ChainedIterable;->iterableB:Ljava/lang/Object;

    iget-object p0, p0, Lcom/android/tools/smali/util/ChainedIterable;->iterableA:Ljava/lang/Iterable;

    packed-switch v0, :pswitch_data_0

    .line 55
    new-instance v0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    check-cast v1, Ljava/util/function/Function;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2}, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;-><init>(Ljava/util/Iterator;Ljava/lang/Object;I)V

    return-object v0

    .line 50
    :pswitch_0
    new-instance v0, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;-><init>(Ljava/util/Iterator;Ljava/lang/Object;I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
