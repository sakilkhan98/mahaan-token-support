.class public Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/StartLocal;


# instance fields
.field private final name:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

.field private final register:I

.field private final signature:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

.field private final type:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;


# direct methods
.method public constructor <init>(ILcom/android/tools/smali/dexlib2/iface/reference/StringReference;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;-><init>()V

    .line 51
    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->register:I

    .line 52
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->name:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    .line 53
    iput-object p3, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->type:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    .line 54
    iput-object p4, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->signature:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/4 p0, 0x3

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->name:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getNameReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->name:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    .line 57
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->register:I

    return p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->signature:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSignatureReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;
    .locals 0

    .line 61
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->signature:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->type:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTypeReference()Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderStartLocal;->type:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    return-object p0
.end method
