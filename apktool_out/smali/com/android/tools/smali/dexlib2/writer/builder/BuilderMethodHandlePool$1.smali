.class Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool$1;
.super Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;->getItems()Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection<",
        "Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;Ljava/util/Collection;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool;

    invoke-direct {p0, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMapEntryCollection;-><init>(Ljava/util/Collection;)V

    return-void
.end method


# virtual methods
.method public getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)I
    .locals 0

    .line 111
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    return p0
.end method

.method public bridge synthetic getValue(Ljava/lang/Object;)I
    .locals 0

    .line 108
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool$1;->getValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;)I

    move-result p0

    return p0
.end method

.method public setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;I)I
    .locals 0

    .line 116
    iget p0, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    .line 117
    iput p2, p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    return p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;I)I
    .locals 0

    .line 108
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;

    invoke-virtual {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandlePool$1;->setValue(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;I)I

    move-result p0

    return p0
.end method
