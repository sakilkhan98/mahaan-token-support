.class Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$1;
.super Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->makeAnnotatorForCDex(Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)Lcom/android/tools/smali/dexlib2/dexbacked/raw/SectionAnnotator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field private sortedItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)V
    .locals 0

    .line 117
    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)V

    return-void
.end method


# virtual methods
.method public annotatePreInstructionFields(Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;"
        }
    .end annotation

    .line 138
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    .line 140
    sget v0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_TRIES_SIZE_SHIFT:I

    shr-int v0, p3, v0

    and-int/lit8 v0, v0, 0xf

    .line 141
    sget v1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_OUTS_COUNT_SHIFT:I

    shr-int v1, p3, v1

    and-int/lit8 v1, v1, 0xf

    .line 142
    sget v2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_INS_COUNT_SHIFT:I

    shr-int v2, p3, v2

    and-int/lit8 v2, v2, 0xf

    .line 143
    sget v3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_REGISTER_COUNT_SHIFT:I

    shr-int/2addr p3, v3

    and-int/lit8 p3, p3, 0xf

    .line 145
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->getCursor()I

    move-result v3

    .line 147
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x2

    const-string v6, "tries_size = %d"

    invoke-virtual {p1, v5, v6, v4}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 148
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x0

    const-string v7, "outs_size = %d"

    invoke-virtual {p1, v6, v7, v4}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 149
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v7, "ins_size = %d"

    invoke-virtual {p1, v6, v7, v4}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 150
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v7, "registers_size = %d"

    invoke-virtual {p1, v6, v7, v4}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 152
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v4

    .line 154
    sget v7, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_INSTRUCTIONS_SIZE_SHIFT:I

    shr-int v7, v4, v7

    .line 156
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "insns_size = %d"

    invoke-virtual {p1, v5, v9, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 158
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->getCursor()I

    move-result v8

    .line 164
    sget v9, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAGS_MASK:I

    and-int v10, v4, v9

    if-eqz v10, :cond_1

    and-int/2addr v9, v4

    .line 165
    invoke-static {v9}, Ljava/lang/Integer;->bitCount(I)I

    move-result v9

    .line 167
    sget v10, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v10, v4

    if-eqz v10, :cond_0

    add-int/lit8 v9, v9, 0x1

    :cond_0
    mul-int/2addr v9, v5

    sub-int v9, v3, v9

    .line 172
    invoke-virtual {p1, v9}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 173
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->deindent()V

    .line 174
    const-string v9, "[preheader for next code_item]"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, v9, v10}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 175
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->indent()V

    .line 176
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 179
    :cond_1
    sget v9, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INSTRUCTIONS_SIZE:I

    and-int/2addr v9, v4

    if-eqz v9, :cond_2

    .line 180
    const-string v9, "insns_size_preheader_flag=1"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, v9, v10}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v9, v3, -0x2

    .line 182
    invoke-virtual {p2, v9}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 183
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v9

    add-int/lit8 v3, v3, -0x4

    .line 185
    invoke-virtual {p2, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 186
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v10

    add-int/2addr v10, v9

    .line 188
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    add-int v9, v7, v10

    .line 191
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v7, v10, v11}, [Ljava/lang/Object;

    move-result-object v7

    .line 190
    const-string v10, "insns_size = %d + %d = %d"

    invoke-virtual {p1, v5, v10, v7}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 192
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    move v7, v9

    .line 195
    :cond_2
    sget v9, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_REGISTER_COUNT:I

    and-int/2addr v9, v4

    if-eqz v9, :cond_3

    .line 196
    const-string v9, "registers_size_preheader_flag=1"

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, v9, v10}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 198
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 199
    invoke-virtual {p2, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 200
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result v9

    .line 202
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    add-int/2addr p3, v9

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v10, v11, p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 201
    const-string v9, "registers_size = %d + %d = %d"

    invoke-virtual {p1, v5, v9, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 203
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 205
    :cond_3
    sget p3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_INS_COUNT:I

    and-int/2addr p3, v4

    if-eqz p3, :cond_4

    .line 206
    const-string p3, "ins_size_preheader_flag=1"

    new-array v9, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, p3, v9}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 208
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 209
    invoke-virtual {p2, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 210
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    .line 212
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    add-int/2addr v2, p3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v9, v10, p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 211
    const-string v2, "ins_size = %d + %d = %d"

    invoke-virtual {p1, v5, v2, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 213
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 215
    :cond_4
    sget p3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_OUTS_COUNT:I

    and-int/2addr p3, v4

    if-eqz p3, :cond_5

    .line 216
    const-string p3, "outs_size_preheader_flag=1"

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, p3, v2}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 218
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 219
    invoke-virtual {p2, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 220
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    .line 222
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    add-int/2addr v1, p3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {v2, v9, p3}, [Ljava/lang/Object;

    move-result-object p3

    .line 221
    const-string v1, "outs_size = %d + %d = %d"

    invoke-virtual {p1, v5, v1, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 223
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 225
    :cond_5
    sget p3, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem;->CDEX_PREHEADER_FLAG_TRIES_COUNT:I

    and-int/2addr p3, v4

    if-eqz p3, :cond_6

    .line 226
    const-string p3, "tries_size_preheader_flag=1"

    new-array v1, v6, [Ljava/lang/Object;

    invoke-virtual {p1, v6, p3, v1}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    add-int/lit8 v3, v3, -0x2

    .line 228
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 229
    invoke-virtual {p2, v3}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 230
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readUshort()I

    move-result p3

    add-int v1, v0, p3

    .line 233
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, p3, v2}, [Ljava/lang/Object;

    move-result-object p3

    .line 232
    const-string v0, "tries_size = %d + %d = %d"

    invoke-virtual {p1, v5, v0, p3}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->annotate(ILjava/lang/String;[Ljava/lang/Object;)V

    .line 234
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    move v0, v1

    .line 237
    :cond_6
    invoke-virtual {p2, v8}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->setOffset(I)V

    .line 239
    new-instance p1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;

    invoke-direct {p1, p0, v0, v7}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator$PreInstructionInfo;-><init>(Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$CodeItemAnnotator;II)V

    return-object p1
.end method

.method public annotateSection(Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;)V
    .locals 3

    .line 122
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/SectionAnnotator;->itemIdentities:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$1;->sortedItems:Ljava/util/List;

    .line 123
    new-instance v1, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lcom/android/apksig/DefaultApkSignerEngine$Builder$1;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 126
    iget v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/SectionAnnotator;->sectionOffset:I

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;->moveTo(I)V

    .line 127
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/SectionAnnotator;->itemIdentities:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/SectionAnnotator;->annotateSectionInner(Lcom/android/tools/smali/dexlib2/util/AnnotatedBytes;I)V

    return-void
.end method

.method public getItemOffset(II)I
    .locals 0

    .line 132
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/CodeItem$1;->sortedItems:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method
