.class public Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;
.super Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/RestartLocal;


# instance fields
.field protected final name:Ljava/lang/String;

.field protected final register:I

.field protected final signature:Ljava/lang/String;

.field protected final type:Ljava/lang/String;


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    .line 48
    iput p2, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->register:I

    const/4 p1, 0x0

    .line 49
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->name:Ljava/lang/String;

    .line 50
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->type:Ljava/lang/String;

    .line 51
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->signature:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    .line 60
    iput p2, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->register:I

    .line 61
    iput-object p3, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->name:Ljava/lang/String;

    .line 62
    iput-object p4, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->type:Ljava/lang/String;

    .line 63
    iput-object p5, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->signature:Ljava/lang/String;

    return-void
.end method

.method public static of(Lcom/android/tools/smali/dexlib2/iface/debug/RestartLocal;)Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;
    .locals 6

    .line 68
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;

    if-eqz v0, :cond_0

    .line 69
    check-cast p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;

    return-object p0

    .line 71
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;

    .line 72
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result v1

    .line 73
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/RestartLocal;->getRegister()I

    move-result v2

    .line 74
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;->getType()Ljava/lang/String;

    move-result-object v3

    .line 75
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;->getName()Ljava/lang/String;

    move-result-object v4

    .line 76
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;->getSignature()Ljava/lang/String;

    move-result-object v5

    invoke-direct/range {v0 .. v5}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/4 p0, 0x6

    return p0
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 80
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->name:Ljava/lang/String;

    return-object p0
.end method

.method public getRegister()I
    .locals 0

    .line 79
    iget p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->register:I

    return p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    .line 82
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->signature:Ljava/lang/String;

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 81
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableRestartLocal;->type:Ljava/lang/String;

    return-object p0
.end method
