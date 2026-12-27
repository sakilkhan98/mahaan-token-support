.class Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Function<",
        "Lcom/android/tools/smali/dexlib2/iface/Method;",
        "Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;
    .locals 0

    .line 53
    new-instance p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;

    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;-><init>(Lcom/android/tools/smali/dexlib2/iface/Method;)V

    return-object p0
.end method

.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 51
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Method;

    invoke-virtual {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod$1;->apply(Lcom/android/tools/smali/dexlib2/iface/Method;)Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethod;

    move-result-object p0

    return-object p0
.end method
