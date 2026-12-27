.class public Lcom/android/tools/smali/dexlib2/ReferenceType$InvalidReferenceTypeException;
.super Lcom/android/tools/smali/util/ExceptionWithContext;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/ReferenceType;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidReferenceTypeException"
.end annotation


# instance fields
.field private final referenceType:I


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .line 88
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 67
    const-string v2, "Invalid reference type: %d"

    invoke-direct {p0, v1, v2, v0}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 89
    iput p1, p0, Lcom/android/tools/smali/dexlib2/ReferenceType$InvalidReferenceTypeException;->referenceType:I

    return-void
.end method

.method public varargs constructor <init>(ILjava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, v0, p2, p3}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 94
    iput p1, p0, Lcom/android/tools/smali/dexlib2/ReferenceType$InvalidReferenceTypeException;->referenceType:I

    return-void
.end method


# virtual methods
.method public getReferenceType()I
    .locals 0

    .line 98
    iget p0, p0, Lcom/android/tools/smali/dexlib2/ReferenceType$InvalidReferenceTypeException;->referenceType:I

    return p0
.end method
