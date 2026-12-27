.class public final Lcom/android/tools/smali/util/SparseArray;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final DELETED:Ljava/lang/Object;


# instance fields
.field public mKeys:[I

.field public mSize:I

.field public mValues:[Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/tools/smali/util/SparseArray;->DELETED:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/16 v0, 0xa

    .line 50
    invoke-direct {p0, v0}, Lcom/android/tools/smali/util/SparseArray;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    .line 60
    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    const/4 p1, 0x0

    .line 61
    iput p1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    return-void
.end method

.method public static binarySearch([III)I
    .locals 4

    const/4 v0, -0x1

    move v1, p1

    :goto_0
    sub-int v2, v1, v0

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    add-int v2, v1, v0

    .line 345
    div-int/lit8 v2, v2, 0x2

    .line 347
    aget v3, p0, v2

    if-ge v3, p2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_0

    :cond_1
    if-ne v1, p1, :cond_2

    not-int p0, p1

    return p0

    .line 355
    :cond_2
    aget p0, p0, v1

    if-ne p0, p2, :cond_3

    return v1

    :cond_3
    not-int p0, v1

    return p0
.end method


# virtual methods
.method public final append(ILjava/lang/Comparable;)V
    .locals 6

    .line 290
    iget v0, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    if-gt p1, v1, :cond_0

    .line 291
    invoke-virtual {p0, p2, p1}, Lcom/android/tools/smali/util/SparseArray;->put(Ljava/lang/Object;I)V

    return-void

    .line 300
    :cond_0
    iget-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    array-length v2, v1

    if-lt v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    .line 301
    array-length v1, v1

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 303
    new-array v2, v1, [I

    .line 304
    new-array v1, v1, [Ljava/lang/Object;

    .line 307
    iget-object v3, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 308
    iget-object v3, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    array-length v4, v3

    invoke-static {v3, v5, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 310
    iput-object v2, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    .line 311
    iput-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    .line 314
    :cond_1
    iget-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    aput p1, v1, v0

    .line 315
    iget-object p1, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aput-object p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 316
    iput v0, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    return-void
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 2

    .line 77
    iget-object v0, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    iget v1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    invoke-static {v0, v1, p1}, Lcom/android/tools/smali/util/SparseArray;->binarySearch([III)I

    move-result p1

    if-ltz p1, :cond_1

    .line 79
    iget-object p0, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aget-object p0, p0, p1

    sget-object p1, Lcom/android/tools/smali/util/SparseArray;->DELETED:Ljava/lang/Object;

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final put(Ljava/lang/Object;I)V
    .locals 6

    .line 140
    iget-object v0, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    iget v1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    invoke-static {v0, v1, p2}, Lcom/android/tools/smali/util/SparseArray;->binarySearch([III)I

    move-result v0

    if-ltz v0, :cond_0

    .line 143
    iget-object p0, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aput-object p1, p0, v0

    return-void

    :cond_0
    not-int v0, v0

    .line 147
    iget v1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    if-ge v0, v1, :cond_1

    iget-object v2, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aget-object v3, v2, v0

    sget-object v4, Lcom/android/tools/smali/util/SparseArray;->DELETED:Ljava/lang/Object;

    if-ne v3, v4, :cond_1

    .line 148
    iget-object p0, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    aput p2, p0, v0

    .line 149
    aput-object p1, v2, v0

    return-void

    .line 160
    :cond_1
    iget-object v2, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    array-length v3, v2

    if-lt v1, v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    .line 161
    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 163
    new-array v2, v1, [I

    .line 164
    new-array v1, v1, [Ljava/lang/Object;

    .line 167
    iget-object v3, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 168
    iget-object v3, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    array-length v4, v3

    invoke-static {v3, v5, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 170
    iput-object v2, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    .line 171
    iput-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    .line 174
    :cond_2
    iget v1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    sub-int/2addr v1, v0

    if-eqz v1, :cond_3

    .line 176
    iget-object v2, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    add-int/lit8 v3, v0, 0x1

    invoke-static {v2, v0, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 177
    iget-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    iget v2, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    sub-int/2addr v2, v0

    invoke-static {v1, v0, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 180
    :cond_3
    iget-object v1, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    aput p2, v1, v0

    .line 181
    iget-object p2, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aput-object p1, p2, v0

    .line 182
    iget p1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    return-void
.end method
