.class public Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;
.super Lcom/android/tools/smali/dexlib2/writer/DexWriter;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/writer/pool/DexPool$DexPoolSectionProvider;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
        "Ljava/lang/CharSequence;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;",
        "Ljava/lang/CharSequence;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;",
        "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
        "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
        "Ljava/util/Set<",
        "+",
        "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
        ">;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key<",
        "+",
        "Ljava/util/Collection<",
        "+",
        "Ljava/lang/CharSequence;",
        ">;>;",
        "Lcom/android/tools/smali/dexlib2/iface/Field;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
        "Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;",
        "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
        "Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/ProtoPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/MethodPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/CallSitePool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/MethodHandlePool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/AnnotationPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/AnnotationSetPool;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/EncodedArrayPool;",
        ">;"
    }
.end annotation


# instance fields
.field private final sections:[Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lcom/android/tools/smali/dexlib2/writer/pool/BasePool<",
            "**>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V
    .locals 12

    .line 100
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V

    .line 83
    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    move-object v0, p1

    check-cast v0, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    move-object v1, p1

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    move-object v2, p1

    check-cast v2, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    move-object v3, p1

    check-cast v3, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    move-object v4, p1

    check-cast v4, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    move-object v5, p1

    check-cast v5, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->callSiteSection:Lcom/android/tools/smali/dexlib2/writer/CallSiteSection;

    move-object v6, p1

    check-cast v6, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    move-object v7, p1

    check-cast v7, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeListSection:Lcom/android/tools/smali/dexlib2/writer/TypeListSection;

    move-object v8, p1

    check-cast v8, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSection;

    move-object v9, p1

    check-cast v9, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->annotationSetSection:Lcom/android/tools/smali/dexlib2/writer/AnnotationSetSection;

    move-object v10, p1

    check-cast v10, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    iget-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->encodedArraySection:Lcom/android/tools/smali/dexlib2/writer/EncodedArraySection;

    move-object v11, p1

    check-cast v11, Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    filled-new-array/range {v0 .. v11}, [Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->sections:[Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    return-void
.end method

.method public static writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;Lcom/android/tools/smali/dexlib2/iface/DexFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/DexFile;->getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V

    .line 110
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 111
    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->internClass(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)V

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V

    return-void
.end method

.method public static writeTo(Ljava/lang/String;Lcom/android/tools/smali/dexlib2/iface/DexFile;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/DexFile;->getOpcodes()Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;-><init>(Lcom/android/tools/smali/dexlib2/Opcodes;)V

    .line 118
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/DexFile;->getClasses()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    .line 119
    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->internClass(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)V

    goto :goto_0

    .line 121
    :cond_0
    new-instance p1, Lcom/android/tools/smali/dexlib2/writer/io/FileDataStore;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v1}, Lcom/android/tools/smali/dexlib2/writer/io/FileDataStore;-><init>(Ljava/io/File;)V

    invoke-virtual {v0, p1}, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->writeTo(Lcom/android/tools/smali/dexlib2/writer/io/DexDataStore;)V

    return-void
.end method


# virtual methods
.method public getSectionProvider()Lcom/android/tools/smali/dexlib2/writer/DexWriter$SectionProvider;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
            "Ljava/lang/CharSequence;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;",
            "Ljava/lang/CharSequence;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key<",
            "+",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;>;",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            "Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            "Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/ProtoPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/MethodPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/CallSitePool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/MethodHandlePool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/AnnotationPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/AnnotationSetPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/EncodedArrayPool;",
            ">.SectionProvider;"
        }
    .end annotation

    .line 104
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool$DexPoolSectionProvider;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool$DexPoolSectionProvider;-><init>(Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;)V

    return-object v0
.end method

.method public internClass(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)V
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->classSection:Lcom/android/tools/smali/dexlib2/writer/ClassSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;->intern(Lcom/android/tools/smali/dexlib2/iface/ClassDef;)V

    return-void
.end method

.method public internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)V
    .locals 3

    .line 219
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;->getValueType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    .line 221
    :pswitch_0
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;

    .line 222
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast v0, Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;->intern(Ljava/lang/CharSequence;)V

    .line 223
    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    .line 224
    iget-object v1, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast v1, Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;

    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;->intern(Ljava/lang/CharSequence;)V

    .line 225
    invoke-interface {v0}, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;->getValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)V

    goto :goto_0

    .line 229
    :pswitch_1
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    .line 230
    invoke-virtual {p0, v0}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->internEncodedValue(Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)V

    goto :goto_1

    :cond_0
    :goto_2
    return-void

    .line 240
    :pswitch_2
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;->intern(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 246
    :pswitch_3
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodSection:Lcom/android/tools/smali/dexlib2/writer/MethodSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/MethodPool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/MethodPool;->intern(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 243
    :pswitch_4
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->fieldSection:Lcom/android/tools/smali/dexlib2/writer/FieldSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;->intern(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 237
    :pswitch_5
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->typeSection:Lcom/android/tools/smali/dexlib2/writer/TypeSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;->intern(Ljava/lang/CharSequence;)V

    return-void

    .line 234
    :pswitch_6
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->stringSection:Lcom/android/tools/smali/dexlib2/writer/StringSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;->intern(Ljava/lang/CharSequence;)V

    return-void

    .line 249
    :pswitch_7
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->methodHandleSection:Lcom/android/tools/smali/dexlib2/writer/MethodHandleSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/MethodHandlePool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/MethodHandlePool;->intern(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 252
    :pswitch_8
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/DexWriter;->protoSection:Lcom/android/tools/smali/dexlib2/writer/ProtoSection;

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/pool/ProtoPool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p1}, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/ProtoPool;->intern(Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x15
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

.method public mark()V
    .locals 3

    .line 138
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->sections:[Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    .line 139
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/pool/Markable;->mark()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public reset()V
    .locals 3

    .line 149
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->sections:[Lcom/android/tools/smali/dexlib2/writer/pool/BasePool;

    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p0, v1

    .line 150
    invoke-interface {v2}, Lcom/android/tools/smali/dexlib2/writer/pool/Markable;->reset()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/writer/DexWriter<",
            "Ljava/lang/CharSequence;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;",
            "Ljava/lang/CharSequence;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolClassDef;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;",
            "Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            "Ljava/util/Set<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Annotation;",
            ">;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool$Key<",
            "+",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;>;",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
            "Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            "Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/StringPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypePool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/ProtoPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/FieldPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/MethodPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/ClassPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/CallSitePool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/MethodHandlePool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/TypeListPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/AnnotationPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/AnnotationSetPool;",
            "Lcom/android/tools/smali/dexlib2/writer/pool/EncodedArrayPool;",
            ">.InternalEncodedValueWriter;",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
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

    .line 214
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

    .line 166
    :pswitch_0
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/BooleanEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/BooleanEncodedValue;->getValue()Z

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeBoolean(Z)V

    return-void

    .line 196
    :pswitch_1
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeNull()V

    return-void

    .line 158
    :pswitch_2
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;

    .line 159
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getType()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/AnnotationEncodedValue;->getElements()Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeAnnotation(Ljava/lang/Object;Ljava/util/Collection;)V

    return-void

    .line 162
    :pswitch_3
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;

    .line 163
    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;->getValue()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeArray(Ljava/util/Collection;)V

    return-void

    .line 178
    :pswitch_4
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/EnumEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeEnum(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 193
    :pswitch_5
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/MethodEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeMethod(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V

    return-void

    .line 181
    :pswitch_6
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeField(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)V

    return-void

    .line 205
    :pswitch_7
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/TypeEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeType(Ljava/lang/Object;)V

    return-void

    .line 202
    :pswitch_8
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/StringEncodedValue;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeString(Ljava/lang/Object;)V

    return-void

    .line 211
    :pswitch_9
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/MethodHandleEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeMethodHandle(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)V

    return-void

    .line 208
    :pswitch_a
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/MethodTypeEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeMethodType(Ljava/lang/Object;)V

    return-void

    .line 175
    :cond_0
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/DoubleEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/DoubleEncodedValue;->getValue()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeDouble(D)V

    return-void

    .line 184
    :cond_1
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/FloatEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/FloatEncodedValue;->getValue()F

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeFloat(F)V

    return-void

    .line 187
    :cond_2
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/IntEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/IntEncodedValue;->getValue()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeInt(I)V

    return-void

    .line 172
    :cond_3
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/CharEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/CharEncodedValue;->getValue()C

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeChar(C)V

    return-void

    .line 199
    :cond_4
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/ShortEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/ShortEncodedValue;->getValue()S

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeShort(I)V

    return-void

    .line 190
    :cond_5
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/LongEncodedValue;

    invoke-interface {p2}, Lcom/android/tools/smali/dexlib2/iface/value/LongEncodedValue;->getValue()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/tools/smali/dexlib2/writer/EncodedValueWriter;->writeLong(J)V

    return-void

    .line 169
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

    .line 76
    check-cast p2, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/pool/DexPool;->writeEncodedValue(Lcom/android/tools/smali/dexlib2/writer/DexWriter$InternalEncodedValueWriter;Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)V

    return-void
.end method
