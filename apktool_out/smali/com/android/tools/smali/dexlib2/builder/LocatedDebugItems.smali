.class public Lcom/android/tools/smali/dexlib2/builder/LocatedDebugItems;
.super Lcom/android/tools/smali/dexlib2/builder/LocatedItems;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/tools/smali/dexlib2/builder/LocatedItems<",
        "Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/LocatedItems;-><init>()V

    return-void
.end method


# virtual methods
.method public getAddLocatedItemError()Ljava/lang/String;
    .locals 0

    .line 37
    const-string p0, "Cannot add a debug item that has already been added to a method.You must remove it from its current location first."

    return-object p0
.end method
