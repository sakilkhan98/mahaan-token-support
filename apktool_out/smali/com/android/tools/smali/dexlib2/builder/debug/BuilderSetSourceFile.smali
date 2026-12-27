.class public Lcom/android/tools/smali/dexlib2/builder/debug/BuilderSetSourceFile;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/SetSourceFile;


# instance fields
.field private final sourceFile:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;-><init>()V

    .line 45
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderSetSourceFile;->sourceFile:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/16 p0, 0x9

    return p0
.end method

.method public getSourceFile()Ljava/lang/String;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderSetSourceFile;->sourceFile:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getSourceFileReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderSetSourceFile;->sourceFile:Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;

    return-object p0
.end method
