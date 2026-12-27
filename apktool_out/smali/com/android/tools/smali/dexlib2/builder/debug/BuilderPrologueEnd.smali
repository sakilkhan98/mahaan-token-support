.class public Lcom/android/tools/smali/dexlib2/builder/debug/BuilderPrologueEnd;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/PrologueEnd;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;-><init>()V

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/4 p0, 0x7

    return p0
.end method
