.class Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;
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


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 707
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$300(Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)I
    .locals 0

    .line 707
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->getFieldSortOrder(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)I

    move-result p0

    return p0
.end method

.method private addFieldGap(IILjava/util/PriorityQueue;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/PriorityQueue<",
            "Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;",
            ">;)V"
        }
    .end annotation

    :goto_0
    if-ge p1, p2, :cond_2

    sub-int v0, p2, p1

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    .line 769
    rem-int/lit8 v2, p1, 0x4

    if-nez v2, :cond_0

    .line 770
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    iget v0, v0, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->oatVersion:I

    invoke-static {p1, v1, v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->newFieldGap(III)Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-lt v0, v1, :cond_1

    .line 772
    rem-int/lit8 v0, p1, 0x2

    if-nez v0, :cond_1

    .line 773
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    iget v0, v0, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->oatVersion:I

    invoke-static {p1, v1, v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->newFieldGap(III)Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x2

    goto :goto_0

    .line 776
    :cond_1
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    iget v0, v0, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->oatVersion:I

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->newFieldGap(III)Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/PriorityQueue;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private getFieldSize(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)I
    .locals 0

    .line 836
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->access$400(C)I

    move-result p0

    return p0
.end method

.method private getFieldSortOrder(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)I
    .locals 2

    .line 806
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v1, 0x46

    if-eq p0, v1, :cond_5

    const/16 v1, 0x4c

    if-eq p0, v1, :cond_4

    const/16 v1, 0x53

    if-eq p0, v1, :cond_3

    const/16 v1, 0x49

    if-eq p0, v1, :cond_2

    const/16 v1, 0x4a

    if-eq p0, v1, :cond_1

    const/16 v1, 0x5a

    if-eq p0, v1, :cond_0

    const/16 v1, 0x5b

    if-eq p0, v1, :cond_4

    packed-switch p0, :pswitch_data_0

    .line 832
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;->getType()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string v1, "Invalid field type: %s"

    invoke-static {p1, v1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :pswitch_0
    const/4 p0, 0x2

    return p0

    :pswitch_1
    const/4 p0, 0x5

    return p0

    :pswitch_2
    const/16 p0, 0x8

    return p0

    :cond_0
    const/4 p0, 0x7

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x3

    return p0

    :cond_3
    const/4 p0, 0x6

    return p0

    :cond_4
    return v0

    :cond_5
    const/4 p0, 0x4

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getSortedInstanceFields(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;
    .locals 1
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

    .line 784
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/ClassDef;->getInstanceFields()Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object p1

    .line 785
    new-instance v0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6$1;-><init>(Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;)V

    invoke-static {p1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p1
.end method


# virtual methods
.method public get()Lcom/android/tools/smali/util/SparseArray;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/util/SparseArray;"
        }
    .end annotation

    .line 714
    new-instance v0, Ljava/util/PriorityQueue;

    invoke-direct {v0}, Ljava/util/PriorityQueue;-><init>()V

    .line 716
    new-instance v1, Lcom/android/tools/smali/util/SparseArray;

    invoke-direct {v1}, Lcom/android/tools/smali/util/SparseArray;-><init>()V

    .line 717
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getClassDef()Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->getSortedInstanceFields(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)Ljava/util/ArrayList;

    move-result-object v2

    .line 720
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getSuperclass()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 723
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v5, v5, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    invoke-virtual {v5, v3}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClass(Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/analysis/TypeProto;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    .line 724
    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->getInstanceFields()Lcom/android/tools/smali/util/SparseArray;

    move-result-object v3

    const/4 v5, 0x0

    move v6, v4

    move v7, v6

    .line 195
    :goto_0
    iget v8, v3, Lcom/android/tools/smali/util/SparseArray;->mSize:I

    if-ge v6, v8, :cond_0

    .line 208
    iget-object v5, v3, Lcom/android/tools/smali/util/SparseArray;->mKeys:[I

    aget v7, v5, v6

    .line 221
    iget-object v5, v3, Lcom/android/tools/smali/util/SparseArray;->mValues:[Ljava/lang/Object;

    aget-object v5, v5, v6

    .line 729
    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 730
    invoke-virtual {v1, v5, v7}, Lcom/android/tools/smali/util/SparseArray;->put(Ljava/lang/Object;I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    if-eqz v5, :cond_1

    .line 734
    invoke-direct {p0, v5}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->getFieldSize(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)I

    move-result v3

    add-int/2addr v7, v3

    goto :goto_1

    :cond_1
    move v7, v4

    .line 738
    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_2
    :goto_2
    if-ge v4, v3, :cond_5

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/Field;

    .line 739
    invoke-direct {p0, v5}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->getFieldSize(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)I

    move-result v6

    .line 741
    invoke-static {v7, v6}, Lcom/android/tools/smali/dexlib2/util/AlignmentUtils;->isAligned(II)Z

    move-result v8

    if-nez v8, :cond_3

    .line 743
    invoke-static {v7, v6}, Lcom/android/tools/smali/dexlib2/util/AlignmentUtils;->alignOffset(II)I

    move-result v8

    .line 744
    invoke-direct {p0, v7, v8, v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->addFieldGap(IILjava/util/PriorityQueue;)V

    move v7, v8

    .line 747
    :cond_3
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;

    if-eqz v8, :cond_4

    .line 748
    iget v9, v8, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->size:I

    if-lt v9, v6, :cond_4

    .line 749
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    .line 750
    iget v9, v8, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->offset:I

    invoke-virtual {v1, v5, v9}, Lcom/android/tools/smali/util/SparseArray;->put(Ljava/lang/Object;I)V

    .line 751
    iget v5, v8, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->size:I

    if-le v5, v6, :cond_2

    .line 752
    iget v8, v8, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$FieldGap;->offset:I

    add-int/2addr v6, v8

    add-int/2addr v8, v5

    invoke-direct {p0, v6, v8, v0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->addFieldGap(IILjava/util/PriorityQueue;)V

    goto :goto_2

    .line 755
    :cond_4
    invoke-virtual {v1, v7, v5}, Lcom/android/tools/smali/util/SparseArray;->append(ILjava/lang/Comparable;)V

    add-int/2addr v7, v6

    goto :goto_2

    :cond_5
    return-object v1
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 707
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$6;->get()Lcom/android/tools/smali/util/SparseArray;

    move-result-object p0

    return-object p0
.end method
