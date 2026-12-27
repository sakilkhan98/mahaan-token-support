.class public Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;
.super Lcom/android/tools/smali/dexlib2/writer/DexWriter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$DexBuilderSectionProvider;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSiteReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotation;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSitePool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedArrayPool;",
        ">;"
    }
.end annotation


# direct methods
.method public static synthetic $r8$lambda$FINDrFG_OIQ3s66wBn726ilc8sc(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->lambda$internArrayEncodedValue$2(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FaW2dep4X6bS6UEmMZvopZNnDSs(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->lambda$internAnnotationElements$1(Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VgjjttX44QcEpKJw71M6z99beog(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->lambda$internMethodParameters$0(Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V
    .locals 0

    .line 113
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V

    return-void
.end method

.method private internAnnotationElement(Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;
    .locals 3

    .line 359
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v1

    .line 360
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V

    return-object v0
.end method

.method private internAnnotationEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;
    .locals 3

    .line 415
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    .line 416
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v1

    .line 417
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internAnnotationElements(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;Ljava/util/Set;)V

    return-object v0
.end method

.method private internArrayEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;
    .locals 3

    .line 421
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v1, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;I)V

    .line 422
    invoke-interface {p1, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 421
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method private internEnumEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;
    .locals 1

    .line 426
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;->internField(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;)V

    return-object v0
.end method

.method private internFieldEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;
    .locals 1

    .line 430
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;->internField(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;)V

    return-object v0
.end method

.method private internMethodEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;
    .locals 1

    .line 434
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;->internMethod(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;)V

    return-object v0
.end method

.method private internMethodHandleEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;
    .locals 1

    .line 452
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)V

    return-object v0
.end method

.method private internMethodParameter(Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;
    .locals 4

    .line 282
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    .line 283
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v1

    iget-object v2, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast v2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;

    .line 284
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;->internNullableString(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v2

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;

    .line 285
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;->getAnnotations()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;)V

    return-object v0
.end method

.method private internMethodParameters(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 275
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 277
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;I)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 278
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 277
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private internMethodTypeEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;
    .locals 1

    .line 447
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;->internMethodProto(Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;)V

    return-object v0
.end method

.method private internStringEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;
    .locals 1

    .line 438
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;)V

    return-object v0
.end method

.method private internTypeEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;
    .locals 1

    .line 442
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;)V

    return-object v0
.end method

.method private synthetic lambda$internAnnotationElements$1(Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;
    .locals 0

    .line 355
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internAnnotationElement(Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$internArrayEncodedValue$2(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;
    .locals 0

    .line 422
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$internMethodParameters$0(Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;
    .locals 0

    .line 278
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodParameter(Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public getSectionProvider()Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSiteReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotation;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSitePool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedArrayPool;",
            ">.SectionProvider;"
        }
    .end annotation

    .line 117
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$DexBuilderSectionProvider;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$DexBuilderSectionProvider;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;)V

    return-object v0
.end method

.method public internAnnotationElements(Ljava/util/Set;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;",
            ">;)",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;",
            ">;"
        }
    .end annotation

    .line 354
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;I)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p0

    .line 355
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    .line 354
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public internCallSite(Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSiteReference;
    .locals 0

    .line 206
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSitePool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSitePool;->internCallSite(Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object p0

    return-object p0
.end method

.method public internClassDef(Ljava/lang/String;ILjava/lang/String;Ljava/util/List;Ljava/lang/String;Ljava/util/Set;Ljava/lang/Iterable;Ljava/lang/Iterable;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;",
            ">;",
            "Ljava/lang/Iterable<",
            "+",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    if-nez v1, :cond_0

    .line 162
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_1

    .line 164
    :cond_0
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 165
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    .line 166
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 167
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 168
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 169
    invoke-interface {v3}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 171
    :cond_1
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    const/4 v2, 0x0

    if-eqz p7, :cond_4

    .line 180
    sget-object v3, Lcom/android/tools/smali/dexlib2/util/FieldUtil;->FIELD_IS_STATIC:Ljava/util/function/Predicate;

    .line 53
    invoke-interface/range {p7 .. p7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 58
    new-instance v5, Lcom/android/tools/smali/util/IteratorUtils$1;

    invoke-direct {v5, v4, v3}, Lcom/android/tools/smali/util/IteratorUtils$1;-><init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    .line 181
    invoke-static {v5}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/util/Iterator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 180
    invoke-static {v3}, Lcom/android/tools/smali/util/ArraySortedSet;->copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;

    move-result-object v3

    .line 183
    sget-object v4, Lcom/android/tools/smali/dexlib2/util/FieldUtil;->FIELD_IS_INSTANCE:Ljava/util/function/Predicate;

    .line 53
    invoke-interface/range {p7 .. p7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .line 58
    new-instance v6, Lcom/android/tools/smali/util/IteratorUtils$1;

    invoke-direct {v6, v5, v4}, Lcom/android/tools/smali/util/IteratorUtils$1;-><init>(Ljava/util/Iterator;Ljava/util/function/Predicate;)V

    .line 184
    invoke-static {v6}, Lcom/android/tools/smali/util/Hex;->toList(Ljava/util/Iterator;)Ljava/util/ArrayList;

    move-result-object v4

    .line 183
    invoke-static {v4}, Lcom/android/tools/smali/util/ArraySortedSet;->copyOf(Ljava/util/Collection;)Lcom/android/tools/smali/util/ArraySortedSet;

    move-result-object v4

    .line 187
    invoke-static {v3}, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;->getStaticInitializers(Ljava/util/SortedSet;)Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 189
    iget-object v2, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    check-cast v2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedArrayPool;

    invoke-virtual {v2, v5}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedArrayPool;->internArrayEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    move-result-object v2

    :cond_3
    move-object v15, v2

    move-object v12, v3

    move-object v13, v4

    goto :goto_2

    :cond_4
    move-object v12, v2

    move-object v13, v12

    move-object v15, v13

    .line 193
    :goto_2
    iget-object v2, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    check-cast v2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;

    new-instance v5, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;

    iget-object v3, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast v3, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    move-object/from16 v4, p1

    invoke-virtual {v3, v4}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v6

    iget-object v3, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast v3, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    move-object/from16 v4, p3

    .line 195
    invoke-virtual {v3, v4}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->internNullableType(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object v8

    iget-object v3, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    check-cast v3, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;

    .line 196
    invoke-virtual {v3, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;->internTypeList(Ljava/util/List;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;

    move-result-object v9

    iget-object v1, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;

    move-object/from16 v3, p5

    .line 197
    invoke-virtual {v1, v3}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;->internNullableString(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object v10

    iget-object v0, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    check-cast v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;

    move-object/from16 v1, p6

    .line 198
    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object v11

    move/from16 v7, p2

    move-object/from16 v14, p8

    invoke-direct/range {v5 .. v15}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;ILcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/SortedSet;Ljava/util/SortedSet;Ljava/lang/Iterable;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;)V

    .line 193
    invoke-virtual {v2, v5}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;->internClass(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;

    move-result-object v0

    return-object v0
.end method

.method public internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;
    .locals 2

    .line 371
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    if-eqz v0, :cond_7

    const/4 v1, 0x6

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    if-eq v0, v1, :cond_5

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3

    const/16 v1, 0x10

    if-eq v0, v1, :cond_2

    const/16 v1, 0x11

    if-eq v0, v1, :cond_1

    packed-switch v0, :pswitch_data_0

    .line 410
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string v0, "Unexpected encoded value type: %d"

    invoke-static {p1, v0, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    .line 377
    :pswitch_0
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 378
    sget-object p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;->TRUE_VALUE:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;

    return-object p0

    :cond_0
    sget-object p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;->FALSE_VALUE:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderBooleanEncodedValue;

    return-object p0

    .line 398
    :pswitch_1
    sget-object p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderNullEncodedValue;->INSTANCE:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderNullEncodedValue;

    return-object p0

    .line 373
    :pswitch_2
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internAnnotationEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;

    move-result-object p0

    return-object p0

    .line 375
    :pswitch_3
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internArrayEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    move-result-object p0

    return-object p0

    .line 386
    :pswitch_4
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internEnumEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;

    move-result-object p0

    return-object p0

    .line 396
    :pswitch_5
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;

    move-result-object p0

    return-object p0

    .line 388
    :pswitch_6
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internFieldEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;

    move-result-object p0

    return-object p0

    .line 404
    :pswitch_7
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internTypeEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;

    move-result-object p0

    return-object p0

    .line 402
    :pswitch_8
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internStringEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;

    move-result-object p0

    return-object p0

    .line 408
    :pswitch_9
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodHandleEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    move-result-object p0

    return-object p0

    .line 406
    :pswitch_a
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodTypeEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    move-result-object p0

    return-object p0

    .line 384
    :cond_1
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderDoubleEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderDoubleEncodedValue;-><init>(D)V

    return-object p0

    .line 390
    :cond_2
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFloatEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFloatEncodedValue;-><init>(F)V

    return-object p0

    .line 392
    :cond_3
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderIntEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderIntEncodedValue;-><init>(I)V

    return-object p0

    .line 382
    :cond_4
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderCharEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/CharEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderCharEncodedValue;-><init>(C)V

    return-object p0

    .line 400
    :cond_5
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderShortEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/ShortEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderShortEncodedValue;-><init>(S)V

    return-object p0

    .line 394
    :cond_6
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderLongEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderLongEncodedValue;-><init>(J)V

    return-object p0

    .line 380
    :cond_7
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderByteEncodedValue;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/ByteEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderByteEncodedValue;-><init>(B)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x15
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

.method public internField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/android/tools/smali/dexlib2/iface/value/EncodedValue;Ljava/util/Set;Ljava/util/Set;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/HiddenApiRestriction;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;"
        }
    .end annotation

    move-object v0, p0

    .line 127
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;

    iget-object v1, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;

    invoke-virtual {v1, p1, p2, p3}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;->internField(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p1

    .line 129
    invoke-virtual {v0, p5}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internNullableEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p3

    iget-object p2, v0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;

    .line 130
    invoke-virtual {p2, p6}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object p2

    move p5, p4

    move-object p4, p2

    move p2, p5

    move-object p5, p7

    invoke-direct/range {p0 .. p5}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;ILcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;)V

    return-object p0
.end method

.method public internFieldReference(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;
    .locals 0

    .line 236
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;->internField(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/util/Set;Ljava/util/Set;Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/MethodParameter;",
            ">;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;",
            "Ljava/util/Set<",
            "Lcom/android/tools/smali/dexlib2/HiddenApiRestriction;",
            ">;",
            "Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;",
            ")",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;"
        }
    .end annotation

    if-nez p3, :cond_0

    .line 143
    sget-object p3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 145
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;

    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;->internMethod(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object v1

    .line 146
    invoke-direct {p0, p3}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodParameters(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;

    .line 148
    invoke-virtual {p0, p6}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;->internAnnotationSet(Ljava/util/Set;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;

    move-result-object v4

    move v3, p5

    move-object v5, p7

    move-object v6, p8

    invoke-direct/range {v0 .. v6}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;-><init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;Ljava/util/List;ILcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;Ljava/util/Set;Lcom/android/tools/smali/dexlib2/iface/MethodImplementation;)V

    return-object v0
.end method

.method public internMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;
    .locals 0

    .line 210
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->internMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    return-object p0
.end method

.method public internMethodProtoReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;
    .locals 0

    .line 244
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;->internMethodProto(Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    return-object p0
.end method

.method public internMethodReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;
    .locals 0

    .line 240
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;->internMethod(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    return-object p0
.end method

.method public internNullableEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;
    .locals 0

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 367
    :cond_0
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    return-object p0
.end method

.method public internNullableStringReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    if-eqz p1, :cond_0

    .line 219
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public internNullableTypeReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    if-eqz p1, :cond_0

    .line 230
    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public internReference(Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;
    .locals 1

    .line 248
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    if-eqz v0, :cond_0

    .line 249
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internStringReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0

    .line 251
    :cond_0
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    if-eqz v0, :cond_1

    .line 252
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internTypeReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0

    .line 254
    :cond_1
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    if-eqz v0, :cond_2

    .line 255
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    move-result-object p0

    return-object p0

    .line 257
    :cond_2
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    if-eqz v0, :cond_3

    .line 258
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internFieldReference(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    return-object p0

    .line 260
    :cond_3
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    if-eqz v0, :cond_4

    .line 261
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodProtoReference(Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;

    move-result-object p0

    return-object p0

    .line 263
    :cond_4
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    if-eqz v0, :cond_5

    .line 264
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internCallSite(Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSiteReference;

    move-result-object p0

    return-object p0

    .line 266
    :cond_5
    instance-of v0, p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    if-eqz v0, :cond_6

    .line 267
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->internMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    move-result-object p0

    return-object p0

    .line 269
    :cond_6
    const-string p0, "Could not determine type of reference"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$1(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public internStringReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;
    .locals 0

    .line 214
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;->internString(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0
.end method

.method public internTypeReference(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;
    .locals 0

    .line 225
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;->internType(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0
.end method

.method public writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSiteReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotation;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSet;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeList;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderField;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethod;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypePool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderProtoPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderCallSitePool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedArrayPool;",
            ">.InternalEncodedValueWriter;",
            "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 290
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result p0

    if-eqz p0, :cond_6

    const/4 v0, 0x6

    if-eq p0, v0, :cond_5

    const/4 v0, 0x2

    if-eq p0, v0, :cond_4

    const/4 v0, 0x3

    if-eq p0, v0, :cond_3

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    const/16 v0, 0x10

    if-eq p0, v0, :cond_1

    const/16 v0, 0x11

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 348
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    const-string p2, "Unrecognized value type: %d"

    invoke-static {p1, p2, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 300
    :pswitch_0
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeBoolean(Z)V

    return-void

    .line 330
    :pswitch_1
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeNull()V

    return-void

    .line 292
    :pswitch_2
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;

    .line 293
    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;->typeReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    iget-object p2, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderAnnotationEncodedValue;->elements:Ljava/util/Set;

    invoke-virtual {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeAnnotation(Ljava/lang/Object;Ljava/util/Collection;)V

    return-void

    .line 296
    :pswitch_3
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;

    .line 297
    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderArrayEncodedValue;->elements:Ljava/util/List;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeArray(Ljava/util/Collection;)V

    return-void

    .line 312
    :pswitch_4
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;

    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEnumEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeEnum(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 327
    :pswitch_5
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;

    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodEncodedValue;->methodReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodReference;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeMethod(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 315
    :pswitch_6
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;

    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderFieldEncodedValue;->fieldReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderFieldReference;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeField(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 339
    :pswitch_7
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;

    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderTypeEncodedValue;->typeReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeType(Ljava/lang/Object;)V

    return-void

    .line 336
    :pswitch_8
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;

    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderStringEncodedValue;->stringReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeString(Ljava/lang/Object;)V

    return-void

    .line 345
    :pswitch_9
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;

    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodHandleEncodedValue;->methodHandleReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 342
    :pswitch_a
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;

    iget-object p0, p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderMethodTypeEncodedValue;->methodProtoReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodProtoReference;

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeMethodType(Ljava/lang/Object;)V

    return-void

    .line 309
    :cond_0
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeDouble(D)V

    return-void

    .line 318
    :cond_1
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeFloat(F)V

    return-void

    .line 321
    :cond_2
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeInt(I)V

    return-void

    .line 306
    :cond_3
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/CharEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeChar(C)V

    return-void

    .line 333
    :cond_4
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/ShortEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeShort(I)V

    return-void

    .line 324
    :cond_5
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeLong(J)V

    return-void

    .line 303
    :cond_6
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/ByteEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/ByteEncodedValue;->getValue()B

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeByte(B)V

    return-void

    :pswitch_data_0
    .packed-switch 0x15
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

.method public bridge synthetic writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    check-cast p2, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V

    return-void
.end method
