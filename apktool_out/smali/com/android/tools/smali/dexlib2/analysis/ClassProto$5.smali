.class Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/analysis/ClassProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lcom/android/tools/smali/util/SparseArray;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 510
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getSortedInstanceFields(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation

    .line 657
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object p0

    invoke-static {p0}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p0

    .line 658
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object p0
.end method

.method private swap([BLjava/util/List;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;II)V"
        }
    .end annotation

    .line 663
    aget-byte p0, p1, p3

    .line 664
    aget-byte v0, p1, p4

    aput-byte v0, p1, p3

    .line 665
    aput-byte p0, p1, p4

    .line 667
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/Field;

    invoke-interface {p2, p3, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/Field;

    .line 668
    invoke-interface {p2, p4, p0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public get()Lcom/android/tools/smali/util/SparseArray;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/util/SparseArray;"
        }
    .end annotation

    .line 516
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getClassDef()Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->getSortedInstanceFields(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;

    move-result-object v0

    .line 517
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 519
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    .line 521
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-static {v5}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$000(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)B

    move-result v5

    aput-byte v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 526
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    move v6, v3

    :goto_1
    if-ge v6, v1, :cond_4

    .line 529
    aget-byte v7, v2, v6

    if-eqz v7, :cond_2

    :goto_2
    if-le v4, v6, :cond_2

    .line 531
    aget-byte v7, v2, v4

    if-nez v7, :cond_1

    add-int/lit8 v7, v4, -0x1

    .line 532
    invoke-direct {p0, v2, v0, v6, v4}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->swap([BLjava/util/List;II)V

    move v4, v7

    goto :goto_3

    :cond_1
    add-int/lit8 v4, v4, -0x1

    goto :goto_2

    .line 539
    :cond_2
    :goto_3
    aget-byte v7, v2, v6

    if-eqz v7, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 545
    :cond_4
    :goto_4
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getSuperclass()Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0x8

    if-eqz v4, :cond_5

    .line 548
    iget-object v8, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v8, v8, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    invoke-virtual {v8, v4}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    .line 549
    invoke-static {v4}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$100(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;)I

    move-result v8

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    move v8, v7

    .line 553
    :goto_5
    rem-int/2addr v8, v7

    if-nez v8, :cond_6

    move v8, v3

    goto :goto_6

    :cond_6
    move v8, v5

    :goto_6
    if-ge v6, v1, :cond_9

    .line 563
    rem-int/lit8 v9, v6, 0x2

    if-eq v9, v8, :cond_9

    .line 564
    aget-byte v8, v2, v6

    if-ne v8, v5, :cond_8

    add-int/lit8 v8, v1, -0x1

    :goto_7
    if-le v8, v6, :cond_9

    .line 568
    aget-byte v9, v2, v8

    const/4 v10, 0x2

    if-ne v9, v10, :cond_7

    add-int/lit8 v9, v6, 0x1

    .line 569
    invoke-direct {p0, v2, v0, v6, v8}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->swap([BLjava/util/List;II)V

    move v6, v9

    goto :goto_8

    :cond_7
    add-int/lit8 v8, v8, -0x1

    goto :goto_7

    :cond_8
    add-int/lit8 v6, v6, 0x1

    :cond_9
    :goto_8
    add-int/lit8 v8, v1, -0x1

    :goto_9
    if-ge v6, v1, :cond_d

    .line 583
    aget-byte v9, v2, v6

    if-eq v9, v5, :cond_b

    :goto_a
    if-le v8, v6, :cond_b

    .line 585
    aget-byte v9, v2, v8

    if-ne v9, v5, :cond_a

    add-int/lit8 v9, v8, -0x1

    .line 586
    invoke-direct {p0, v2, v0, v6, v8}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->swap([BLjava/util/List;II)V

    move v8, v9

    goto :goto_b

    :cond_a
    add-int/lit8 v8, v8, -0x1

    goto :goto_a

    .line 593
    :cond_b
    :goto_b
    aget-byte v9, v2, v6

    if-eq v9, v5, :cond_c

    goto :goto_c

    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_d
    :goto_c
    if-eqz v4, :cond_e

    .line 600
    invoke-virtual {v4}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getInstanceFields()Lcom/android/tools/smali/util/SparseArray;

    move-result-object p0

    goto :goto_d

    .line 602
    :cond_e
    new-instance p0, Lcom/android/tools/smali/util/SparseArray;

    invoke-direct {p0}, Lcom/android/tools/smali/util/SparseArray;-><init>()V

    .line 195
    :goto_d
    iget v6, p0, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    add-int v8, v6, v1

    .line 608
    new-instance v9, Lcom/android/tools/smali/util/SparseArray;

    invoke-direct {v9, v8}, Lcom/android/tools/smali/util/SparseArray;-><init>(I)V

    if-eqz v4, :cond_12

    if-lez v6, :cond_12

    move v4, v3

    :goto_e
    if-ge v4, v6, :cond_f

    .line 208
    iget-object v8, p0, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    aget v8, v8, v4

    .line 221
    iget-object v10, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aget-object v10, v10, v4

    .line 614
    check-cast v10, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-virtual {v9, v8, v10}, Lcom/android/tools/smali/util/SparseArray;->append(ILjava/lang/Comparable;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_f
    sub-int/2addr v6, v5

    .line 208
    iget-object v4, v9, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    aget v4, v4, v6

    .line 221
    iget-object p0, p0, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aget-object p0, p0, v6

    .line 619
    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 620
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v6, 0x4a

    if-eq p0, v6, :cond_11

    const/16 v6, 0x44

    if-ne p0, v6, :cond_10

    goto :goto_10

    :cond_10
    add-int/lit8 v4, v4, 0x4

    :goto_f
    move v7, v4

    goto :goto_11

    :cond_11
    :goto_10
    add-int/2addr v4, v7

    goto :goto_f

    :cond_12
    :goto_11
    move p0, v3

    :goto_12
    if-ge v3, v1, :cond_16

    .line 633
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 636
    aget-byte v6, v2, v3

    if-ne v6, v5, :cond_14

    if-nez p0, :cond_14

    .line 637
    rem-int/lit8 p0, v7, 0x8

    if-eqz p0, :cond_13

    add-int/lit8 v7, v7, 0x4

    :cond_13
    move p0, v5

    .line 644
    :cond_14
    invoke-virtual {v9, v7, v4}, Lcom/android/tools/smali/util/SparseArray;->append(ILjava/lang/Comparable;)V

    .line 645
    aget-byte v4, v2, v3

    if-ne v4, v5, :cond_15

    add-int/lit8 v7, v7, 0x8

    goto :goto_13

    :cond_15
    add-int/lit8 v7, v7, 0x4

    :goto_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_16
    return-object v9
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 510
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$5;->get()Lcom/android/tools/smali/util/SparseArray;

    move-result-object p0

    return-object p0
.end method
