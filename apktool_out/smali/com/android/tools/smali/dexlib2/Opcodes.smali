.class public Lcom/android/tools/smali/dexlib2/Opcodes;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final api:I

.field public final artVersion:I

.field private final opcodeValues:Ljava/util/EnumMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumMap<",
            "Lcom/android/tools/smali/dexlib2/Opcode;",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation
.end field

.field private final opcodesByName:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/tools/smali/dexlib2/Opcode;",
            ">;"
        }
    .end annotation
.end field

.field private final opcodesByValue:[Lcom/android/tools/smali/dexlib2/Opcode;


# direct methods
.method private constructor <init>(II)V
    .locals 13

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x100

    .line 51
    new-array v0, v0, [Lcom/android/tools/smali/dexlib2/Opcode;

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodesByValue:[Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 85
    iput p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    .line 86
    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/VersionMap;->mapApiToArtVersion(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->artVersion:I

    goto :goto_0

    :cond_0
    if-ltz p2, :cond_1

    const/16 v0, 0x27

    if-ge p2, v0, :cond_1

    .line 88
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/VersionMap;->mapArtVersionToApi(I)I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    .line 89
    iput p2, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->artVersion:I

    goto :goto_0

    .line 91
    :cond_1
    iput p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    .line 92
    iput p2, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->artVersion:I

    .line 95
    :goto_0
    new-instance p1, Ljava/util/EnumMap;

    const-class p2, Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {p1, p2}, Ljava/util/EnumMap;-><init>(Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodeValues:Ljava/util/EnumMap;

    .line 96
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodesByName:Ljava/util/HashMap;

    .line 99
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/Opcodes;->isArt()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 100
    iget p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->artVersion:I

    goto :goto_1

    .line 102
    :cond_2
    iget p1, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->api:I

    .line 105
    :goto_1
    invoke-static {}, Lcom/android/tools/smali/dexlib2/Opcode;->values()[Lcom/android/tools/smali/dexlib2/Opcode;

    move-result-object p2

    array-length v0, p2

    const/4 v1, 0x0

    move v2, v1

    :goto_2
    if-ge v2, v0, :cond_d

    aget-object v3, p2, v2

    .line 108
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/Opcodes;->isArt()Z

    move-result v4

    if-eqz v4, :cond_3

    .line 109
    iget-object v4, v3, Lcom/android/tools/smali/dexlib2/Opcode;->artVersionToValueMap:Lcom/android/tools/smali/util/UnmodifiableRangeMap;

    goto :goto_3

    .line 111
    :cond_3
    iget-object v4, v3, Lcom/android/tools/smali/dexlib2/Opcode;->apiToValueMap:Lcom/android/tools/smali/util/UnmodifiableRangeMap;

    .line 114
    :goto_3
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 129
    iget-object v6, v4, Lcom/android/tools/smali/util/UnmodifiableRangeMap;->ranges:Ljava/util/List;

    .line 159
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    move v8, v1

    :goto_4
    const/4 v9, -0x1

    if-gt v8, v7, :cond_7

    add-int v10, v8, v7

    ushr-int/lit8 v10, v10, 0x1

    .line 163
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/android/tools/smali/util/Range;

    .line 164
    invoke-virtual {v11, v5}, Lcom/android/tools/smali/util/Range;->contains(Ljava/lang/Integer;)Z

    move-result v12

    if-eqz v12, :cond_4

    goto :goto_6

    .line 168
    :cond_4
    invoke-virtual {v11}, Lcom/android/tools/smali/util/Range;->hasLowerBound()Z

    move-result v12

    if-eqz v12, :cond_5

    .line 155
    iget-object v11, v11, Lcom/android/tools/smali/util/Range;->lowerBound:Ljava/lang/Comparable;

    .line 168
    invoke-virtual {v5, v11}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v11

    goto :goto_5

    .line 159
    :cond_5
    iget-object v11, v11, Lcom/android/tools/smali/util/Range;->upperBound:Ljava/lang/Comparable;

    .line 169
    invoke-virtual {v5, v11}, Ljava/lang/Integer;->compareTo(Ljava/lang/Object;)I

    move-result v11

    :goto_5
    if-lez v11, :cond_6

    add-int/lit8 v8, v10, 0x1

    goto :goto_4

    :cond_6
    if-gez v11, :cond_8

    add-int/lit8 v10, v10, -0x1

    move v7, v10

    goto :goto_4

    :cond_7
    move v10, v9

    :cond_8
    :goto_6
    const/4 v7, 0x0

    if-ne v10, v9, :cond_9

    goto :goto_7

    .line 137
    :cond_9
    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/tools/smali/util/Range;

    .line 138
    invoke-virtual {v6, v5}, Lcom/android/tools/smali/util/Range;->contains(Ljava/lang/Integer;)Z

    move-result v5

    if-eqz v5, :cond_a

    iget-object v4, v4, Lcom/android/tools/smali/util/UnmodifiableRangeMap;->values:Ljava/util/List;

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    .line 114
    :cond_a
    :goto_7
    check-cast v7, Ljava/lang/Short;

    if-eqz v7, :cond_c

    .line 116
    iget-object v4, v3, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    iget-boolean v4, v4, Lcom/android/tools/smali/dexlib2/Format;->isPayloadFormat:Z

    if-nez v4, :cond_b

    .line 117
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodesByValue:[Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-virtual {v7}, Ljava/lang/Short;->shortValue()S

    move-result v5

    aput-object v3, v4, v5

    .line 119
    :cond_b
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodeValues:Ljava/util/EnumMap;

    invoke-virtual {v4, v3, v7}, Ljava/util/EnumMap;->put(Ljava/lang/Enum;Ljava/lang/Object;)Ljava/lang/Object;

    .line 120
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodesByName:Ljava/util/HashMap;

    iget-object v5, v3, Lcom/android/tools/smali/dexlib2/Opcode;->name:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_2

    :cond_d
    return-void
.end method

.method public static forApi(I)Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 2

    .line 57
    new-instance v0, Lcom/android/tools/smali/dexlib2/Opcodes;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1}, Lcom/android/tools/smali/dexlib2/Opcodes;-><init>(II)V

    return-object v0
.end method

.method public static forArtVersion(I)Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 2

    .line 62
    new-instance v0, Lcom/android/tools/smali/dexlib2/Opcodes;

    const/4 v1, -0x1

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/Opcodes;-><init>(II)V

    return-object v0
.end method

.method public static forDexVersion(I)Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 2

    .line 67
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/VersionMap;->mapDexVersionToApi(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 71
    new-instance p0, Lcom/android/tools/smali/dexlib2/Opcodes;

    invoke-direct {p0, v0, v1}, Lcom/android/tools/smali/dexlib2/Opcodes;-><init>(II)V

    return-object p0

    .line 69
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Unsupported dex version "

    .line 0
    invoke-static {v1, p0}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 69
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getDefault()Lcom/android/tools/smali/dexlib2/Opcodes;
    .locals 1

    const/16 v0, 0x14

    .line 80
    invoke-static {v0}, Lcom/android/tools/smali/dexlib2/Opcodes;->forApi(I)Lcom/android/tools/smali/dexlib2/Opcodes;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getOpcodeByName(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/Opcode;
    .locals 0

    .line 127
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodesByName:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/Opcode;

    return-object p0
.end method

.method public getOpcodeByValue(I)Lcom/android/tools/smali/dexlib2/Opcode;
    .locals 1

    const/16 v0, 0x100

    if-eq p1, v0, :cond_3

    const/16 v0, 0x200

    if-eq p1, v0, :cond_2

    const/16 v0, 0x300

    if-eq p1, v0, :cond_1

    if-ltz p1, :cond_0

    .line 140
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodesByValue:[Lcom/android/tools/smali/dexlib2/Opcode;

    array-length v0, p0

    if-ge p1, v0, :cond_0

    .line 141
    aget-object p0, p0, p1

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0

    .line 138
    :cond_1
    sget-object p0, Lcom/android/tools/smali/dexlib2/Opcode;->ARRAY_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    return-object p0

    .line 136
    :cond_2
    sget-object p0, Lcom/android/tools/smali/dexlib2/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    return-object p0

    .line 134
    :cond_3
    sget-object p0, Lcom/android/tools/smali/dexlib2/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    return-object p0
.end method

.method public getOpcodeValue(Lcom/android/tools/smali/dexlib2/Opcode;)Ljava/lang/Short;
    .locals 0

    .line 149
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->opcodeValues:Ljava/util/EnumMap;

    invoke-virtual {p0, p1}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Short;

    return-object p0
.end method

.method public isArt()Z
    .locals 1

    .line 153
    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcodes;->artVersion:I

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method
