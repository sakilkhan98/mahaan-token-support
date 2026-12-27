.class public abstract Lcom/android/tools/smali/dexlib2/writer/DexWriter;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;,
        Lcom/android/tools/smali/dexlib2/writer/DexWriter$CodeItemOffset;,
        Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;,
        Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<StringKey::",
        "Ljava/lang/CharSequence;",
        "StringRef::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;",
        "TypeKey::",
        "Ljava/lang/CharSequence;",
        "TypeRef::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;",
        "ProtoRefKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;",
        "FieldRefKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;",
        "MethodRefKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
        "ClassKey::",
        "Ljava/lang/Comparable<",
        "-TClassKey;>;CallSiteKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;",
        "MethodHandleKey::",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
        "AnnotationKey::",
        "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
        "AnnotationSetKey:",
        "Ljava/lang/Object;",
        "Type",
        "ListKey:Ljava/lang/Object;",
        "FieldKey:",
        "Ljava/lang/Object;",
        "MethodKey:",
        "Ljava/lang/Object;",
        "EncodedArrayKey:",
        "Ljava/lang/Object;",
        "EncodedValue:",
        "Ljava/lang/Object;",
        "AnnotationElement::",
        "Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;",
        "StringSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/StringSection<",
        "TStringKey;TStringRef;>;TypeSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/TypeSection<",
        "TStringKey;TTypeKey;TTypeRef;>;ProtoSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/ProtoSection<",
        "TStringKey;TTypeKey;TProtoRefKey;TType",
        "ListKey;",
        ">;FieldSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/FieldSection<",
        "TStringKey;TTypeKey;TFieldRefKey;TFieldKey;>;MethodSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/MethodSection<",
        "TStringKey;TTypeKey;TProtoRefKey;TMethodRefKey;TMethodKey;>;ClassSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/ClassSection<",
        "TStringKey;TTypeKey;TType",
        "ListKey;",
        "TClassKey;TFieldKey;TMethodKey;TAnnotationSetKey;TEncodedArrayKey;>;CallSiteSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/CallSiteSection<",
        "TCallSiteKey;TEncodedArrayKey;>;MethodHandleSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection<",
        "TMethodHandleKey;TFieldRefKey;TMethodRefKey;>;Type",
        "ListSectionType::Lcom/android/tools/smali/dexlib2/writer/TypeListSection<",
        "TTypeKey;TType",
        "ListKey;",
        ">;AnnotationSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/AnnotationSection<",
        "TStringKey;TTypeKey;TAnnotationKey;TAnnotationElement;TEncodedValue;>;AnnotationSetSectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection<",
        "TAnnotationKey;TAnnotationSetKey;>;EncodedArraySectionType::",
        "Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection<",
        "TEncodedArrayKey;TEncodedValue;>;>",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final MAX_POOL_SIZE:I = 0x10000

.field public static final NO_INDEX:I = -0x1

.field public static final NO_OFFSET:I

.field private static toStringKeyComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected annotationDirectorySectionOffset:I

.field public final annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TAnnotationSectionType;"
        }
    .end annotation
.end field

.field protected annotationSectionOffset:I

.field protected annotationSetRefSectionOffset:I

.field public final annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TAnnotationSetSectionType;"
        }
    .end annotation
.end field

.field protected annotationSetSectionOffset:I

.field private callSiteComparator:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry<",
            "+TCallSiteKey;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public final callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TCallSiteSectionType;"
        }
    .end annotation
.end field

.field protected callSiteSectionOffset:I

.field protected classDataSectionOffset:I

.field protected classIndexSectionOffset:I

.field public final classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TClassSectionType;"
        }
    .end annotation
.end field

.field protected codeSectionOffset:I

.field private final debugInfoCaches:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/tools/smali/dexlib2/writer/DebugInfoCache;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected debugSectionOffset:I

.field public final encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TEncodedArraySectionType;"
        }
    .end annotation
.end field

.field protected encodedArraySectionOffset:I

.field public final fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TFieldSectionType;"
        }
    .end annotation
.end field

.field protected fieldSectionOffset:I

.field protected hasHiddenApiRestrictions:Z

.field protected hiddenApiRestrictionsOffset:I

.field protected mapSectionOffset:I

.field public final methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMethodHandleSectionType;"
        }
    .end annotation
.end field

.field protected methodHandleSectionOffset:I

.field public final methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TMethodSectionType;"
        }
    .end annotation
.end field

.field protected methodSectionOffset:I

.field protected numAnnotationDirectoryItems:I

.field protected numAnnotationSetRefItems:I

.field protected numClassDataItems:I

.field protected numCodeItemItems:I

.field protected numDebugInfoItems:I

.field protected final opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

.field private final overflowableSections:[Lcom/android/tools/smali/dexlib2/writer/IndexSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/android/tools/smali/dexlib2/writer/IndexSection<",
            "*>;"
        }
    .end annotation
.end field

.field public final protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TProtoSectionType;"
        }
    .end annotation
.end field

.field protected protoSectionOffset:I

.field protected stringDataSectionOffset:I

.field protected stringIndexSectionOffset:I

.field public final stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TStringSectionType;"
        }
    .end annotation
.end field

.field public final typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TType",
            "ListSectionType;"
        }
    .end annotation
.end field

.field protected typeListSectionOffset:I

.field public final typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TTypeSectionType;"
        }
    .end annotation
.end field

.field protected typeSectionOffset:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 273
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$2;

    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$2;-><init>()V

    sput-object v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->toStringKeyComparator:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V
    .locals 8

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 175
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    .line 176
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSectionOffset:I

    .line 177
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSectionOffset:I

    .line 178
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    .line 179
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSectionOffset:I

    .line 180
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    .line 181
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSectionOffset:I

    .line 182
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSectionOffset:I

    .line 184
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringDataSectionOffset:I

    .line 185
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classDataSectionOffset:I

    .line 186
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSectionOffset:I

    .line 187
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySectionOffset:I

    .line 188
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSectionOffset:I

    .line 189
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    .line 190
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetRefSectionOffset:I

    .line 191
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationDirectorySectionOffset:I

    .line 192
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->debugSectionOffset:I

    .line 193
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->codeSectionOffset:I

    .line 194
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hiddenApiRestrictionsOffset:I

    .line 195
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->mapSectionOffset:I

    .line 197
    iput-boolean v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    .line 199
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    .line 200
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    .line 201
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    .line 202
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numCodeItemItems:I

    .line 203
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numClassDataItems:I

    .line 225
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->debugInfoCaches:Ljava/util/Map;

    .line 261
    new-instance v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;

    invoke-direct {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;-><init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V

    iput-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteComparator:Ljava/util/Comparator;

    .line 228
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    .line 230
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->getSectionProvider()Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;

    move-result-object p1

    .line 231
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getStringSection()Lcom/android/tools/smali/dexlib2/writer/StringSection;

    move-result-object v1

    iput-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    .line 232
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getTypeSection()Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    move-result-object v1

    iput-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    .line 233
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getProtoSection()Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    move-result-object v2

    iput-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    .line 234
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getFieldSection()Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    move-result-object v3

    iput-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    .line 235
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getMethodSection()Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    move-result-object v4

    iput-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    .line 236
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getClassSection()Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    move-result-object v5

    iput-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 237
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getCallSiteSection()Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    move-result-object v5

    iput-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    .line 238
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getMethodHandleSection()Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    move-result-object v6

    iput-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    .line 239
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getTypeListSection()Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    move-result-object v7

    iput-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    .line 240
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getAnnotationSection()Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    move-result-object v7

    iput-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    .line 241
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getAnnotationSetSection()Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    move-result-object v7

    iput-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    .line 242
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;->getEncodedArraySection()Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    const/4 p1, 0x6

    .line 244
    new-array p1, p1, [Lcom/android/tools/smali/dexlib2/writer/IndexSection;

    aput-object v1, p1, v0

    const/4 v0, 0x1

    aput-object v2, p1, v0

    const/4 v0, 0x2

    aput-object v3, p1, v0

    const/4 v0, 0x3

    aput-object v4, p1, v0

    const/4 v0, 0x4

    aput-object v5, p1, v0

    const/4 v0, 0x5

    aput-object v6, p1, v0

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->overflowableSections:[Lcom/android/tools/smali/dexlib2/writer/IndexSection;

    return-void
.end method

.method public static synthetic access$000(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    move-result-object p0

    return-object p0
.end method

.method private calcNumItems()I
    .locals 3

    .line 1538
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    move v0, v1

    .line 1541
    :goto_0
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 1544
    :cond_1
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 1547
    :cond_2
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_3

    add-int/lit8 v0, v0, 0x1

    .line 1550
    :cond_3
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_4

    add-int/lit8 v0, v0, 0x1

    .line 1553
    :cond_4
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_5

    add-int/lit8 v0, v0, 0x1

    .line 1556
    :cond_5
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_6

    add-int/lit8 v0, v0, 0x1

    .line 1559
    :cond_6
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_7

    add-int/lit8 v0, v0, 0x1

    .line 1562
    :cond_7
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_8

    add-int/lit8 v0, v0, 0x1

    .line 1565
    :cond_8
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_9

    add-int/lit8 v0, v0, 0x1

    .line 1568
    :cond_9
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-gtz v2, :cond_a

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v2

    if-eqz v2, :cond_b

    :cond_a
    add-int/lit8 v0, v0, 0x1

    .line 1571
    :cond_b
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    if-lez v2, :cond_c

    add-int/lit8 v0, v0, 0x1

    .line 1574
    :cond_c
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    if-lez v2, :cond_d

    add-int/lit8 v0, v0, 0x1

    .line 1577
    :cond_d
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    if-lez v2, :cond_e

    add-int/lit8 v0, v0, 0x1

    .line 1580
    :cond_e
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numCodeItemItems:I

    if-lez v2, :cond_f

    add-int/lit8 v0, v0, 0x1

    .line 1583
    :cond_f
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    if-lez v2, :cond_10

    add-int/lit8 v0, v0, 0x1

    .line 1586
    :cond_10
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numClassDataItems:I

    if-lez v2, :cond_11

    add-int/lit8 v0, v0, 0x1

    .line 1589
    :cond_11
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldWriteHiddenApiRestrictions()Z

    move-result p0

    if-eqz p0, :cond_12

    add-int/lit8 v0, v0, 0x1

    :cond_12
    add-int/2addr v0, v1

    return v0
.end method

.method private static comparableKeyComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>()",
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry<",
            "+TT;*>;>;"
        }
    .end annotation

    .line 281
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$3;

    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$3;-><init>()V

    return-object v0
.end method

.method private static comparableValueComparator()Ljava/util/Comparator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/lang/Comparable<",
            "-TT;>;>()",
            "Ljava/util/Comparator<",
            "Ljava/util/Map$Entry<",
            "*+TT;>;>;"
        }
    .end annotation

    .line 289
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$4;

    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$4;-><init>()V

    return-object v0
.end method

.method private fixInstructions(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)V
    .locals 6

    .line 1181
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 1183
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1184
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 1186
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v3

    sget-object v4, Lcom/android/tools/smali/dexlib2/Opcode;->CONST_STRING:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v3, v4, :cond_0

    .line 1187
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    move-object v4, v2

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1188
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    .line 1187
    invoke-interface {v3, v5}, Lcom/android/tools/smali/dexlib2/writer/StringSection;->getItemIndex(Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)I

    move-result v3

    const/high16 v5, 0x10000

    if-lt v3, v5, :cond_0

    .line 1189
    new-instance v3, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31c;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->CONST_STRING_JUMBO:Lcom/android/tools/smali/dexlib2/Opcode;

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;

    .line 1190
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/iface/instruction/OneRegisterInstruction;->getRegisterA()I

    move-result v2

    .line 1191
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v4

    invoke-direct {v3, v5, v2, v4}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderInstruction31c;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V

    .line 1189
    invoke-virtual {p1, v1, v3}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->replaceInstruction(ILcom/android/tools/smali/dexlib2/builder/BuilderInstruction;)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getDataSectionOffset()I
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    .line 310
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x70

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    .line 311
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v1

    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    .line 312
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v0

    mul-int/lit8 v0, v0, 0xc

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    .line 313
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v1

    mul-int/lit8 v1, v1, 0x8

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    .line 314
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 315
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v1

    mul-int/lit8 v1, v1, 0x20

    add-int/2addr v1, v0

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    .line 316
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/2addr v0, v1

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    .line 317
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result p0

    mul-int/lit8 p0, p0, 0x8

    add-int/2addr p0, v0

    return p0
.end method

.method private static outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 469
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    invoke-interface {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->outputAt(I)Ljava/io/OutputStream;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;-><init>(Ljava/io/OutputStream;I)V

    return-object v0
.end method

.method private shouldCreateEmptyAnnotationSet()Z
    .locals 1

    .line 1697
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    const/16 v0, 0x11

    if-ge p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private shouldWriteHiddenApiRestrictions()Z
    .locals 1

    .line 601
    iget-boolean v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    const/16 v0, 0x1d

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private updateChecksum(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 452
    new-instance p0, Ljava/util/zip/Adler32;

    invoke-direct {p0}, Ljava/util/zip/Adler32;-><init>()V

    const/16 v0, 0x1000

    .line 454
    new-array v0, v0, [B

    const/16 v1, 0xc

    .line 455
    invoke-interface {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->readAt(I)Ljava/io/InputStream;

    move-result-object v1

    .line 456
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    :goto_0
    if-ltz v2, :cond_0

    const/4 v3, 0x0

    .line 458
    invoke-virtual {p0, v0, v3, v2}, Ljava/util/zip/Adler32;->update([BII)V

    .line 459
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 463
    invoke-interface {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->outputAt(I)Ljava/io/OutputStream;

    move-result-object p1

    .line 464
    invoke-virtual {p0}, Ljava/util/zip/Adler32;->getValue()J

    move-result-wide v0

    long-to-int p0, v0

    invoke-static {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(Ljava/io/OutputStream;I)V

    .line 465
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method private updateSignature(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 427
    :try_start_0
    const-string p0, "SHA-1"

    invoke-static {p0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p0
    :try_end_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_0

    const/16 v0, 0x1000

    .line 432
    new-array v0, v0, [B

    const/16 v1, 0x20

    .line 433
    invoke-interface {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->readAt(I)Ljava/io/InputStream;

    move-result-object v1

    .line 434
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    :goto_0
    if-ltz v2, :cond_0

    const/4 v3, 0x0

    .line 436
    invoke-virtual {p0, v0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V

    .line 437
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    goto :goto_0

    .line 440
    :cond_0
    invoke-virtual {p0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    .line 441
    array-length v0, p0

    const/16 v1, 0x14

    if-ne v0, v1, :cond_1

    const/16 v0, 0xc

    .line 446
    invoke-interface {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->outputAt(I)Ljava/io/OutputStream;

    move-result-object p1

    .line 447
    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 448
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void

    .line 442
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unexpected digest write: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p0, p0

    const-string v1, " bytes"

    .line 0
    invoke-static {v0, p0, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 442
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p0

    .line 429
    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;)V

    return-void
.end method

.method private writeAnnotationDirectories(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1013
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 1014
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationDirectorySectionOffset:I

    .line 1015
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/high16 v1, 0x10000

    .line 1017
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1018
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1020
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedClasses()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    .line 1024
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    .line 1025
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v5, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v5

    .line 1028
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v6

    mul-int/lit8 v6, v6, 0x8

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v7

    mul-int/lit8 v7, v7, 0x10

    add-int/2addr v7, v6

    .line 1029
    invoke-virtual {v1}, Ljava/nio/Buffer;->capacity()I

    move-result v6

    if-le v7, v6, :cond_1

    .line 1030
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 1031
    sget-object v6, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v1, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 1034
    :cond_1
    invoke-virtual {v1}, Ljava/nio/Buffer;->clear()Ljava/nio/Buffer;

    .line 1040
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    move v7, v6

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1041
    iget-object v9, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v9, v8}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getFieldAnnotations(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 1044
    iget-object v10, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v10, v8}, Lcom/android/tools/smali/dexlib2/writer/FieldSection;->getFieldIndex(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1045
    iget-object v8, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v8, v9}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v8

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_1

    .line 1049
    :cond_3
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v8, v6

    :cond_4
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1050
    iget-object v10, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v10, v9}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getMethodAnnotations(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-eqz v10, :cond_4

    add-int/lit8 v8, v8, 0x1

    .line 1053
    iget-object v11, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v11, v9}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getMethodIndex(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1054
    iget-object v9, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v9, v10}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_2

    .line 1058
    :cond_5
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v6

    :cond_6
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 1059
    iget-object v10, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v10, v9}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getAnnotationSetRefListOffset(Ljava/lang/Object;)I

    move-result v10

    if-eqz v10, :cond_6

    add-int/lit8 v5, v5, 0x1

    .line 1062
    iget-object v11, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v11, v9}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getMethodIndex(Ljava/lang/Object;)I

    move-result v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1063
    invoke-virtual {v1, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_3

    .line 1069
    :cond_7
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getClassAnnotations(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v7, :cond_9

    if-nez v8, :cond_9

    if-nez v5, :cond_9

    if-eqz v4, :cond_0

    .line 1073
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-eqz v9, :cond_8

    .line 1075
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4, v3, v5}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->setAnnotationDirectoryOffset(Ljava/lang/Object;I)V

    goto/16 :goto_0

    .line 1078
    :cond_8
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v4, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1086
    :cond_9
    iget v9, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    add-int/lit8 v9, v9, 0x1

    iput v9, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    .line 1087
    iget-object v9, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v10

    invoke-interface {v9, v3, v10}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->setAnnotationDirectoryOffset(Ljava/lang/Object;I)V

    .line 1089
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v3, v4}, Lcom/android/tools/smali/dexlib2/writer/NullableOffsetSection;->getNullableItemOffset(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1090
    invoke-virtual {p1, v7}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1091
    invoke-virtual {p1, v8}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1092
    invoke-virtual {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1093
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {v1}, Ljava/nio/Buffer;->position()I

    move-result v4

    invoke-virtual {p1, v3, v6, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write([BII)V

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method private writeAnnotationSetRefs(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 977
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 978
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetRefSectionOffset:I

    .line 979
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 981
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedClasses()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Comparable;

    .line 982
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v2}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 983
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getParameterAnnotations(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 985
    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_2

    .line 987
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v4, v3, v5}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->setAnnotationSetRefListOffset(Ljava/lang/Object;I)V

    goto :goto_0

    .line 989
    :cond_2
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 990
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v5

    .line 991
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v6, v3, v5}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->setAnnotationSetRefListOffset(Ljava/lang/Object;I)V

    .line 992
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 994
    iget v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    .line 996
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 997
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 998
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;->getAnnotations(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v5

    if-lez v5, :cond_3

    .line 999
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    .line 1000
    :cond_3
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v4

    if-eqz v4, :cond_4

    .line 1001
    iget v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    .line 1003
    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_1

    :cond_5
    return-void
.end method

.method private writeAnnotationSets(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 945
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 946
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    .line 947
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 948
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 950
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    .line 951
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 952
    new-instance v2, Lcom/android/tools/smali/dexlib2/writer/DexWriter$7;

    invoke-direct {v2, p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$7;-><init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 963
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_1
    if-ge v1, v2, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Ljava/util/Map$Entry;

    .line 964
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    .line 965
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4, v5}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;->getAnnotations(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    sget-object v5, Lcom/android/tools/smali/dexlib2/base/BaseAnnotation;->BY_TYPE:Ljava/util/Comparator;

    .line 964
    invoke-static {v4, v5}, Lcom/android/tools/smali/util/Hex;->immutableSortedCopy(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    .line 967
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 968
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 969
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 970
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    .line 971
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private writeAnnotations(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 915
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;-><init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;)V

    .line 917
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iput v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSectionOffset:I

    .line 918
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    .line 919
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 921
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v2

    .line 920
    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 922
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_0
    if-ge v3, v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    .line 923
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 925
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    .line 927
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;->getVisibility(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUbyte(I)V

    .line 928
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    invoke-interface {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;->getType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v5, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 930
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    .line 931
    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;->getElements(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    sget-object v5, Lcom/android/tools/smali/dexlib2/base/BaseAnnotationElement;->BY_NAME:Ljava/util/Comparator;

    .line 930
    invoke-static {v4, v5}, Lcom/android/tools/smali/util/Hex;->immutableSortedCopy(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v4

    .line 933
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 935
    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    .line 936
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    .line 937
    invoke-interface {v7, v5}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;->getElementName(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    .line 936
    invoke-interface {v6, v7}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {p1, v6}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 938
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    .line 939
    invoke-interface {v6, v5}, Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;->getElementValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 938
    invoke-virtual {p0, v0, v5}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeCallSites(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 768
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSectionOffset:I

    .line 770
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    .line 771
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 772
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteComparator:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 776
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    .line 777
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 778
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;->getEncodedCallSite(Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeClass(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "I",
            "Ljava/util/Map$Entry<",
            "+TClassKey;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p4, :cond_0

    goto :goto_0

    .line 694
    :cond_0
    invoke-interface {p4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    :goto_0
    return p3

    .line 699
    :cond_1
    invoke-interface {p4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Comparable;

    const/4 v1, 0x0

    .line 702
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 705
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 706
    invoke-interface {v2, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSuperclass(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getClassEntryByType(Ljava/lang/CharSequence;)Ljava/util/Map$Entry;

    move-result-object v2

    .line 707
    invoke-direct {p0, p1, p2, p3, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeClass(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I

    move-result p3

    .line 710
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getInterfaces(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 711
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getClassEntryByType(Ljava/lang/CharSequence;)Ljava/util/Map$Entry;

    move-result-object v3

    .line 712
    invoke-direct {p0, p1, p2, p3, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeClass(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I

    move-result p3

    goto :goto_1

    :cond_2
    add-int/lit8 v2, p3, 0x1

    .line 716
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p4, p3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 720
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getType(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 721
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getAccessFlags(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 722
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSuperclass(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/android/tools/smali/dexlib2/writer/NullableIndexSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 723
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    iget-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getInterfaces(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getNullableItemOffset(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 724
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSourceFile(Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-interface {p3, p4}, Lcom/android/tools/smali/dexlib2/writer/NullableIndexSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 725
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getAnnotationDirectoryOffset(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 727
    iget-object p3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedStaticFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p3

    .line 728
    iget-object p4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedInstanceFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p4

    .line 729
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v3

    .line 730
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    .line 731
    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x1

    if-gtz v5, :cond_4

    .line 732
    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result v5

    if-gtz v5, :cond_4

    .line 733
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v5

    if-gtz v5, :cond_4

    .line 734
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v5

    if-lez v5, :cond_3

    goto :goto_2

    :cond_3
    move v5, v1

    goto :goto_3

    :cond_4
    :goto_2
    move v5, v6

    :goto_3
    if-eqz v5, :cond_5

    .line 737
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v7

    invoke-virtual {p1, v7}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_4

    .line 739
    :cond_5
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 742
    :goto_4
    iget-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v7, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getStaticInitializers(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 744
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    invoke-interface {v1, v0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItemOffset(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    goto :goto_5

    .line 746
    :cond_6
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    :goto_5
    if-eqz v5, :cond_7

    .line 751
    iget p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numClassDataItems:I

    add-int/2addr p1, v6

    iput p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numClassDataItems:I

    .line 753
    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 754
    invoke-interface {p4}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 755
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 756
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 758
    invoke-direct {p0, p2, p3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedFields(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    .line 759
    invoke-direct {p0, p2, p4}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedFields(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    .line 760
    invoke-direct {p0, p2, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedMethods(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    .line 761
    invoke-direct {p0, p2, v4}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedMethods(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V

    :cond_7
    return v2
.end method

.method private writeClasses(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 552
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    .line 553
    invoke-virtual {p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classDataSectionOffset:I

    .line 555
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 556
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 559
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/util/Map$Entry;

    .line 560
    invoke-direct {p0, p2, p3, v3, v5}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeClass(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;ILjava/util/Map$Entry;)I

    move-result v3

    goto :goto_0

    .line 563
    :cond_0
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldWriteHiddenApiRestrictions()Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 567
    :cond_1
    invoke-virtual {p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 568
    invoke-virtual {p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p2

    iput p2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hiddenApiRestrictionsOffset:I

    .line 570
    new-instance p2, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 571
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableValueComparator()Ljava/util/Comparator;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 572
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, p1, p3, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;-><init>(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;I)V

    .line 575
    :try_start_0
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_1
    if-ge v2, p1, :cond_6

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    add-int/lit8 v2, v2, 0x1

    check-cast p3, Ljava/util/Map$Entry;

    .line 577
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    invoke-interface {v1, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedStaticFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 578
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_2

    :catchall_0
    move-exception p0

    goto/16 :goto_6

    .line 581
    :cond_2
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    invoke-interface {v1, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedInstanceFields(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 582
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_3

    .line 585
    :cond_3
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Comparable;

    invoke-interface {v1, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 586
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_4

    .line 589
    :cond_4
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Comparable;

    invoke-interface {v1, p3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_5
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 590
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->writeRestriction(Ljava/util/Set;)V

    goto :goto_5

    .line 593
    :cond_5
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->finishClass()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_1

    .line 596
    :cond_6
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->close()V

    return-void

    :goto_6
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$RestrictionsWriter;->close()V

    .line 597
    throw p0
.end method

.method private writeCodeItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;Ljava/util/List;Ljava/lang/Iterable;I)I
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Ljava/io/ByteArrayOutputStream;",
            "TMethodKey;",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/TryBlock<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;",
            ">;>;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;",
            ">;I)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v9, p2

    move-object/from16 v0, p3

    move/from16 v2, p6

    if-nez p5, :cond_0

    if-nez v2, :cond_0

    const/4 p0, -0x1

    return p0

    .line 1283
    :cond_0
    iget v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numCodeItemItems:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numCodeItemItems:I

    .line 1285
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 1287
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v10

    .line 1289
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getRegisterCount(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1291
    sget-object v3, Lcom/android/tools/smali/dexlib2/AccessFlags;->STATIC:Lcom/android/tools/smali/dexlib2/AccessFlags;

    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4, v0}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getMethodAccessFlags(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/tools/smali/dexlib2/AccessFlags;->isSet(I)Z

    move-result v3

    .line 1292
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    .line 1293
    invoke-interface {v6, v0}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getPrototype(Ljava/lang/Object;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v0

    invoke-interface {v5, v0}, Lcom/android/tools/smali/dexlib2/writer/ProtoSection;->getParameters(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 1292
    invoke-interface {v4, v0}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    .line 1295
    invoke-static {v0, v3}, Lcom/android/tools/smali/dexlib2/util/MethodUtil;->getParameterRegisterCount(Ljava/util/Collection;Z)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    const/4 v11, 0x0

    if-eqz p5, :cond_f

    .line 1298
    invoke-static/range {p4 .. p4}, Lcom/android/tools/smali/dexlib2/writer/util/TryListBuilder;->massageTryBlocks(Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    .line 1302
    invoke-interface/range {p5 .. p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v11

    move v13, v3

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 1303
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v5

    add-int/2addr v13, v5

    .line 1305
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v5

    iget v5, v5, Lcom/android/tools/smali/dexlib2/Opcode;->referenceType:I

    const/4 v6, 0x3

    if-eq v5, v6, :cond_3

    const/4 v6, 0x5

    if-eq v5, v6, :cond_2

    move v4, v11

    goto :goto_1

    .line 1318
    :cond_2
    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v4

    goto :goto_1

    .line 1307
    :cond_3
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1308
    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 1309
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v6

    .line 1310
    invoke-static {v6}, Lcom/android/tools/smali/dexlib2/util/InstructionUtil;->isInvokePolymorphic(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 1311
    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/VariableRegisterInstruction;->getRegisterCount()I

    move-result v4

    goto :goto_1

    .line 1313
    :cond_4
    invoke-static {v6}, Lcom/android/tools/smali/dexlib2/util/InstructionUtil;->isInvokeStatic(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v4

    invoke-static {v5, v4}, Lcom/android/tools/smali/dexlib2/util/MethodUtil;->getParameterRegisterCount(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;Z)I

    move-result v4

    :goto_1
    if-le v4, v3, :cond_1

    move v3, v4

    goto :goto_0

    .line 1326
    :cond_5
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1327
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1328
    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1330
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    iget-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    iget-object v8, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    move-object v1, p1

    .line 1331
    invoke-static/range {v0 .. v8}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->makeInstructionWriter(Lcom/android/tools/smali/dexlib2/Opcodes;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/StringSection;Lcom/android/tools/smali/dexlib2/writer/TypeSection;Lcom/android/tools/smali/dexlib2/writer/FieldSection;Lcom/android/tools/smali/dexlib2/writer/MethodSection;Lcom/android/tools/smali/dexlib2/writer/ProtoSection;Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;)Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;

    move-result-object v0

    .line 1334
    invoke-virtual {p1, v13}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1336
    invoke-interface/range {p5 .. p5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v11

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 1338
    :try_start_0
    sget-object v6, Lcom/android/tools/smali/dexlib2/writer/DexWriter$8;->$SwitchMap$com$android$tools$smali$dexlib2$Format:[I

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v7

    iget-object v7, v7, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    .line 1448
    new-instance p0, Lcom/android/tools/smali/util/ExceptionWithContext;

    const-string v0, "Unsupported instruction format: %s"

    .line 1449
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v1

    iget-object v1, v1, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 67
    invoke-direct {p0, v5, v0, v1}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1449
    throw p0

    :catch_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_4

    .line 1445
    :pswitch_0
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;)V

    goto/16 :goto_3

    .line 1442
    :pswitch_1
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/PackedSwitchPayload;)V

    goto/16 :goto_3

    .line 1439
    :pswitch_2
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/ArrayPayload;)V

    goto/16 :goto_3

    .line 1436
    :pswitch_3
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction51l;)V

    goto/16 :goto_3

    .line 1433
    :pswitch_4
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction4rcc;)V

    goto/16 :goto_3

    .line 1430
    :pswitch_5
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction45cc;)V

    goto/16 :goto_3

    .line 1427
    :pswitch_6
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rms;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rms;)V

    goto/16 :goto_3

    .line 1424
    :pswitch_7
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rmi;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rmi;)V

    goto/16 :goto_3

    .line 1421
    :pswitch_8
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rc;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction3rc;)V

    goto/16 :goto_3

    .line 1418
    :pswitch_9
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35ms;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35ms;)V

    goto/16 :goto_3

    .line 1415
    :pswitch_a
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35mi;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35mi;)V

    goto/16 :goto_3

    .line 1412
    :pswitch_b
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35c;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction35c;)V

    goto/16 :goto_3

    .line 1409
    :pswitch_c
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction32x;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction32x;)V

    goto/16 :goto_3

    .line 1406
    :pswitch_d
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31t;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31t;)V

    goto/16 :goto_3

    .line 1403
    :pswitch_e
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31i;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31i;)V

    goto/16 :goto_3

    .line 1400
    :pswitch_f
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31c;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction31c;)V

    goto/16 :goto_3

    .line 1397
    :pswitch_10
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction30t;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction30t;)V

    goto/16 :goto_3

    .line 1394
    :pswitch_11
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction23x;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction23x;)V

    goto/16 :goto_3

    .line 1391
    :pswitch_12
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22x;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22x;)V

    goto/16 :goto_3

    .line 1388
    :pswitch_13
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22t;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22t;)V

    goto/16 :goto_3

    .line 1385
    :pswitch_14
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22s;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22s;)V

    goto/16 :goto_3

    .line 1382
    :pswitch_15
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22cs;)V

    goto :goto_3

    .line 1379
    :pswitch_16
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22c;)V

    goto :goto_3

    .line 1376
    :pswitch_17
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22b;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction22b;)V

    goto :goto_3

    .line 1373
    :pswitch_18
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21t;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21t;)V

    goto :goto_3

    .line 1370
    :pswitch_19
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21s;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21s;)V

    goto :goto_3

    .line 1367
    :pswitch_1a
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21lh;)V

    goto :goto_3

    .line 1364
    :pswitch_1b
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21ih;)V

    goto :goto_3

    .line 1361
    :pswitch_1c
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21c;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction21c;)V

    goto :goto_3

    .line 1358
    :pswitch_1d
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20t;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20t;)V

    goto :goto_3

    .line 1355
    :pswitch_1e
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction20bc;)V

    goto :goto_3

    .line 1352
    :pswitch_1f
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction12x;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction12x;)V

    goto :goto_3

    .line 1349
    :pswitch_20
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11x;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11x;)V

    goto :goto_3

    .line 1346
    :pswitch_21
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11n;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction11n;)V

    goto :goto_3

    .line 1343
    :pswitch_22
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10x;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10x;)V

    goto :goto_3

    .line 1340
    :pswitch_23
    move-object v5, v4

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10t;

    invoke-virtual {v0, v5}, Lcom/android/tools/smali/dexlib2/writer/InstructionWriter;->write(Lcom/android/tools/smali/dexlib2/iface/instruction/formats/Instruction10t;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1454
    :goto_3
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getCodeUnits()I

    move-result v4

    add-int/2addr v3, v4

    goto/16 :goto_2

    .line 1452
    :goto_4
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Error while writing instruction at code offset 0x%x"

    invoke-static {p0, v1, v0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return v11

    .line 1457
    :cond_6
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_e

    .line 1458
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 1461
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1462
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    .line 1463
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v3

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 1465
    :cond_7
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-static {v9, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    .line 1467
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/TryBlock;

    .line 1468
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getStartCodeAddress()I

    move-result v4

    .line 1469
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getCodeUnitCount()I

    move-result v6

    add-int/2addr v6, v4

    sub-int/2addr v6, v4

    .line 1473
    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1474
    invoke-virtual {p1, v6}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1476
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_c

    .line 1480
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 1481
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-eqz v6, :cond_9

    .line 1483
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    goto :goto_6

    .line 1486
    :cond_9
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 1487
    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1488
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v0, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1491
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    .line 1492
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v6

    add-int/lit8 v7, v4, -0x1

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    .line 1493
    invoke-interface {v6}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->getExceptionType()Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_a

    mul-int/lit8 v4, v4, -0x1

    add-int/lit8 v4, v4, 0x1

    .line 1498
    :cond_a
    invoke-static {v9, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeSleb128(Ljava/io/OutputStream;I)V

    .line 1499
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/TryBlock;->getExceptionHandlers()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;

    .line 1500
    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getExceptionType(Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;)Ljava/lang/CharSequence;

    move-result-object v6

    .line 1502
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/iface/ExceptionHandler;->getHandlerCodeAddress()I

    move-result v4

    if-eqz v6, :cond_b

    .line 1506
    iget-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v7, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v6

    invoke-static {v9, v6}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    .line 1507
    invoke-static {v9, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    goto :goto_7

    .line 1510
    :cond_b
    invoke-static {v9, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(Ljava/io/OutputStream;I)V

    goto :goto_7

    .line 1477
    :cond_c
    const-string p0, "No exception handlers for the try block!"

    new-array v0, v11, [Ljava/lang/Object;

    invoke-static {v5, p0, v0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return v11

    .line 1516
    :cond_d
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-lez p0, :cond_e

    .line 1517
    invoke-virtual {v9, p1}, Ljava/io/ByteArrayOutputStream;->writeTo(Ljava/io/OutputStream;)V

    .line 1518
    invoke-virtual {v9}, Ljava/io/ByteArrayOutputStream;->reset()V

    :cond_e
    return v10

    .line 1523
    :cond_f
    invoke-virtual {p1, v11}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1524
    invoke-virtual {p1, v11}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1525
    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1526
    invoke-virtual {p1, v11}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return v10

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private writeDebugAndCodeItems(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStream;)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v8, p2

    .line 1109
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1110
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v2

    iput v2, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->debugSectionOffset:I

    .line 1112
    new-instance v2, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/4 v9, 0x0

    invoke-direct {v2, v8, v9}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;-><init>(Ljava/io/OutputStream;I)V

    .line 1114
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 1116
    iget-object v4, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedClasses()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Comparable;

    .line 1117
    iget-object v5, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedDirectMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v5

    .line 1118
    iget-object v6, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getSortedVirtualMethods(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v4

    .line 50
    new-instance v12, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-direct {v12, v5, v4, v9}, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;-><init>(Ljava/util/Iterator;Ljava/lang/Object;I)V

    .line 1123
    :goto_0
    invoke-virtual {v12}, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v12}, Lcom/android/tools/smali/util/ChainedIterable$ChainedIterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1124
    iget-object v5, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 1125
    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getTryBlocks(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 1126
    iget-object v6, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getInstructions(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v6

    .line 1127
    iget-object v7, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v7, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getDebugItems(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v7

    if-eqz v6, :cond_2

    .line 1129
    iget-object v13, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {v13}, Lcom/android/tools/smali/dexlib2/writer/StringSection;->hasJumboIndexes()Z

    move-result v13

    if-eqz v13, :cond_2

    .line 1131
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_2

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    .line 1132
    invoke-interface {v14}, Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;->getOpcode()Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object v15

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->CONST_STRING:Lcom/android/tools/smali/dexlib2/Opcode;

    if-ne v15, v9, :cond_1

    .line 1133
    iget-object v9, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast v14, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;

    .line 1134
    invoke-interface {v14}, Lcom/android/tools/smali/dexlib2/iface/instruction/ReferenceInstruction;->getReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object v14

    check-cast v14, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    .line 1133
    invoke-interface {v9, v14}, Lcom/android/tools/smali/dexlib2/writer/StringSection;->getItemIndex(Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)I

    move-result v9

    const/high16 v14, 0x10000

    if-lt v9, v14, :cond_1

    .line 1142
    iget-object v5, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 1143
    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->makeMutableMethodImplementation(Ljava/lang/Object;)Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;

    move-result-object v5

    .line 1144
    invoke-direct {v1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fixInstructions(Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;)V

    .line 1146
    invoke-virtual {v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getInstructions()Ljava/util/List;

    move-result-object v6

    .line 1147
    invoke-virtual {v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getTryBlocks()Ljava/util/List;

    move-result-object v7

    .line 1148
    invoke-virtual {v5}, Lcom/android/tools/smali/dexlib2/builder/MutableMethodImplementation;->getDebugItems()Ljava/lang/Iterable;

    move-result-object v5

    move-object/from16 v16, v7

    move-object v7, v5

    move-object/from16 v5, v16

    goto :goto_2

    :cond_1
    const/4 v9, 0x0

    goto :goto_1

    .line 1152
    :cond_2
    :goto_2
    iget-object v9, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v9, v4}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getParameterNames(Ljava/lang/Object;)Ljava/lang/Iterable;

    move-result-object v9

    invoke-direct {v1, v0, v9, v7}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeDebugItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/lang/Iterable;Ljava/lang/Iterable;)I

    move-result v7

    .line 1155
    :try_start_0
    invoke-direct/range {v1 .. v7}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeCodeItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/io/ByteArrayOutputStream;Ljava/lang/Object;Ljava/util/List;Ljava/lang/Iterable;I)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 1163
    new-instance v6, Lcom/android/tools/smali/dexlib2/writer/DexWriter$CodeItemOffset;

    const/4 v7, 0x0

    invoke-direct {v6, v4, v5, v7}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$CodeItemOffset;-><init>(Ljava/lang/Object;ILcom/android/tools/smali/dexlib2/writer/DexWriter$1;)V

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    const/4 v9, 0x0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 1158
    iget-object v1, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    .line 1159
    invoke-interface {v1, v4}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getMethodReference(Ljava/lang/Object;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Exception occurred while writing code_item for method %s"

    invoke-static {v0, v2, v1}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 1168
    :cond_4
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 1169
    invoke-virtual {v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v3

    iput v3, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->codeSectionOffset:I

    .line 1171
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V

    .line 1172
    invoke-virtual {v8, v0}, Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStream;->writeTo(Ljava/io/OutputStream;)V

    .line 1173
    invoke-virtual {v8}, Ljava/io/OutputStream;->close()V

    .line 1175
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v0, :cond_5

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v9, v9, 0x1

    check-cast v2, Lcom/android/tools/smali/dexlib2/writer/DexWriter$CodeItemOffset;

    .line 1176
    iget-object v3, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    iget-object v4, v2, Lcom/android/tools/smali/dexlib2/writer/DexWriter$CodeItemOffset;->method:Ljava/lang/Object;

    iget v5, v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->codeSectionOffset:I

    iget v2, v2, Lcom/android/tools/smali/dexlib2/writer/DexWriter$CodeItemOffset;->codeOffset:I

    add-int/2addr v5, v2

    invoke-interface {v3, v4, v5}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->setCodeItemOffset(Ljava/lang/Object;I)V

    goto :goto_3

    :cond_5
    return-void
.end method

.method private writeDebugItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/lang/Iterable;Ljava/lang/Iterable;)I
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Ljava/lang/Iterable<",
            "+TStringKey;>;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eqz p2, :cond_2

    .line 105
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    .line 107
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    .line 109
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    goto :goto_0

    .line 1205
    :cond_0
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v5, v0

    move v4, v1

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    if-eqz v6, :cond_1

    move v4, v5

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    move v3, v0

    move v4, v1

    :cond_3
    if-ne v4, v1, :cond_5

    if-eqz p3, :cond_4

    .line 1215
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    return v0

    .line 1219
    :cond_5
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v2

    if-eqz p3, :cond_7

    .line 1223
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    .line 1224
    instance-of v6, v5, Lcom/android/tools/smali/dexlib2/iface/debug/LineNumber;

    if-eqz v6, :cond_6

    .line 1225
    check-cast v5, Lcom/android/tools/smali/dexlib2/iface/debug/LineNumber;

    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/iface/debug/LineNumber;->getLineNumber()I

    move-result v4

    goto :goto_2

    :cond_7
    move v4, v0

    .line 1231
    :goto_2
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1232
    new-instance v6, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    const/16 v7, 0x40

    invoke-direct {v6, v5, v0, v7}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;-><init>(Ljava/io/OutputStream;II)V

    .line 1233
    new-instance v7, Lcom/android/tools/smali/dexlib2/writer/DebugWriter;

    iget-object v8, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v9, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-direct {v7, v8, v9, v6}, Lcom/android/tools/smali/dexlib2/writer/DebugWriter;-><init>(Lcom/android/tools/smali/dexlib2/writer/StringSection;Lcom/android/tools/smali/dexlib2/writer/TypeSection;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 1235
    invoke-virtual {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 1237
    invoke-virtual {v6, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    if-eqz p2, :cond_9

    .line 1240
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v8, v0

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    if-ne v8, v3, :cond_8

    goto :goto_4

    :cond_8
    add-int/lit8 v8, v8, 0x1

    .line 1245
    iget-object v10, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {v10, v9}, Lcom/android/tools/smali/dexlib2/writer/NullableIndexSection;->getNullableItemIndex(Ljava/lang/Object;)I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v6, v9}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    goto :goto_3

    :cond_9
    :goto_4
    if-eqz p3, :cond_a

    .line 1250
    invoke-virtual {v7, v4}, Lcom/android/tools/smali/dexlib2/writer/DebugWriter;->reset(I)V

    .line 1252
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;

    .line 1253
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v7, p3}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->writeDebugItem(Lcom/android/tools/smali/dexlib2/writer/DebugWriter;Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;)V

    goto :goto_5

    .line 1257
    :cond_a
    invoke-virtual {v6, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    .line 1259
    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    .line 1260
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    .line 1261
    new-instance p3, Lcom/android/tools/smali/dexlib2/writer/DebugInfoCache;

    invoke-direct {p3, p2}, Lcom/android/tools/smali/dexlib2/writer/DebugInfoCache;-><init>([B)V

    .line 1262
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->debugInfoCaches:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, p3, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ltz v0, :cond_b

    return v0

    .line 1266
    :cond_b
    invoke-virtual {p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write([B)V

    .line 1267
    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->debugInfoCaches:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p3, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1268
    iget p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    return v2
.end method

.method private writeEncodedArrays(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 885
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;-><init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexWriter$1;)V

    .line 886
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v1

    iput v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySectionOffset:I

    .line 887
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    .line 888
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 889
    new-instance v2, Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;

    invoke-direct {v2, p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$6;-><init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 903
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_0
    if-ge v3, v2, :cond_1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    .line 904
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 905
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    .line 906
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;->getEncodedValueList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 907
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 908
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 909
    invoke-virtual {p0, v0, v5}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeEncodedFields(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Ljava/util/Collection<",
            "+TFieldKey;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 828
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 829
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v2, v1}, Lcom/android/tools/smali/dexlib2/writer/FieldSection;->getFieldIndex(Ljava/lang/Object;)I

    move-result v2

    .line 830
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getFieldHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    .line 831
    iput-boolean v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    :cond_0
    sub-int v0, v2, v0

    .line 833
    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 834
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getFieldAccessFlags(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    move v0, v2

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeEncodedMethods(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Ljava/util/Collection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;",
            "Ljava/util/Collection<",
            "+TMethodKey;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 843
    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 844
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v2, v1}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getMethodIndex(Ljava/lang/Object;)I

    move-result v2

    .line 845
    iget-object v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v3, v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getMethodHiddenApiRestrictions(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v3, 0x1

    .line 846
    iput-boolean v3, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hasHiddenApiRestrictions:Z

    :cond_0
    sub-int v0, v2, v0

    .line 848
    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 849
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getMethodAccessFlags(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 850
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/ClassSection;->getCodeItemOffset(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    move v0, v2

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeFields(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 519
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    .line 522
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 523
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 525
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    .line 526
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 528
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/FieldSection;->getDefiningClass(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v4, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 529
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/FieldSection;->getFieldType(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v4, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 530
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/FieldSection;->getName(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v4, v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeHeader(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1651
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->opcodes:Lcom/android/tools/smali/dexlib2/Opcodes;

    iget v0, v0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/HeaderItem;->getMagicForApi(I)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write([B)V

    const/4 v0, 0x0

    .line 1654
    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/16 v1, 0x14

    .line 1657
    new-array v1, v1, [B

    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write([B)V

    .line 1659
    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/16 v1, 0x70

    .line 1660
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const v1, 0x12345678

    .line 1661
    invoke-virtual {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1664
    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1665
    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1668
    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->mapSectionOffset:I

    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1672
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V

    .line 1673
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V

    .line 1674
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V

    .line 1675
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V

    .line 1676
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V

    .line 1677
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    invoke-direct {p0, p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V

    sub-int/2addr p3, p2

    .line 1680
    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1681
    invoke-virtual {p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void
.end method

.method private writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1599
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 1600
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->mapSectionOffset:I

    .line 1601
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->calcNumItems()I

    move-result v0

    .line 1603
    invoke-virtual {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1606
    invoke-direct {p0, p1, v0, v1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1607
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    invoke-direct {p0, p1, v1, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1608
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSectionOffset:I

    const/4 v3, 0x2

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1609
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSectionOffset:I

    const/4 v3, 0x3

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1610
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSectionOffset:I

    const/4 v3, 0x4

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1611
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSectionOffset:I

    const/4 v3, 0x5

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1612
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classIndexSectionOffset:I

    const/4 v3, 0x6

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1613
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSectionOffset:I

    const/4 v3, 0x7

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1614
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSectionOffset:I

    const/16 v3, 0x8

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1618
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringDataSectionOffset:I

    const/16 v3, 0x2002

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1619
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSectionOffset:I

    const/16 v3, 0x1001

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1620
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySectionOffset:I

    const/16 v3, 0x2005

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1622
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSectionOffset:I

    const/16 v3, 0x2004

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1623
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    .line 1624
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldCreateEmptyAnnotationSet()Z

    move-result v2

    add-int/2addr v0, v2

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSectionOffset:I

    const/16 v3, 0x1003

    .line 1623
    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1626
    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationSetRefItems:I

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetRefSectionOffset:I

    const/16 v3, 0x1002

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1627
    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numAnnotationDirectoryItems:I

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationDirectorySectionOffset:I

    const/16 v3, 0x2006

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1629
    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numDebugInfoItems:I

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->debugSectionOffset:I

    const/16 v3, 0x2003

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1630
    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numCodeItemItems:I

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->codeSectionOffset:I

    const/16 v3, 0x2001

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1631
    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->numClassDataItems:I

    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classDataSectionOffset:I

    const/16 v3, 0x2000

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    .line 1633
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->shouldWriteHiddenApiRestrictions()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0xf000

    .line 1634
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hiddenApiRestrictionsOffset:I

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    :cond_0
    const/16 v0, 0x1000

    .line 1637
    iget v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->mapSectionOffset:I

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V

    return-void
.end method

.method private writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;III)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p3, :cond_0

    .line 1642
    invoke-virtual {p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    const/4 p0, 0x0

    .line 1643
    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 1644
    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 1645
    invoke-virtual {p1, p4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    :cond_0
    return-void
.end method

.method private writeMethodHandles(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 783
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSectionOffset:I

    .line 785
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    .line 786
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 788
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    .line 787
    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 792
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/util/Map$Entry;

    add-int/lit8 v6, v3, 0x1

    .line 793
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 794
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    .line 795
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v5

    invoke-virtual {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 796
    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 798
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v5

    packed-switch v5, :pswitch_data_0

    .line 816
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string v0, "Invalid method handle type: %d"

    invoke-static {p1, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 811
    :pswitch_0
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    iget-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    .line 812
    invoke-interface {v7, v3}, Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;->getMethodReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object v3

    .line 811
    invoke-interface {v5, v3}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v3

    goto :goto_1

    .line 803
    :pswitch_1
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    iget-object v7, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    .line 804
    invoke-interface {v7, v3}, Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;->getFieldReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object v3

    .line 803
    invoke-interface {v5, v3}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v3

    .line 819
    :goto_1
    invoke-virtual {p1, v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 820
    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    move v3, v6

    goto :goto_0

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private writeMethods(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 535
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSectionOffset:I

    .line 538
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 539
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 541
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    .line 542
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 544
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getDefiningClass(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v4, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 545
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getPrototype(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object v6

    invoke-interface {v4, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    .line 546
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/MethodSection;->getName(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v4, v2}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeProtos(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSectionOffset:I

    .line 506
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 507
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->comparableKeyComparator()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 509
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    .line 510
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    .line 512
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/ProtoSection;->getShorty(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v4, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 513
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/ProtoSection;->getReturnType(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-interface {v4, v6}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 514
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    invoke-interface {v6, v2}, Lcom/android/tools/smali/dexlib2/writer/ProtoSection;->getParameters(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v4, v2}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getNullableItemOffset(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeSectionInfo(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1685
    invoke-virtual {p1, p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    if-lez p2, :cond_0

    .line 1687
    invoke-virtual {p1, p3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 1689
    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    return-void
.end method

.method private writeStrings(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 473
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringIndexSectionOffset:I

    .line 474
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringDataSectionOffset:I

    .line 476
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 477
    sget-object p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->toStringKeyComparator:Ljava/util/Comparator;

    invoke-static {v0, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 479
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    if-ge v3, p0, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    .line 480
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 482
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 483
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {p2, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUleb128(I)V

    .line 484
    invoke-virtual {p2, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeString(Ljava/lang/String;)V

    .line 485
    invoke-virtual {p2, v1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->write(I)V

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeTypeLists(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 856
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 857
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSectionOffset:I

    .line 858
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    .line 859
    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/OffsetSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 860
    new-instance v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;

    invoke-direct {v1, p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter$5;-><init>(Lcom/android/tools/smali/dexlib2/writer/DexWriter;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 872
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_0
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/util/Map$Entry;

    .line 873
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->align()V

    .line 874
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 876
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v4, v3}, Lcom/android/tools/smali/dexlib2/writer/TypeListSection;->getTypes(Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v3

    .line 877
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    .line 878
    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    .line 879
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v5, v4}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeUshort(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeTypes(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 490
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v0

    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSectionOffset:I

    .line 493
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v1}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 494
    sget-object v1, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->toStringKeyComparator:Ljava/util/Comparator;

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 496
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    .line 497
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    .line 498
    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    iget-object v6, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v6, v4}, Lcom/android/tools/smali/dexlib2/writer/TypeSection;->getString(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v2, v4}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemIndex(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->writeInt(I)V

    move v2, v5

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public getFieldReferences()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 332
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 333
    sget-object v2, Lcom/android/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-virtual {v2, v1}, Lcom/android/tools/smali/dexlib2/formatter/DexFormatter;->getFieldDescriptor(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getMethodReferences()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 322
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 323
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 324
    sget-object v2, Lcom/android/tools/smali/dexlib2/formatter/DexFormatter;->INSTANCE:Lcom/android/tools/smali/dexlib2/formatter/DexFormatter;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-virtual {v2, v1}, Lcom/android/tools/smali/dexlib2/formatter/DexFormatter;->getMethodDescriptor(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public abstract getSectionProvider()Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
            "TStringKey;TStringRef;TTypeKey;TTypeRef;TProtoRefKey;TFieldRefKey;TMethodRefKey;TClassKey;TCallSiteKey;TMethodHandleKey;TAnnotationKey;TAnnotationSetKey;TType",
            "ListKey;",
            "TFieldKey;TMethodKey;TEncodedArrayKey;TEncodedValue;TAnnotationElement;TStringSectionType;TTypeSectionType;TProtoSectionType;TFieldSectionType;TMethodSectionType;TClassSectionType;TCallSiteSectionType;TMethodHandleSectionType;TType",
            "ListSectionType;",
            "TAnnotationSectionType;TAnnotationSetSectionType;TEncodedArraySectionType;>.SectionProvider;"
        }
    .end annotation
.end method

.method public getTypeReferences()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 340
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 341
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItems()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 342
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public hasOverflowed()Z
    .locals 1

    const/high16 v0, 0x10000

    .line 356
    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->hasOverflowed(I)Z

    move-result p0

    return p0
.end method

.method public hasOverflowed(I)Z
    .locals 4

    .line 366
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->overflowableSections:[Lcom/android/tools/smali/dexlib2/writer/IndexSection;

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 367
    invoke-interface {v3}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v3

    if-le v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public abstract writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
            "TStringKey;TStringRef;TTypeKey;TTypeRef;TProtoRefKey;TFieldRefKey;TMethodRefKey;TClassKey;TCallSiteKey;TMethodHandleKey;TAnnotationKey;TAnnotationSetKey;TType",
            "ListKey;",
            "TFieldKey;TMethodKey;TEncodedArrayKey;TEncodedValue;TAnnotationElement;TStringSectionType;TTypeSectionType;TProtoSectionType;TFieldSectionType;TMethodSectionType;TClassSectionType;TCallSiteSectionType;TMethodHandleSectionType;TType",
            "ListSectionType;",
            "TAnnotationSectionType;TAnnotationSetSectionType;TEncodedArraySectionType;>.InternalEncodedValueWriter;TEncodedValue;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 373
    invoke-static {}, Lcom/android/tools/smali/dexlib2/writer/io/MemoryDeferredOutputStream;->getFactory()Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStreamFactory;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStreamFactory;)V

    return-void
.end method

.method public writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStreamFactory;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 379
    :try_start_0
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->getDataSectionOffset()I

    move-result v0

    const/4 v1, 0x0

    .line 381
    invoke-static {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v2, 0x70

    .line 382
    :try_start_1
    invoke-static {p1, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 383
    :try_start_2
    invoke-static {p1, v0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 384
    :try_start_3
    invoke-direct {p0, v2, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeStrings(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 385
    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeTypes(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 386
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeTypeLists(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 387
    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeProtos(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 388
    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeFields(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 389
    invoke-direct {p0, v2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMethods(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 392
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v4

    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 393
    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v5

    mul-int/lit8 v5, v5, 0x20

    add-int/2addr v5, v4

    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    .line 394
    invoke-interface {v4}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v4

    mul-int/lit8 v4, v4, 0x4

    add-int/2addr v4, v5

    .line 392
    invoke-static {p1, v4}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 395
    :try_start_4
    invoke-direct {p0, v4}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMethodHandles(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    if-eqz v4, :cond_0

    .line 396
    :try_start_5
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception p0

    goto/16 :goto_4

    .line 399
    :cond_0
    :goto_0
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeEncodedArrays(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 402
    invoke-virtual {v2}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result v4

    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    .line 403
    invoke-interface {v5}, Lcom/android/tools/smali/dexlib2/writer/IndexSection;->getItemCount()I

    move-result v5

    mul-int/lit8 v5, v5, 0x20

    add-int/2addr v5, v4

    .line 402
    invoke-static {p1, v5}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->outputAt(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;I)Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;

    move-result-object v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 404
    :try_start_6
    invoke-direct {p0, v4}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeCallSites(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v4, :cond_1

    .line 405
    :try_start_7
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 407
    :cond_1
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeAnnotations(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 408
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeAnnotationSets(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 409
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeAnnotationSetRefs(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 410
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeAnnotationDirectories(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 411
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStreamFactory;->makeDeferredOutputStream()Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStream;

    move-result-object p2

    invoke-direct {p0, v3, p2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeDebugAndCodeItems(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/io/DeferredOutputStream;)V

    .line 412
    invoke-direct {p0, p1, v2, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeClasses(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 414
    invoke-direct {p0, v3}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeMapItem(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;)V

    .line 415
    invoke-virtual {v3}, Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;->getPosition()I

    move-result p2

    invoke-direct {p0, v1, v0, p2}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeHeader(Lcom/android/tools/smali/dexlib2/writer/DexDataWriter;II)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 416
    :try_start_8
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :try_start_9
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz v1, :cond_2

    :try_start_a
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    goto :goto_1

    :catchall_1
    move-exception p0

    goto :goto_a

    .line 417
    :cond_2
    :goto_1
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->updateSignature(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V

    .line 418
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->updateChecksum(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 420
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->close()V

    return-void

    :catchall_2
    move-exception p0

    goto :goto_8

    :catchall_3
    move-exception p0

    goto :goto_6

    :catchall_4
    move-exception p0

    if-eqz v4, :cond_3

    .line 402
    :try_start_b
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_2

    :catchall_5
    move-exception p2

    :try_start_c
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    :catchall_6
    move-exception p0

    if-eqz v4, :cond_4

    .line 392
    :try_start_d
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_3

    :catchall_7
    move-exception p2

    :try_start_e
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_3
    throw p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    :goto_4
    if-eqz v3, :cond_5

    .line 381
    :try_start_f
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    goto :goto_5

    :catchall_8
    move-exception p2

    :try_start_10
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_5
    throw p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    :goto_6
    if-eqz v2, :cond_6

    :try_start_11
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    goto :goto_7

    :catchall_9
    move-exception p2

    :try_start_12
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_7
    throw p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    :goto_8
    if-eqz v1, :cond_7

    :try_start_13
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    goto :goto_9

    :catchall_a
    move-exception p2

    :try_start_14
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_9
    throw p0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    .line 420
    :goto_a
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;->close()V

    .line 421
    throw p0
.end method
