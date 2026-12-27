.class public Lcom/android/tools/smali/dexlib2/builder/debug/BuilderLineNumber;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/LineNumber;


# instance fields
.field private final lineNumber:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;-><init>()V

    .line 41
    iput p1, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderLineNumber;->lineNumber:I

    return-void
.end method


# virtual methods
.method public getDebugItemType()I
    .locals 0

    const/16 p0, 0xa

    return p0
.end method

.method public getLineNumber()I
    .locals 0

    .line 44
    iget p0, p0, Lcom/android/tools/smali/dexlib2/builder/debug/BuilderLineNumber;->lineNumber:I

    return p0
.end method
