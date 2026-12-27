.class public Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableEpilogueBegin;
.super Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/EpilogueBegin;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    return-void
.end method

.method public static of(Lcom/android/tools/smali/dexlib2/iface/debug/EpilogueBegin;)Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableEpilogueBegin;
    .locals 1

    .line 45
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableEpilogueBegin;

    if-eqz v0, :cond_0

    .line 46
    check-cast p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableEpilogueBegin;

    return-object p0

    .line 48
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableEpilogueBegin;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableEpilogueBegin;-><init>(I)V

    return-object v0
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/16 p0, 0x8

    return p0
.end method
