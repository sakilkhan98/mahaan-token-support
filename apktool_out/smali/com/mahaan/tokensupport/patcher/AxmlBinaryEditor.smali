.class public final Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;,
        Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;,
        Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;,
        Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;
    }
.end annotation


# static fields
.field private static final ATTR_AUTHORITIES:I = 0x1010018

.field private static final ATTR_AUTO_VERIFY:I = 0x10104ee

.field private static final ATTR_EXTRACT_NATIVE_LIBS:I = 0x10104ea

.field private static final ATTR_HARDWARE_ACCELERATED:I = 0x10102d3

.field private static final ATTR_HOST:I = 0x1010028

.field private static final ATTR_ICON:I = 0x1010002

.field private static final ATTR_LABEL:I = 0x1010001

.field private static final ATTR_LARGE_HEAP:I = 0x101035a

.field private static final ATTR_MIN_SDK:I = 0x101020c

.field private static final ATTR_NAME:I = 0x1010003

.field private static final ATTR_PERMISSION:I = 0x1010006

.field private static final ATTR_READ_PERMISSION:I = 0x1010007

.field private static final ATTR_RESIZEABLE_ACTIVITY:I = 0x10104f6

.field private static final ATTR_ROUND_ICON:I = 0x101052c

.field private static final ATTR_SHARED_USER_ID:I = 0x101000b

.field private static final ATTR_TARGET_ACTIVITY:I = 0x1010202

.field private static final ATTR_TARGET_SDK:I = 0x1010270

.field private static final ATTR_VERSION_CODE:I = 0x101021b

.field private static final ATTR_VERSION_NAME:I = 0x101021c

.field private static final ATTR_WRITE_PERMISSION:I = 0x1010008

.field private static final RES_STRING_POOL_TYPE:I = 0x1

.field private static final RES_XML_END_ELEMENT_TYPE:I = 0x103

.field private static final RES_XML_END_NAMESPACE_TYPE:I = 0x101

.field private static final RES_XML_RESOURCE_MAP_TYPE:I = 0x180

.field private static final RES_XML_START_ELEMENT_TYPE:I = 0x102

.field private static final RES_XML_START_NAMESPACE_TYPE:I = 0x100

.field private static final RES_XML_TYPE:I = 0x3

.field private static final TYPE_INT_BOOLEAN:I = 0x12

.field private static final TYPE_INT_DEC:I = 0x10

.field private static final TYPE_STRING:I = 0x3

.field private static final UTF8_FLAG:I = 0x100


# instance fields
.field private final chunks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;",
            ">;"
        }
    .end annotation
.end field

.field private rawStyles:[B

.field private resourceIds:[I

.field private stringFlags:I

.field private final strings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private styleCount:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    const/4 v0, 0x0

    .line 84
    new-array v1, v0, [B

    iput-object v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    .line 85
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    return-void
.end method

.method private applyOptions(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    .line 206
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v7, "package"

    const-string v8, "manifest"

    const/16 v9, 0x102

    const-string v3, ""

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 207
    iget v4, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    if-ne v4, v9, :cond_0

    iget v4, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 208
    iget-object v1, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 209
    invoke-direct {v0, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 210
    iget v1, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    :cond_2
    move-object v2, v3

    .line 217
    iget-object v1, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newPackageName:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 218
    iget-object v1, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newPackageName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    goto :goto_0

    :cond_3
    move-object v3, v2

    .line 219
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const/4 v12, 0x1

    goto :goto_1

    :cond_4
    const/4 v12, 0x0

    .line 221
    :goto_1
    invoke-direct {v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->findAndroidNamespace()Ljava/lang/String;

    move-result-object v1

    .line 222
    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v13

    .line 226
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    .line 227
    iget-object v1, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->extraCollisionPrefixes:Ljava/util/Set;

    if-eqz v1, :cond_5

    .line 228
    invoke-interface {v4, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 230
    :cond_5
    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    .line 231
    const-string v14, "authorities"

    const-string v1, "provider"

    const/16 v16, 0x1

    const-string v10, "name"

    const-string v15, "permission"

    if-eqz v12, :cond_e

    iget-boolean v11, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->rewriteAllOwnedAuthorities:Z

    if-eqz v11, :cond_e

    .line 232
    iget-object v11, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_e

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v21, v11

    move-object/from16 v11, v20

    check-cast v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    move/from16 v20, v12

    .line 233
    iget v12, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    if-eq v12, v9, :cond_6

    move/from16 v12, v20

    move-object/from16 v11, v21

    goto :goto_2

    .line 234
    :cond_6
    iget v12, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v12

    .line 235
    invoke-virtual {v15, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_a

    .line 236
    iget-object v11, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 237
    iget v9, v12, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v9

    move-object/from16 v23, v11

    const v11, 0x1010003

    if-eq v9, v11, :cond_7

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    .line 238
    :cond_7
    iget v9, v12, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v9

    .line 239
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8

    const-string v11, "android."

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_8

    const-string v11, "com.android."

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_8

    .line 240
    invoke-interface {v5, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_8
    move-object/from16 v11, v23

    const/16 v9, 0x102

    goto :goto_3

    :cond_9
    move-object/from16 v23, v1

    move-object/from16 v24, v5

    const/4 v9, 0x0

    goto/16 :goto_8

    .line 244
    :cond_a
    invoke-virtual {v1, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    .line 245
    iget-object v9, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 246
    iget v12, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v12

    move-object/from16 v23, v1

    const v1, 0x1010018

    if-eq v12, v1, :cond_c

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_5

    :cond_b
    move-object/from16 v24, v5

    move-object/from16 v26, v9

    const/4 v9, 0x0

    goto :goto_7

    :cond_c
    :goto_5
    iget v1, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v1, v1, 0x18

    const/4 v12, 0x3

    if-ne v1, v12, :cond_b

    .line 248
    iget v1, v11, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v1

    const-string v11, ";"

    invoke-virtual {v1, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v11, v1

    const/4 v12, 0x0

    :goto_6
    if-ge v12, v11, :cond_b

    aget-object v24, v1, v12

    move-object/from16 v25, v1

    .line 249
    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v24, v5

    const/16 v5, 0x2e

    .line 250
    invoke-virtual {v1, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    move-object/from16 v26, v9

    const/4 v9, 0x0

    if-lez v5, :cond_d

    .line 252
    invoke-virtual {v1, v9, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 253
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    .line 254
    invoke-interface {v4, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_d
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, v24

    move-object/from16 v1, v25

    move-object/from16 v9, v26

    goto :goto_6

    :goto_7
    move-object/from16 v1, v23

    move-object/from16 v5, v24

    move-object/from16 v9, v26

    goto :goto_4

    :goto_8
    move/from16 v12, v20

    move-object/from16 v11, v21

    move-object/from16 v1, v23

    move-object/from16 v5, v24

    const/16 v9, 0x102

    goto/16 :goto_2

    :cond_e
    move-object/from16 v23, v1

    move-object/from16 v24, v5

    move/from16 v20, v12

    const/4 v9, 0x0

    move v12, v9

    move/from16 v17, v12

    const/16 v21, -0x1

    .line 267
    :goto_9
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v5, "android.permission.QUERY_ALL_PACKAGES"

    const-string v9, "uses-permission"

    if-ge v12, v1, :cond_3d

    .line 268
    iget-object v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 269
    iget v11, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    move-object/from16 v27, v4

    const/16 v4, 0x102

    if-eq v11, v4, :cond_f

    move-object/from16 v29, v7

    move-object/from16 v28, v8

    goto/16 :goto_c

    .line 270
    :cond_f
    iget v4, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-direct {v0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v11

    .line 272
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 274
    iget-object v4, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_a
    if-ltz v4, :cond_17

    .line 275
    iget-object v5, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 276
    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v9

    .line 277
    iget v11, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v11

    move-object/from16 v28, v8

    if-eqz v20, :cond_11

    const v8, 0x101000b

    if-eq v11, v8, :cond_10

    .line 278
    const-string v8, "sharedUserId"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    .line 279
    :cond_10
    invoke-static {v1, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->removeAttrAt(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;I)V

    goto :goto_b

    :cond_11
    if-eqz v20, :cond_12

    .line 280
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    .line 281
    invoke-direct {v0, v5, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_b

    .line 282
    :cond_12
    iget-object v8, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionName:Ljava/lang/String;

    if-eqz v8, :cond_14

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_14

    const v8, 0x101021c

    if-eq v11, v8, :cond_13

    const-string v8, "versionName"

    .line 283
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_14

    .line 284
    :cond_13
    iget-object v8, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionName:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v5, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_b

    .line 285
    :cond_14
    iget-object v8, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionCode:Ljava/lang/Integer;

    if-eqz v8, :cond_16

    const v8, 0x101021b

    if-eq v11, v8, :cond_15

    const-string v8, "versionCode"

    .line 286
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_16

    :cond_15
    const v8, 0x10000008

    .line 287
    iput v8, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    const/4 v8, -0x1

    .line 288
    iput v8, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    .line 289
    iget-object v8, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newVersionCode:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iput v8, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    :cond_16
    :goto_b
    add-int/lit8 v4, v4, -0x1

    move-object/from16 v8, v28

    goto :goto_a

    :cond_17
    move-object/from16 v28, v8

    move-object/from16 v29, v7

    move/from16 v21, v12

    :goto_c
    move-object/from16 v4, v27

    :goto_d
    const v19, 0x1010018

    goto/16 :goto_1d

    :cond_18
    move-object/from16 v28, v8

    .line 292
    const-string v4, "application"

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1e

    if-eqz v20, :cond_19

    .line 294
    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->expandRelativeComponentName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;)V

    move-object/from16 v8, v23

    move-object/from16 v5, v24

    move-object/from16 v4, v27

    .line 295
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rewritePermissionAttributes(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    :goto_e
    move-object v9, v2

    move-object/from16 v23, v3

    goto :goto_f

    :cond_19
    move-object/from16 v8, v23

    goto :goto_e

    .line 297
    :goto_f
    iget-object v0, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newAppName:Ljava/lang/String;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 298
    iget-object v0, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newAppName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const v3, 0x1010001

    const-string v4, "label"

    move-object/from16 v0, p0

    move v2, v13

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setOrAddAttrString(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_10

    :cond_1a
    move v2, v13

    .line 300
    :goto_10
    iget-boolean v0, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceLargeHeapAndAccel:Z

    if-eqz v0, :cond_1b

    .line 301
    const-string v4, "largeHeap"

    const/4 v5, 0x1

    const v3, 0x101035a

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setOrAddAttrBool(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Z)V

    .line 302
    const-string v4, "hardwareAccelerated"

    const v3, 0x10102d3

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setOrAddAttrBool(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Z)V

    .line 304
    :cond_1b
    iget-boolean v0, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->enableSplitScreen:Z

    if-eqz v0, :cond_1c

    .line 305
    const-string v4, "resizeableActivity"

    const/4 v5, 0x1

    const v3, 0x10104f6

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setOrAddAttrBool(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Z)V

    .line 307
    :cond_1c
    const-string v4, "extractNativeLibs"

    iget-boolean v5, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->forceExtractNativeLibs:Z

    const v3, 0x10104ea

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setOrAddAttrBool(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Z)V

    move v13, v2

    move-object/from16 v29, v7

    move-object v2, v9

    :cond_1d
    move-object/from16 v3, v23

    move-object/from16 v4, v27

    const v19, 0x1010018

    :goto_11
    move-object/from16 v23, v8

    goto/16 :goto_1d

    :cond_1e
    move-object/from16 v8, v23

    move-object/from16 v23, v3

    .line 309
    const-string v3, "activity"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    move-object/from16 v29, v7

    const-string v7, "activity-alias"

    if-nez v4, :cond_1f

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "service"

    .line 310
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    const-string v4, "receiver"

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    :cond_1f
    move-object v4, v8

    move-object v8, v3

    move-object/from16 v3, v23

    move-object/from16 v23, v4

    move-object/from16 v5, v24

    move-object/from16 v4, v27

    const v19, 0x1010018

    goto/16 :goto_1b

    .line 327
    :cond_20
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    if-eqz v20, :cond_1d

    .line 329
    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->expandRelativeComponentName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;)V

    move-object/from16 v3, v23

    move-object/from16 v5, v24

    move-object/from16 v4, v27

    .line 330
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rewritePermissionAttributes(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    .line 331
    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_21
    :goto_12
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_23

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 332
    iget v7, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v7

    const v9, 0x1010018

    if-eq v7, v9, :cond_22

    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v14, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_21

    .line 333
    :cond_22
    iget v7, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v7, v7, 0x18

    const/4 v11, 0x3

    if-ne v7, v11, :cond_21

    .line 334
    iget v7, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v7

    .line 335
    iget-boolean v11, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->rewriteAllOwnedAuthorities:Z

    invoke-static {v7, v2, v3, v4, v11}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->replaceAuthorities(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Z)Ljava/lang/String;

    move-result-object v11

    .line 337
    invoke-virtual {v11, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_21

    .line 338
    invoke-direct {v0, v5, v11}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_12

    :cond_23
    move-object/from16 v23, v8

    goto/16 :goto_d

    :cond_24
    move-object/from16 v3, v23

    move-object/from16 v4, v27

    const v19, 0x1010018

    .line 344
    const-string v7, "path-permission"

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_26

    if-eqz v20, :cond_25

    move-object/from16 v5, v24

    .line 346
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rewritePermissionAttributes(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    :cond_25
    move-object v1, v3

    goto/16 :goto_11

    :cond_26
    move-object v7, v1

    move-object v1, v3

    move-object/from16 v3, v24

    .line 348
    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v23

    if-nez v23, :cond_27

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_28

    :cond_27
    move-object/from16 v23, v8

    goto/16 :goto_15

    .line 364
    :cond_28
    const-string v5, "intent-filter"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2c

    iget-boolean v5, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->stripDeepLinkVerify:Z

    if-eqz v5, :cond_2c

    .line 365
    iget-object v5, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    :goto_13
    if-ltz v5, :cond_2b

    .line 366
    iget-object v9, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 367
    iget v11, v9, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v11}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v11

    move-object/from16 v23, v8

    const v8, 0x10104ee

    if-eq v11, v8, :cond_29

    const-string v8, "autoVerify"

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2a

    .line 368
    :cond_29
    invoke-static {v7, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->removeAttrAt(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;I)V

    :cond_2a
    add-int/lit8 v5, v5, -0x1

    move-object/from16 v8, v23

    goto :goto_13

    :cond_2b
    move-object/from16 v23, v8

    goto/16 :goto_1a

    :cond_2c
    move-object/from16 v23, v8

    .line 371
    const-string v5, "data"

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    .line 372
    iget-object v5, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2d
    :goto_14
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_37

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 373
    iget v8, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v8

    const v9, 0x1010028

    if-eq v8, v9, :cond_2e

    const-string v8, "host"

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2d

    .line 374
    :cond_2e
    iget v8, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v8, v8, 0x18

    const/4 v9, 0x3

    if-ne v8, v9, :cond_2d

    .line 375
    iget v8, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v20, :cond_2f

    .line 376
    const-string v11, "cct."

    invoke-virtual {v11, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2f

    .line 0
    invoke-static {v11, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 377
    invoke-direct {v0, v7, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_14

    :cond_2f
    if-eqz v20, :cond_30

    .line 378
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_30

    .line 379
    invoke-direct {v0, v7, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_14

    .line 380
    :cond_30
    iget-boolean v9, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->stripDeepLinkVerify:Z

    if-eqz v9, :cond_2d

    .line 381
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 382
    const-string v9, "sharechat.com"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_31

    const-string v9, "mojapp.in"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_2d

    .line 383
    :cond_31
    const-string v8, "isolated."

    .line 0
    invoke-static {v8, v1}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 383
    invoke-direct {v0, v7, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_14

    .line 349
    :goto_15
    iget-object v7, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_16
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_37

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 350
    iget v9, v8, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v9

    move-object/from16 v24, v7

    const v7, 0x1010003

    if-eq v9, v7, :cond_32

    invoke-direct {v0, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    .line 351
    :cond_32
    iget v7, v8, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v7

    .line 352
    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_33

    move/from16 v17, v16

    goto :goto_19

    :cond_33
    if-eqz v20, :cond_36

    .line 357
    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_35

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_34

    goto :goto_17

    :cond_34
    const/4 v9, 0x0

    goto :goto_18

    :cond_35
    :goto_17
    move/from16 v9, v16

    .line 355
    :goto_18
    invoke-static {v7, v2, v1, v4, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rewritePermissionName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Z)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_36

    .line 358
    invoke-virtual {v9, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_36

    .line 359
    invoke-direct {v0, v8, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    :cond_36
    :goto_19
    move-object/from16 v7, v24

    goto :goto_16

    :cond_37
    :goto_1a
    move-object/from16 v24, v3

    move-object v3, v1

    goto :goto_1d

    :goto_1b
    if-eqz v20, :cond_39

    .line 312
    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->expandRelativeComponentName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;)V

    .line 313
    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_38

    .line 314
    invoke-direct {v0, v1, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->expandRelativeTargetActivity(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;)V

    .line 316
    :cond_38
    invoke-direct/range {v0 .. v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rewritePermissionAttributes(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V

    :cond_39
    move-object/from16 v24, v5

    .line 318
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3a

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3c

    :cond_3a
    iget-object v5, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newAppName:Ljava/lang/String;

    if-eqz v5, :cond_3c

    .line 319
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3c

    .line 320
    invoke-direct {v0, v12}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->isMainLauncherActivity(I)Z

    move-result v5

    if-eqz v5, :cond_3c

    .line 321
    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3b
    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 322
    iget v7, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {v0, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v7

    const v8, 0x1010001

    if-ne v7, v8, :cond_3b

    .line 323
    iget-object v7, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->newAppName:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v5, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_1c

    :cond_3c
    :goto_1d
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v8, v28

    move-object/from16 v7, v29

    const/4 v9, 0x0

    goto/16 :goto_9

    .line 392
    :cond_3d
    iget-boolean v1, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;->injectQueryAllPackages:Z

    if-eqz v1, :cond_3e

    if-nez v17, :cond_3e

    if-ltz v21, :cond_3e

    const v7, 0x1010003

    .line 393
    invoke-direct {v0, v10, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->ensureAttrNameIndex(Ljava/lang/String;I)I

    move-result v1

    .line 394
    invoke-direct {v0, v9}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->getOrAddString(Ljava/lang/String;)I

    move-result v2

    .line 395
    invoke-direct {v0, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->getOrAddString(Ljava/lang/String;)I

    move-result v3

    .line 397
    new-instance v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    const/16 v6, 0x102

    .line 398
    iput v6, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    const/16 v6, 0x10

    .line 399
    iput v6, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->headerSize:I

    move/from16 v7, v16

    .line 400
    iput v7, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    const/4 v8, -0x1

    .line 401
    iput v8, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    .line 402
    iput v8, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    .line 403
    iput v2, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    const/16 v7, 0x14

    .line 404
    iput v7, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrStart:I

    .line 405
    iput v7, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrSize:I

    .line 406
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    .line 407
    new-instance v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    invoke-direct {v7, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    .line 408
    iput v13, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    .line 409
    iput v1, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    .line 410
    iput v3, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    const v1, 0x3000008

    .line 411
    iput v1, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    .line 412
    iput v3, v7, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    .line 413
    iget-object v1, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 415
    new-instance v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    invoke-direct {v1, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    const/16 v3, 0x103

    .line 416
    iput v3, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    .line 417
    iput v6, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->headerSize:I

    const/4 v7, 0x1

    .line 418
    iput v7, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    const/4 v8, -0x1

    .line 419
    iput v8, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    .line 420
    iput v8, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    .line 421
    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    .line 423
    iget-object v2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    add-int/lit8 v3, v21, 0x1

    invoke-interface {v2, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 424
    iget-object v0, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v0, v3, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_3e
    return-void
.end method

.method private attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;
    .locals 0

    .line 695
    iget p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private ensureAttrNameIndex(Ljava/lang/String;I)I
    .locals 3

    .line 624
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->findAttrNameIndex(I)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    .line 626
    :cond_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    array-length v1, v0

    add-int/lit8 v2, v1, 0x1

    .line 627
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    .line 628
    aput p2, v0, v1

    .line 629
    iput-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    .line 630
    iget-object p2, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {p2, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 631
    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->shiftStringIndices(I)V

    return v1
.end method

.method private expandRelativeAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;ILjava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 505
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 506
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v1

    if-eq v1, p2, :cond_1

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 507
    :cond_1
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v1, v1, 0x18

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 508
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v1

    .line 509
    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 510
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_0

    .line 511
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 512
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private expandRelativeComponentName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;)V
    .locals 2

    const v0, 0x1010003

    .line 497
    const-string v1, "name"

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->expandRelativeAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private expandRelativeTargetActivity(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;)V
    .locals 2

    const v0, 0x1010202

    .line 501
    const-string v1, "targetActivity"

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->expandRelativeAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private findAndroidNamespace()Ljava/lang/String;
    .locals 4

    .line 557
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 558
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    const/16 v3, 0x100

    if-ne v2, v3, :cond_0

    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->prefix:I

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "android"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 559
    iget v0, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->uri:I

    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 562
    :cond_1
    const-string p0, "http://schemas.android.com/apk/res/android"

    return-object p0
.end method

.method private findAttrNameIndex(I)I
    .locals 3

    const/4 v0, 0x0

    .line 675
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 676
    aget v1, v1, v0

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private getOrAddString(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 682
    :goto_0
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 685
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    if-ge v0, v1, :cond_1

    .line 683
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 685
    :cond_1
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 686
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method private insertAttrSorted(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)V
    .locals 5

    .line 607
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    .line 608
    iget v1, p2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v1

    .line 609
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    .line 610
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 611
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    iget v4, v4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    if-eqz v4, :cond_1

    if-eqz v1, :cond_0

    .line 612
    invoke-static {v1, v4}, Ljava/lang/Integer;->compareUnsigned(II)I

    move-result v4

    if-gez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    move v2, v3

    .line 617
    :cond_2
    invoke-interface {v0, v2, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 618
    iget p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    if-le p0, v2, :cond_3

    add-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    .line 619
    :cond_3
    iget p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    if-le p0, v2, :cond_4

    add-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    .line 620
    :cond_4
    iget p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    if-le p0, v2, :cond_5

    add-int/lit8 p0, p0, 0x1

    iput p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    :cond_5
    return-void
.end method

.method public static inspect([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->parse([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;

    move-result-object p0

    .line 116
    new-instance v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;

    invoke-direct {v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;-><init>()V

    .line 117
    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 118
    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    const/16 v4, 0x102

    if-eq v3, v4, :cond_1

    goto :goto_0

    .line 119
    :cond_1
    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    .line 120
    const-string v4, "manifest"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x3

    if-eqz v4, :cond_7

    .line 121
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 122
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v4

    .line 123
    iget v6, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v6

    .line 124
    const-string v7, "package"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 125
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->packageName:Ljava/lang/String;

    goto :goto_1

    .line 126
    :cond_3
    const-string v7, "versionName"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    const v7, 0x101021c

    if-ne v6, v7, :cond_4

    goto :goto_2

    .line 130
    :cond_4
    const-string v7, "versionCode"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const v4, 0x101021b

    if-ne v6, v4, :cond_2

    .line 131
    :cond_5
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    iput v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->versionCode:I

    goto :goto_1

    .line 127
    :cond_6
    :goto_2
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v4, v4, 0x18

    if-ne v4, v5, :cond_2

    .line 128
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->versionName:Ljava/lang/String;

    goto :goto_1

    .line 134
    :cond_7
    const-string v4, "uses-sdk"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    .line 135
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 136
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    .line 137
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v5

    const v6, 0x101020c

    if-eq v4, v6, :cond_b

    .line 138
    const-string v6, "minSdkVersion"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_4

    :cond_9
    const v6, 0x1010270

    if-eq v4, v6, :cond_a

    .line 140
    const-string v4, "targetSdkVersion"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 141
    :cond_a
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    iput v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->targetSdkVersion:I

    goto :goto_3

    .line 139
    :cond_b
    :goto_4
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    iput v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->minSdkVersion:I

    goto :goto_3

    .line 144
    :cond_c
    const-string v4, "application"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_11

    .line 145
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 146
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    .line 147
    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v5

    .line 148
    iget v7, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v7, v7, 0x18

    const v8, 0x1010002

    if-eq v4, v8, :cond_e

    .line 149
    const-string v8, "icon"

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    :cond_e
    if-ne v7, v6, :cond_f

    .line 150
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    iput v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->iconResId:I

    goto :goto_5

    :cond_f
    const v8, 0x101052c

    if-eq v4, v8, :cond_10

    .line 151
    const-string v4, "roundIcon"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    :cond_10
    if-ne v7, v6, :cond_d

    .line 152
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    iput v3, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->roundIconResId:I

    goto :goto_5

    .line 155
    :cond_11
    const-string v4, "provider"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    .line 156
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_12
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 157
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    const v6, 0x1010018

    if-eq v4, v6, :cond_13

    const-string v4, "authorities"

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 158
    :cond_13
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v4, v4, 0x18

    if-ne v4, v5, :cond_12

    .line 159
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    .line 160
    const-string v4, ";"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    const/4 v6, 0x0

    :goto_6
    if-ge v6, v4, :cond_12

    aget-object v7, v3, v6

    .line 161
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 162
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_14

    iget-object v8, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->authorities:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_14

    iget-object v8, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->authorities:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 167
    :cond_15
    const-string v4, "permission"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v7, "name"

    const v8, 0x1010003

    if-eqz v4, :cond_18

    .line 168
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_16
    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 169
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    if-eq v4, v8, :cond_17

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 170
    :cond_17
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    .line 171
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_16

    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->customPermissions:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 172
    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->customPermissions:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 176
    :cond_18
    const-string v4, "data"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    .line 177
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_19
    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 178
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    const v6, 0x1010028

    if-eq v4, v6, :cond_1a

    const-string v4, "host"

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_19

    .line 179
    :cond_1a
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v4, v4, 0x18

    if-ne v4, v5, :cond_19

    .line 180
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    .line 181
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_19

    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->deepLinkHosts:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_19

    iget-object v4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->deepLinkHosts:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 185
    :cond_1b
    const-string v4, "uses-permission"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 186
    iget-object v2, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1c
    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 187
    iget v4, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v4

    if-eq v4, v8, :cond_1d

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    .line 188
    :cond_1d
    iget v3, v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "android.permission.QUERY_ALL_PACKAGES"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 189
    iput-boolean v6, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$ManifestInfo;->hasQueryAllPackages:Z

    goto :goto_9

    :cond_1e
    return-object v0
.end method

.method private isMainLauncherActivity(I)Z
    .locals 9

    const/4 v0, 0x1

    add-int/2addr p1, v0

    const/4 v1, 0x0

    move v2, v0

    move v3, v1

    move v4, v3

    .line 443
    :goto_0
    iget-object v5, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge p1, v5, :cond_5

    if-lez v2, :cond_5

    .line 444
    iget-object v5, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 445
    iget v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    const/16 v7, 0x102

    if-ne v6, v7, :cond_3

    add-int/lit8 v2, v2, 0x1

    .line 447
    iget v6, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v6

    .line 448
    const-string v7, "action"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, "category"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 449
    :cond_0
    iget-object v5, v5, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 450
    iget v7, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v7}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v7

    const v8, 0x1010003

    if-ne v7, v8, :cond_1

    .line 451
    iget v6, v6, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v6}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v6

    .line 452
    const-string v7, "android.intent.action.MAIN"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move v3, v0

    .line 453
    :cond_2
    const-string v7, "android.intent.category.LAUNCHER"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    move v4, v0

    goto :goto_1

    :cond_3
    const/16 v5, 0x103

    if-ne v6, v5, :cond_4

    add-int/lit8 v2, v2, -0x1

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_5
    if-eqz v3, :cond_6

    if-eqz v4, :cond_6

    return v0

    :cond_6
    return v1
.end method

.method private static parse([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 704
    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 705
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    const v0, 0xffff

    and-int/2addr p0, v0

    .line 706
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    and-int/2addr v1, v0

    .line 707
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    const/4 v3, 0x3

    if-ne p0, v3, :cond_5

    move p0, v1

    .line 711
    new-instance v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;

    invoke-direct {v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;-><init>()V

    .line 712
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    .line 714
    :goto_0
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    move-result p0

    const/16 v3, 0x8

    add-int/2addr p0, v3

    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    move-result v4

    if-gt p0, v4, :cond_4

    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    move-result p0

    if-ge p0, v7, :cond_4

    .line 715
    invoke-virtual {v2}, Ljava/nio/Buffer;->position()I

    move-result v4

    .line 716
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p0

    and-int/2addr p0, v0

    .line 717
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    and-int/2addr v5, v0

    .line 718
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    if-lt v6, v3, :cond_3

    add-int v8, v4, v6

    .line 719
    invoke-virtual {v2}, Ljava/nio/Buffer;->limit()I

    move-result v3

    if-gt v8, v3, :cond_3

    const/4 v3, 0x1

    if-ne p0, v3, :cond_0

    .line 724
    invoke-direct {v1, v2, v4, v5, v6}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->parseStringPool(Ljava/nio/ByteBuffer;III)V

    goto :goto_2

    :cond_0
    const/16 v3, 0x180

    if-ne p0, v3, :cond_1

    sub-int/2addr v6, v5

    .line 726
    div-int/lit8 v6, v6, 0x4

    .line 727
    new-array p0, v6, [I

    iput-object p0, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    add-int/2addr v4, v5

    .line 728
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    :goto_1
    if-ge p0, v6, :cond_2

    .line 730
    iget-object v3, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    aput v4, v3, p0

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_1
    move v3, p0

    .line 733
    invoke-direct/range {v1 .. v6}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->parseXmlChunk(Ljava/nio/ByteBuffer;IIII)V

    .line 735
    :cond_2
    :goto_2
    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p0

    check-cast p0, Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 720
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Corrupt AXML chunk at "

    .line 0
    invoke-static {v0, v4}, Lcom/android/apksig/ApkSigner$0;->m(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 720
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-object v1

    .line 709
    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Not a binary AXML file"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private parseStringPool(Ljava/nio/ByteBuffer;III)V
    .locals 9

    .line 741
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p3

    .line 742
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    .line 743
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->stringFlags:I

    .line 744
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 745
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 747
    new-array v2, p3, [I

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p3, :cond_0

    .line 749
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 751
    :cond_0
    iget v4, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    new-array v5, v4, [I

    move v6, v3

    .line 752
    :goto_1
    iget v7, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    if-ge v6, v7, :cond_1

    .line 753
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    aput v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_1
    if-lez v7, :cond_3

    if-lez v1, :cond_3

    add-int/2addr v1, p2

    add-int/2addr p4, p2

    sub-int/2addr p4, v1

    if-lez p4, :cond_3

    mul-int/lit8 v7, v7, 0x4

    add-int/2addr v7, p4

    .line 759
    new-array v6, v7, [B

    iput-object v6, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    .line 760
    invoke-static {v6}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v6

    sget-object v7, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    move v7, v3

    :goto_2
    if-ge v7, v4, :cond_2

    .line 761
    aget v8, v5, v7

    invoke-virtual {v6, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 762
    :cond_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v4

    iget-object v5, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    iget v6, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    mul-int/lit8 v6, v6, 0x4

    invoke-static {v4, v1, v5, v6, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 766
    :cond_3
    iget p4, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->stringFlags:I

    and-int/lit16 p4, p4, 0x100

    if-eqz p4, :cond_4

    const/4 p4, 0x1

    goto :goto_3

    :cond_4
    move p4, v3

    .line 767
    :goto_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    add-int/2addr p2, v0

    :goto_4
    if-ge v3, p3, :cond_6

    .line 770
    aget v0, v2, v3

    add-int/2addr v0, p2

    if-eqz p4, :cond_5

    .line 772
    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->varIntLen8([BI)I

    move-result v1

    add-int/2addr v0, v1

    .line 773
    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->readVarInt8([BI)I

    move-result v1

    .line 774
    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->varIntLen8([BI)I

    move-result v4

    add-int/2addr v0, v4

    .line 775
    iget-object v4, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, p1, v0, v1, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 777
    :cond_5
    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->readVarInt16([BI)I

    move-result v1

    .line 778
    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->varIntLen16([BI)I

    move-result v4

    add-int/2addr v0, v4

    .line 779
    iget-object v4, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    new-instance v5, Ljava/lang/String;

    mul-int/lit8 v1, v1, 0x2

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v5, p1, v0, v1, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_6
    return-void
.end method

.method private parseXmlChunk(Ljava/nio/ByteBuffer;IIII)V
    .locals 4

    .line 785
    new-instance v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    .line 786
    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    .line 787
    iput p4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->headerSize:I

    .line 788
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    .line 789
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    const/16 v2, 0x102

    const/4 v3, 0x0

    if-ne p2, v2, :cond_0

    .line 792
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    .line 793
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    .line 794
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    const p5, 0xffff

    and-int/2addr p2, p5

    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrStart:I

    .line 795
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    and-int/2addr p2, p5

    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrSize:I

    .line 796
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p2

    and-int/2addr p2, p5

    .line 797
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    and-int/2addr v2, p5

    iput v2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    .line 798
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    and-int/2addr v2, p5

    iput v2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    .line 799
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    and-int/2addr p5, v2

    iput p5, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    .line 800
    new-instance p5, Ljava/util/ArrayList;

    invoke-direct {p5, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p5, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    add-int/2addr p3, p4

    .line 801
    iget p4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrStart:I

    add-int/2addr p3, p4

    :goto_0
    if-ge v3, p2, :cond_5

    .line 803
    iget p4, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrSize:I

    mul-int/2addr p4, v3

    add-int/2addr p4, p3

    invoke-virtual {p1, p4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move-result-object p4

    check-cast p4, Ljava/nio/ByteBuffer;

    .line 804
    new-instance p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    invoke-direct {p4, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    .line 805
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p5

    iput p5, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    .line 806
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p5

    iput p5, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    .line 807
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p5

    iput p5, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    .line 808
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p5

    iput p5, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    .line 809
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p5

    iput p5, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    .line 810
    iget-object p5, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {p5, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/16 p4, 0x103

    if-ne p2, p4, :cond_1

    .line 813
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    .line 814
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    goto :goto_3

    :cond_1
    const/16 p4, 0x100

    if-eq p2, p4, :cond_4

    const/16 p4, 0x101

    if-ne p2, p4, :cond_2

    goto :goto_2

    :cond_2
    add-int/lit8 p2, p3, 0x10

    add-int/2addr p3, p5

    sub-int p4, p3, p2

    if-lez p4, :cond_3

    .line 822
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1, p2, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    goto :goto_1

    .line 823
    :cond_3
    new-array p1, v3, [B

    :goto_1
    iput-object p1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->extra:[B

    goto :goto_3

    .line 816
    :cond_4
    :goto_2
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p2

    iput p2, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->prefix:I

    .line 817
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    iput p1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->uri:I

    .line 825
    :cond_5
    :goto_3
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static patch([BLcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 199
    invoke-static {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->parse([B)Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;

    move-result-object p0

    .line 200
    invoke-direct {p0, p1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->applyOptions(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Options;)V

    .line 201
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->serialize()[B

    move-result-object p0

    return-object p0
.end method

.method private static readVarInt16([BI)I
    .locals 2

    add-int/lit8 v0, p1, 0x1

    .line 994
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    const v1, 0x8000

    and-int/2addr v1, v0

    if-eqz v1, :cond_0

    add-int/lit8 v1, p1, 0x3

    .line 996
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 p1, p1, 0x2

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v1

    and-int/lit16 p1, v0, 0x7fff

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    return p0

    :cond_0
    return v0
.end method

.method private static readVarInt8([BI)I
    .locals 3

    .line 973
    aget-byte v0, p0, p1

    and-int/lit16 v1, v0, 0xff

    and-int/lit16 v2, v0, 0x80

    if-eqz v2, :cond_0

    and-int/lit8 v0, v0, 0x7f

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    .line 975
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0

    :cond_0
    return v1
.end method

.method private static removeAttrAt(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;I)V
    .locals 2

    .line 429
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    .line 431
    iget v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    iput v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    goto :goto_0

    :cond_0
    if-le v0, p1, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 432
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    .line 433
    :cond_1
    :goto_0
    iget v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    if-ne v0, p1, :cond_2

    iput v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    goto :goto_1

    :cond_2
    if-le v0, p1, :cond_3

    add-int/lit8 v0, v0, -0x1

    .line 434
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    .line 435
    :cond_3
    :goto_1
    iget v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    if-ne v0, p1, :cond_4

    iput v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    return-void

    :cond_4
    if-le v0, p1, :cond_5

    add-int/lit8 v0, v0, -0x1

    .line 436
    iput v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    :cond_5
    return-void
.end method

.method private static replaceAuthorities(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Z)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 521
    const-string v0, ";"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 522
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 523
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_4

    if-lez v1, :cond_0

    const/16 v2, 0x3b

    .line 524
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 525
    :cond_0
    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 526
    invoke-static {v2, p1, p2, p3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->replacePrefixIfMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    if-eqz p4, :cond_2

    .line 527
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    .line 528
    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 529
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x2e

    .line 530
    invoke-virtual {v2, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    if-lez v4, :cond_1

    add-int/lit8 v4, v4, 0x1

    .line 531
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    move-object v4, v2

    .line 532
    :goto_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".c"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_2
    if-eqz v3, :cond_3

    move-object v2, v3

    .line 534
    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 536
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static replacePrefixIfMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 541
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_3

    .line 545
    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    if-eqz p3, :cond_1

    .line 546
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 547
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 548
    :cond_2
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    .line 549
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0

    .line 542
    :cond_4
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private resId(I)I
    .locals 1

    if-ltz p1, :cond_1

    .line 699
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 700
    :cond_0
    aget p0, p0, p1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private rewritePermissionAttributes(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Ljava/util/Set;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 466
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 467
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v1

    .line 468
    invoke-direct {p0, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v2

    const v3, 0x1010006

    if-eq v1, v3, :cond_1

    const v3, 0x1010007

    if-eq v1, v3, :cond_1

    const v3, 0x1010008

    if-eq v1, v3, :cond_1

    .line 469
    const-string v1, "permission"

    .line 470
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "readPermission"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "writePermission"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 471
    :cond_1
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v1, v1, 0x18

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    .line 472
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->str(I)Ljava/lang/String;

    move-result-object v1

    if-eqz p5, :cond_2

    .line 473
    invoke-interface {p5, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 474
    :goto_1
    invoke-static {v1, p2, p3, p4, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rewritePermissionName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Z)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 475
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 476
    invoke-direct {p0, v0, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private static rewritePermissionName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;Z)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 485
    invoke-static {p0, p1, p2, p3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->replacePrefixIfMatched(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    if-eqz p4, :cond_2

    .line 487
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "."

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "android."

    .line 488
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "com.android."

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0x2e

    .line 489
    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p1

    if-lez p1, :cond_1

    add-int/lit8 p1, p1, 0x1

    .line 490
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 491
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private serialize()[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 829
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->serializeStringPool()[B

    move-result-object v0

    .line 830
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->serializeResourceMap()[B

    move-result-object v1

    .line 832
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 833
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 834
    invoke-static {v2, v3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->writeXmlChunk(Ljava/io/ByteArrayOutputStream;Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;)V

    goto :goto_0

    .line 836
    :cond_0
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 838
    array-length v2, v0

    const/16 v3, 0x8

    add-int/2addr v2, v3

    array-length v4, v1

    add-int/2addr v2, v4

    array-length v4, p0

    add-int/2addr v2, v4

    .line 839
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    const/4 v5, 0x3

    .line 840
    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 841
    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 842
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 843
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 844
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 845
    invoke-virtual {v4, p0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 846
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private serializeResourceMap()[B
    .locals 5

    .line 902
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    array-length v1, v0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    new-array p0, v2, [B

    return-object p0

    .line 903
    :cond_0
    array-length v0, v0

    mul-int/lit8 v0, v0, 0x4

    const/16 v1, 0x8

    add-int/2addr v0, v1

    .line 904
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    const/16 v4, 0x180

    .line 905
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 906
    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 907
    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 908
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resourceIds:[I

    array-length v0, p0

    :goto_0
    if-ge v2, v0, :cond_1

    aget v1, p0, v2

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 909
    :cond_1
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private serializeStringPool()[B
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 850
    iget v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->stringFlags:I

    and-int/lit16 v1, v0, 0x100

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    and-int/lit8 v0, v0, -0x2

    .line 853
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 854
    iget-object v5, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-array v6, v5, [I

    move v7, v3

    .line 855
    :goto_1
    iget-object v8, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_2

    .line 856
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    aput v8, v6, v7

    .line 857
    iget-object v8, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 859
    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    .line 860
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v4, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->writeVarInt8(Ljava/io/ByteArrayOutputStream;I)V

    .line 861
    array-length v8, v9

    invoke-static {v4, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->writeVarInt8(Ljava/io/ByteArrayOutputStream;I)V

    .line 862
    invoke-virtual {v4, v9}, Ljava/io/OutputStream;->write([B)V

    .line 863
    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_2

    .line 865
    :cond_1
    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v9

    .line 866
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-static {v4, v8}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->writeVarInt16(Ljava/io/ByteArrayOutputStream;I)V

    .line 867
    invoke-virtual {v4, v9}, Ljava/io/OutputStream;->write([B)V

    .line 868
    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 869
    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 872
    :cond_2
    :goto_3
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v1

    rem-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_3

    invoke-virtual {v4, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_3

    .line 874
    :cond_3
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 876
    iget-object v4, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    mul-int/lit8 v4, v4, 0x4

    const/16 v7, 0x1c

    add-int/2addr v4, v7

    iget v8, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    mul-int/lit8 v9, v8, 0x4

    add-int/2addr v9, v4

    if-lez v8, :cond_4

    .line 877
    iget-object v4, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    array-length v4, v4

    mul-int/lit8 v8, v8, 0x4

    sub-int/2addr v4, v8

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_4

    :cond_4
    move v4, v3

    .line 878
    :goto_4
    iget v8, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    if-lez v8, :cond_5

    array-length v8, v1

    add-int/2addr v8, v9

    goto :goto_5

    :cond_5
    move v8, v3

    .line 879
    :goto_5
    array-length v10, v1

    add-int/2addr v10, v9

    add-int/2addr v10, v4

    .line 881
    invoke-static {v10}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    sget-object v12, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v11, v12}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v11

    .line 882
    invoke-virtual {v11, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 883
    invoke-virtual {v11, v7}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 884
    invoke-virtual {v11, v10}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 885
    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v11, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 886
    iget v2, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    invoke-virtual {v11, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 887
    invoke-virtual {v11, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 888
    invoke-virtual {v11, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 889
    invoke-virtual {v11, v8}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move v0, v3

    :goto_6
    if-ge v0, v5, :cond_6

    .line 890
    aget v2, v6, v0

    invoke-virtual {v11, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    .line 891
    :cond_6
    iget v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    if-lez v0, :cond_7

    iget-object v2, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    array-length v5, v2

    mul-int/lit8 v6, v0, 0x4

    if-lt v5, v6, :cond_7

    mul-int/lit8 v0, v0, 0x4

    .line 892
    invoke-virtual {v11, v2, v3, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 894
    :cond_7
    invoke-virtual {v11, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    if-lez v4, :cond_8

    .line 896
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    iget p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    mul-int/lit8 p0, p0, 0x4

    invoke-virtual {v11, v0, p0, v4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 898
    :cond_8
    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private setOrAddAttrBool(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Z)V
    .locals 6

    .line 588
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const v3, 0x12000008

    const/4 v4, -0x1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 589
    iget v5, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v5

    if-eq v5, p3, :cond_1

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 590
    :cond_1
    iput v4, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    .line 591
    iput v3, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    if-eqz p5, :cond_2

    move v2, v4

    .line 592
    :cond_2
    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    return-void

    .line 596
    :cond_3
    invoke-direct {p0, p4, p3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->ensureAttrNameIndex(Ljava/lang/String;I)I

    move-result p3

    .line 597
    new-instance p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    const/4 v0, 0x0

    invoke-direct {p4, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    .line 598
    iput p2, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    .line 599
    iput p3, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    .line 600
    iput v4, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    .line 601
    iput v3, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    if-eqz p5, :cond_4

    move v2, v4

    .line 602
    :cond_4
    iput v2, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    .line 603
    invoke-direct {p0, p1, p4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->insertAttrSorted(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)V

    return-void
.end method

.method private setOrAddAttrString(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;IILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 573
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 574
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-direct {p0, v2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->resId(I)I

    move-result v2

    if-eq v2, p3, :cond_1

    invoke-direct {p0, v1}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->attrName(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 575
    :cond_1
    invoke-direct {p0, v1, p5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    return-void

    .line 579
    :cond_2
    invoke-direct {p0, p4, p3}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->ensureAttrNameIndex(Ljava/lang/String;I)I

    move-result p3

    .line 580
    new-instance p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    const/4 v0, 0x0

    invoke-direct {p4, v0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;-><init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V

    .line 581
    iput p2, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    .line 582
    iput p3, p4, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    .line 583
    invoke-direct {p0, p4, p5}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V

    .line 584
    invoke-direct {p0, p1, p4}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->insertAttrSorted(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;)V

    return-void
.end method

.method private setStringAttr(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;Ljava/lang/String;)V
    .locals 0

    .line 566
    invoke-direct {p0, p2}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->getOrAddString(Ljava/lang/String;)I

    move-result p0

    .line 567
    iput p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    const p2, 0x3000008

    .line 568
    iput p2, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    .line 569
    iput p0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    return-void
.end method

.method private shiftStringIndices(I)V
    .locals 5

    .line 636
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->chunks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;

    .line 637
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    if-lt v2, p1, :cond_1

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    .line 638
    :cond_1
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    const/16 v3, 0x100

    if-eq v2, v3, :cond_b

    const/16 v3, 0x101

    if-ne v2, v3, :cond_2

    goto :goto_2

    :cond_2
    const/16 v3, 0x102

    if-ne v2, v3, :cond_9

    .line 642
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    if-lt v2, p1, :cond_3

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    .line 643
    :cond_3
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    if-lt v2, p1, :cond_4

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    .line 644
    :cond_4
    iget-object v1, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 645
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 646
    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    if-lt v3, p1, :cond_6

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    .line 647
    :cond_6
    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    if-lt v3, p1, :cond_7

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    .line 648
    :cond_7
    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    if-lt v3, p1, :cond_8

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    .line 649
    :cond_8
    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    ushr-int/lit8 v3, v3, 0x18

    const/4 v4, 0x3

    if-ne v3, v4, :cond_5

    iget v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    if-lt v3, p1, :cond_5

    add-int/lit8 v3, v3, 0x1

    iput v3, v2, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    goto :goto_1

    :cond_9
    const/16 v3, 0x103

    if-ne v2, v3, :cond_0

    .line 653
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    if-lt v2, p1, :cond_a

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    .line 654
    :cond_a
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    if-lt v2, p1, :cond_0

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    goto/16 :goto_0

    .line 639
    :cond_b
    :goto_2
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->prefix:I

    if-lt v2, p1, :cond_c

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->prefix:I

    .line 640
    :cond_c
    iget v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->uri:I

    if-lt v2, p1, :cond_0

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->uri:I

    goto/16 :goto_0

    .line 657
    :cond_d
    iget v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    if-lez v0, :cond_10

    iget-object v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    array-length v2, v1

    mul-int/lit8 v0, v0, 0x4

    if-le v2, v0, :cond_10

    .line 658
    invoke-static {v1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 659
    iget v1, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->styleCount:I

    mul-int/lit8 v1, v1, 0x4

    :goto_3
    add-int/lit8 v2, v1, 0x4

    .line 660
    iget-object v3, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->rawStyles:[B

    array-length v3, v3

    if-gt v2, v3, :cond_10

    .line 661
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_e

    move v1, v2

    goto :goto_3

    :cond_e
    if-lt v3, p1, :cond_f

    add-int/lit8 v3, v3, 0x1

    .line 667
    invoke-virtual {v0, v1, v3}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :cond_f
    add-int/lit8 v1, v1, 0xc

    goto :goto_3

    :cond_10
    return-void
.end method

.method private str(I)Ljava/lang/String;
    .locals 1

    if-ltz p1, :cond_1

    .line 690
    iget-object v0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 691
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;->strings:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 690
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static varIntLen16([BI)I
    .locals 1

    add-int/lit8 v0, p1, 0x1

    .line 1003
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    const p1, 0x8000

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    return p0

    :cond_0
    const/4 p0, 0x2

    return p0
.end method

.method private static varIntLen8([BI)I
    .locals 0

    .line 981
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static writeVarInt16(Ljava/io/ByteArrayOutputStream;I)V
    .locals 3

    const v0, 0x8000

    if-lt p1, v0, :cond_0

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0x7fff

    or-int/2addr v0, v1

    const v1, 0xffff

    and-int/2addr v1, p1

    and-int/lit16 v2, v0, 0xff

    .line 1011
    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    .line 1012
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    .line 1013
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, v1, 0x8

    and-int/lit16 p1, p1, 0xff

    .line 1014
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void

    :cond_0
    and-int/lit16 v0, p1, 0xff

    .line 1016
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    .line 1017
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeVarInt8(Ljava/io/ByteArrayOutputStream;I)V
    .locals 2

    const/16 v0, 0x80

    if-lt p1, v0, :cond_0

    shr-int/lit8 v1, p1, 0x8

    and-int/lit8 v1, v1, 0x7f

    or-int/2addr v0, v1

    .line 986
    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    and-int/lit16 p1, p1, 0xff

    .line 987
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void

    .line 989
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeXmlChunk(Ljava/io/ByteArrayOutputStream;Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 913
    iget v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    const/16 v1, 0x10

    const/16 v2, 0x102

    if-ne v0, v2, :cond_1

    .line 914
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v3, v0, 0x14

    add-int/lit8 v3, v3, 0x24

    .line 916
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 917
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 918
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 919
    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 920
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 921
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 922
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 923
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    const/16 v1, 0x14

    .line 924
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 925
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    int-to-short v0, v0

    .line 926
    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 927
    iget v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->idIndex:I

    int-to-short v0, v0

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 928
    iget v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->classIndex:I

    int-to-short v0, v0

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 929
    iget v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->styleIndex:I

    int-to-short v0, v0

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 930
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->attrs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;

    .line 931
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->ns:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 932
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->name:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 933
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->rawValue:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 934
    iget v1, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->typeAndSize:I

    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 935
    iget v0, v0, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;->data:I

    invoke-virtual {v4, v0}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 937
    :cond_0
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void

    :cond_1
    const/16 v2, 0x103

    const/16 v3, 0x18

    if-ne v0, v2, :cond_2

    .line 939
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 940
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 941
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 942
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 943
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 944
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 945
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemNs:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 946
    iget p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->elemName:I

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 947
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void

    :cond_2
    const/16 v2, 0x100

    if-eq v0, v2, :cond_6

    const/16 v2, 0x101

    if-ne v0, v2, :cond_3

    goto :goto_2

    .line 959
    :cond_3
    iget-object v0, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->extra:[B

    if-eqz v0, :cond_4

    array-length v0, v0

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    add-int/lit8 v1, v0, 0x10

    .line 961
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 962
    iget v3, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 963
    iget v3, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->headerSize:I

    int-to-short v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 964
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 965
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 966
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    if-lez v0, :cond_5

    .line 967
    iget-object p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->extra:[B

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 968
    :cond_5
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void

    .line 949
    :cond_6
    :goto_2
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 950
    iget v2, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->type:I

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 951
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 952
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 953
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->lineNumber:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 954
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->comment:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 955
    iget v1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->prefix:I

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 956
    iget p1, p1, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;->uri:I

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 957
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    return-void
.end method
