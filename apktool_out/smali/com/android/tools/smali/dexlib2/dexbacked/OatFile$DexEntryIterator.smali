.class Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DexEntryIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;",
        ">;"
    }
.end annotation


# instance fields
.field index:I

.field offset:I

.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;


# direct methods
.method private constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)V
    .locals 1

    .line 620
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 621
    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    .line 622
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$1000(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getDexListStart()I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$1;)V
    .locals 0

    .line 620
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)V

    return-void
.end method


# virtual methods
.method public getSize()I
    .locals 2

    const/4 v0, 0x0

    .line 709
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 710
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->next()Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    move-result-object v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public hasNext()Z
    .locals 1

    .line 625
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$1000(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->getDexFileCount()I

    move-result p0

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;
    .locals 6

    .line 630
    :goto_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 631
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 632
    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 635
    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v3, v3, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    const-string v4, "US-ASCII"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v2, v3, v1, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 636
    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 638
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v0

    const/16 v1, 0xe9

    if-lt v0, v1, :cond_0

    .line 639
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v0, v0, 0x8

    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 642
    :cond_0
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v0, v0, 0x4

    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 644
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v0

    const/16 v1, 0xe8

    if-lt v0, v1, :cond_1

    .line 645
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v0, v0, 0x14

    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 648
    :cond_1
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    .line 649
    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v1, v1, 0x4

    iput v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 652
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v1

    const/16 v3, 0x57

    if-lt v1, v3, :cond_2

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$1100(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$1100(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;->getVdex()[B

    move-result-object v1

    if-eqz v1, :cond_2

    .line 653
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$1100(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;

    move-result-object v1

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$VdexProvider;->getVdex()[B

    move-result-object v1

    goto :goto_1

    .line 655
    :cond_2
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    iget-object v3, v1, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->buf:[B

    .line 656
    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->access$1000(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;)Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;

    move-result-object v1

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;->access$1200(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatHeader;)I

    move-result v1

    add-int/2addr v0, v1

    move-object v1, v3

    .line 659
    :goto_1
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v4, 0x4b

    if-lt v3, v4, :cond_3

    .line 660
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 662
    :cond_3
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x49

    if-lt v3, v5, :cond_4

    .line 663
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 665
    :cond_4
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x83

    if-lt v3, v5, :cond_5

    .line 666
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 668
    :cond_5
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x7f

    if-lt v3, v5, :cond_6

    .line 669
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 671
    :cond_6
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0x87

    if-lt v3, v5, :cond_7

    .line 672
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x8

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 674
    :cond_7
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0xba

    if-lt v3, v5, :cond_8

    .line 675
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x8

    .line 676
    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 678
    :cond_8
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v5, 0xf1

    if-lt v3, v5, :cond_9

    .line 679
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    add-int/lit8 v3, v3, 0x4

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 681
    :cond_9
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    if-ge v3, v4, :cond_a

    .line 683
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    add-int/lit8 v4, v0, 0x60

    invoke-virtual {v3, v4}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v3

    .line 684
    iget v4, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    mul-int/lit8 v3, v3, 0x4

    add-int/2addr v3, v4

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->offset:I

    .line 687
    :cond_a
    iget v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->index:I

    .line 689
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;->getOatVersion()I

    move-result v3

    const/16 v4, 0x8a

    if-lt v3, v4, :cond_b

    if-nez v0, :cond_b

    goto/16 :goto_0

    .line 694
    :cond_b
    new-instance v3, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;

    invoke-direct {v3, p0, v2, v1, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/OatFile;Ljava/lang/String;[BI)V

    return-object v3

    :cond_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 0

    .line 620
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$DexEntryIterator;->next()Lcom/android/tools/smali/dexlib2/dexbacked/OatFile$OatDexEntry;

    move-result-object p0

    return-object p0
.end method

.method public remove()V
    .locals 0

    .line 700
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
