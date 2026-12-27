.class Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;->writeAnnotations(Ljava/io/Writer;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator$1;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)I
    .locals 0

    .line 194
    invoke-static {}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;->access$000()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;->getType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator;->access$000()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p2}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;->getType()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 192
    check-cast p1, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;

    check-cast p2, Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/dexbacked/raw/util/DexAnnotator$1;->compare(Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;Lcom/android/tools/smali/dexlib2/dexbacked/raw/MapItem;)I

    move-result p0

    return p0
.end method
