.class public Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethodProto;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/reference/MethodProtoReference;


# instance fields
.field private final methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodProtoReference;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethodProto;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    return-void
.end method


# virtual methods
.method public getParameterTypes()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethodProto;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getParameterTypes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getReturnType()Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/pool/PoolMethodProto;->methodReference:Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;->getReturnType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
