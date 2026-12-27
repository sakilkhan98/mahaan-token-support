.class public Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;


# instance fields
.field protected final memberReference:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;

.field protected final methodHandleType:I


# direct methods
.method public constructor <init>(ILcom/android/tools/smali/dexlib2/iface/reference/Reference;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;-><init>()V

    .line 53
    iput p1, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;->methodHandleType:I

    .line 54
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReferenceFactory;->of(Lcom/android/tools/smali/dexlib2/iface/reference/Reference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;

    move-result-object p1

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;->memberReference:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;

    return-void
.end method

.method public constructor <init>(ILcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;-><init>()V

    .line 48
    iput p1, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;->methodHandleType:I

    .line 49
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;->memberReference:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;

    return-void
.end method

.method public static of(Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;
    .locals 2

    .line 59
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    if-eqz v0, :cond_0

    .line 60
    check-cast p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    return-object p0

    .line 62
    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMethodHandleType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 82
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v0, 0x0

    const-string v1, "Invalid method handle type: %d"

    invoke-static {v0, v1, p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0

    .line 79
    :pswitch_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;

    .line 78
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;->of(Lcom/android/tools/smali/dexlib2/iface/reference/MethodReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodReference;

    move-result-object p0

    goto :goto_0

    .line 71
    :pswitch_1
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;

    move-result-object p0

    check-cast p0, Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    .line 70
    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;->of(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object p0

    .line 84
    :goto_0
    new-instance v1, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;

    invoke-direct {v1, v0, p0}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;-><init>(ILcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;)V

    return-object v1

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


# virtual methods
.method public getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;->memberReference:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableReference;

    return-object p0
.end method

.method public getMethodHandleType()I
    .locals 0

    .line 87
    iget p0, p0, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableMethodHandleReference;->methodHandleType:I

    return p0
.end method
