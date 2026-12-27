.class Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$3;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;->newExceptionHandler(Ljava/lang/String;Lcom/android/tools/smali/dexlib2/builder/Label;)Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$exceptionType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/builder/Label;Ljava/lang/String;)V
    .locals 0

    .line 88
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$3;->val$exceptionType:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;-><init>(Lcom/android/tools/smali/dexlib2/builder/Label;Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$1;)V

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler$3;->val$exceptionType:Ljava/lang/String;

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 94
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderExceptionHandler;->handler:Lcom/android/tools/smali/dexlib2/builder/Label;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/Label;->getCodeAddress()I

    move-result p0

    return p0
.end method
