.class public Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;
.super Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/SetSourceFile;


# instance fields
.field protected final sourceFile:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableDebugItem;-><init>(I)V

    .line 47
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;->sourceFile:Ljava/lang/String;

    return-void
.end method

.method public static of(Lcom/android/tools/smali/dexlib2/iface/debug/SetSourceFile;)Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;
    .locals 2

    .line 52
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;

    if-eqz v0, :cond_0

    .line 53
    check-cast p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;

    return-object p0

    .line 55
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;

    .line 56
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;->getCodeAddress()I

    move-result v1

    .line 57
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/debug/SetSourceFile;->getSourceFile()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;-><init>(ILjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/16 p0, 0x9

    return p0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 60
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;->sourceFile:Ljava/lang/String;

    return-object p0
.end method

.method public getSourceFileReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;->sourceFile:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile$1;-><init>(Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableSetSourceFile;)V

    return-object v0
.end method
