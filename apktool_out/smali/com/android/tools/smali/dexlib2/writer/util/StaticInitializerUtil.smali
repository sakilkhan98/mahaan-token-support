.class public Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final GET_INITIAL_VALUE:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            "Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;",
            ">;"
        }
    .end annotation
.end field

.field private static final HAS_INITIALIZER:Ljava/util/function/Predicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Predicate<",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 77
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$2;

    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$2;-><init>()V

    sput-object v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;->HAS_INITIALIZER:Ljava/util/function/Predicate;

    .line 85
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$3;

    invoke-direct {v0}, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$3;-><init>()V

    sput-object v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;->GET_INITIAL_VALUE:Ljava/util/function/Function;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic access$000()Ljava/util/function/Function;
    .locals 1

    .line 51
    sget-object v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;->GET_INITIAL_VALUE:Ljava/util/function/Function;

    return-object v0
.end method

.method public static getStaticInitializers(Ljava/util/SortedSet;)Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/SortedSet<",
            "+",
            "Lcom/android/tools/smali/dexlib2/iface/Field;",
            ">;)",
            "Lcom/android/tools/smali/dexlib2/iface/value/ArrayEncodedValue;"
        }
    .end annotation

    .line 55
    sget-object v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil;->HAS_INITIALIZER:Ljava/util/function/Predicate;

    .line 58
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    move v4, v3

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 59
    invoke-interface {v0, v5}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v4, v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-le v4, v3, :cond_2

    .line 57
    new-instance v0, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;

    invoke-direct {v0, p0, v4}, Lcom/android/tools/smali/dexlib2/writer/util/StaticInitializerUtil$1;-><init>(Ljava/util/SortedSet;I)V

    return-object v0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method
