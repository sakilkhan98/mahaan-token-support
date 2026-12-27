.class Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$1;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;->newExceptionHandler(Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;Lcom/android/tools/smali/dexlib2/builder/Label;)Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$exceptionType:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;)V
    .locals 0

    .line 56
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$1;->val$exceptionType:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;-><init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$1;)V

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$1;->val$exceptionType:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;->getType()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getExceptionTypeReference()Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;
    .locals 0

    .line 66
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$1;->val$exceptionType:Lcom/android/tools/smali/dexlib2/iface/reference/TypeReference;

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 62
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;->handler:Lcom/android/tools/smali/dexlib2/builder/Label;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/Label;->getCodeAddress()I

    move-result p0

    return p0
.end method
