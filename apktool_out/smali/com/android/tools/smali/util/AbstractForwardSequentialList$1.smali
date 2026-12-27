.class public final Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/ListIterator;


# instance fields
.field public forwardIterator:Ljava/util/Iterator;

.field public index:I

.field public final synthetic this$0:Lcom/android/tools/smali/util/AbstractForwardSequentialList;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/util/AbstractForwardSequentialList;ILjava/util/Iterator;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/tools/smali/util/AbstractForwardSequentialList;

    add-int/lit8 p2, p2, -0x1

    .line 66
    iput p2, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    .line 67
    iput-object p3, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/Object;)V
    .locals 0

    .line 78
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final hasNext()Z
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    if-nez v0, :cond_0

    .line 73
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/tools/smali/util/AbstractForwardSequentialList;

    iget v1, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/android/tools/smali/util/AbstractForwardSequentialList;->access$000(Lcom/android/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 75
    :catch_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    .line 78
    :cond_0
    :goto_0
    iget-object p0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    .line 82
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    return p0
.end method

.method public final hasPrevious()Z
    .locals 0

    .line 86
    iget p0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    if-nez v0, :cond_0

    .line 73
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/tools/smali/util/AbstractForwardSequentialList;

    iget v1, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/android/tools/smali/util/AbstractForwardSequentialList;->access$000(Lcom/android/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 75
    :catch_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    .line 78
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    .line 90
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 91
    iget v1, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    return-object v0
.end method

.method public final nextIndex()I
    .locals 0

    .line 96
    iget p0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public final previous()Ljava/lang/Object;
    .locals 3

    const/4 v0, 0x0

    .line 100
    iput-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->forwardIterator:Ljava/util/Iterator;

    .line 102
    :try_start_0
    iget-object v0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->this$0:Lcom/android/tools/smali/util/AbstractForwardSequentialList;

    iget v1, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    add-int/lit8 v2, v1, -0x1

    iput v2, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    invoke-static {v0, v1}, Lcom/android/tools/smali/util/AbstractForwardSequentialList;->access$000(Lcom/android/tools/smali/util/AbstractForwardSequentialList;I)Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 104
    :catch_0
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public final previousIndex()I
    .locals 0

    .line 109
    iget p0, p0, Lcom/android/tools/smali/util/AbstractForwardSequentialList$1;->index:I

    return p0
.end method

.method public final remove()V
    .locals 0

    .line 68
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public final set(Ljava/lang/Object;)V
    .locals 0

    .line 73
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
