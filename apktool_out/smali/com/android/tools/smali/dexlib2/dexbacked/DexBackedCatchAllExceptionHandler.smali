.class public Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedCatchAllExceptionHandler;
.super Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedExceptionHandler;
.source "SourceFile"


# instance fields
.field private final handlerCodeAddress:I


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexReader<",
            "+",
            "Lcom/android/tools/smali/dexlib2/dexbacked/DexBuffer;",
            ">;)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedExceptionHandler;-><init>()V

    .line 40
    invoke-virtual {p1}, Lcom/android/tools/smali/dexlib2/dexbacked/DexReader;->readSmallUleb128()I

    move-result p1

    iput p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedCatchAllExceptionHandler;->handlerCodeAddress:I

    return-void
.end method


# virtual methods
.method public getExceptionType()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getHandlerCodeAddress()I
    .locals 0

    .line 44
    iget p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedCatchAllExceptionHandler;->handlerCodeAddress:I

    return p0
.end method
