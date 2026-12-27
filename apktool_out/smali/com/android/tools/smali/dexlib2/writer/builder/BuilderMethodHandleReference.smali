.class public Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;


# instance fields
.field index:I

.field final memberReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;

.field final methodHandleType:I


# direct methods
.method public constructor <init>(ILcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseMethodHandleReference;-><init>()V

    const/4 v0, -0x1

    .line 41
    iput v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    .line 44
    iput p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->methodHandleType:I

    .line 45
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->memberReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;

    return-void
.end method


# virtual methods
.method public getIndex()I
    .locals 0

    .line 57
    iget p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    return p0
.end method

.method public bridge synthetic getMemberReference()Lcom/android/tools/smali/dexlib2/iface/reference/Reference;
    .locals 0

    .line 38
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->getMemberReference()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;

    move-result-object p0

    return-object p0
.end method

.method public getMemberReference()Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->memberReference:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderReference;

    return-object p0
.end method

.method public getMethodHandleType()I
    .locals 0

    .line 49
    iget p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->methodHandleType:I

    return p0
.end method

.method public setIndex(I)V
    .locals 0

    .line 61
    iput p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodHandleReference;->index:I

    return-void
.end method
