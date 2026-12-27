.class public Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseCallSiteReference;
.source "SourceFile"


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public final callSiteIdOffset:I

.field public final callSiteIndex:I

.field private callSiteOffset:I

.field public final dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)V
    .locals 1

    .line 56
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseCallSiteReference;-><init>()V

    const/4 v0, -0x1

    .line 54
    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    .line 57
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    .line 58
    iput p2, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    .line 59
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;->getOffset(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    return-void
.end method

.method private getCallSiteIterator()Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteOffset()I

    move-result p0

    invoke-static {v0, p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->newOrEmpty(Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;I)Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    return-object p0
.end method

.method private getCallSiteOffset()I
    .locals 2

    .line 155
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    if-gez v0, :cond_0

    .line 156
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getBuffer()Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;

    move-result-object v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIdOffset:I

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;->readSmallUint(I)I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    .line 158
    :cond_0
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteOffset:I

    return p0
.end method


# virtual methods
.method public getExtraArguments()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 130
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object p0

    .line 131
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_2

    .line 134
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 138
    :cond_0
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 139
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 140
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 142
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_1

    .line 144
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v0

    :cond_2
    const/4 p0, 0x0

    .line 132
    new-array p0, p0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "Invalid call site item: must contain at least 3 entries."

    invoke-static {v0, v1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public getMethodHandle()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;
    .locals 4

    .line 71
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 76
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 78
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v3, 0x16

    if-ne v1, v3, :cond_0

    .line 83
    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    return-object p0

    .line 81
    :cond_0
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the first item in call site %d"

    invoke-static {v2, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2

    :cond_1
    const/4 p0, 0x0

    .line 73
    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Invalid call site item: must contain at least 3 entries."

    invoke-static {v2, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method

.method public getMethodName()Ljava/lang/String;
    .locals 4

    .line 89
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 90
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    .line 94
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 95
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 97
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x17

    if-ne v1, v2, :cond_0

    .line 102
    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 100
    :cond_0
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the second item in call site %d"

    invoke-static {v3, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_1
    const/4 p0, 0x0

    .line 91
    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Invalid call site item: must contain at least 3 entries."

    invoke-static {v3, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3
.end method

.method public getMethodProto()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;
    .locals 4

    .line 108
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->getCallSiteIterator()Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;

    move-result-object v0

    .line 109
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getItemCount()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    .line 113
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 114
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->skipNext()V

    .line 115
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/EncodedArrayItemIterator;->getNextOrNull()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    .line 117
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    .line 122
    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    return-object p0

    .line 120
    :cond_0
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "Invalid encoded value type (%d) for the second item in call site %d"

    invoke-static {v3, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3

    :cond_1
    const/4 p0, 0x0

    .line 110
    new-array p0, p0, [Ljava/lang/Object;

    const-string v0, "Invalid call site item: must contain at least 3 entries."

    invoke-static {v3, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v3
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 65
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "call_site_%d"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public validateReference()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/tools/smali/dexlib2/iface/reference/Reference$InvalidReferenceException;
        }
    .end annotation

    .line 163
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->dexFile:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;

    invoke-virtual {v1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile;->getCallSiteSection()Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedDexFile$IndexedSection;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    return-void

    .line 164
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/iface/reference/Reference$InvalidReferenceException;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/reference/DexBackedCallSiteReference;->callSiteIndex:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "callsite@"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/iface/reference/Reference$InvalidReferenceException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
