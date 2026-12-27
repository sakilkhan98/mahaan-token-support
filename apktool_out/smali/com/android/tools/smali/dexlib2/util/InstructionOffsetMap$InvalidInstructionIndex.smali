.class public Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;
.super Lcom/android/tools/smali/util/ExceptionWithContext;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidInstructionIndex"
.end annotation


# instance fields
.field private final instructionIndex:I


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .line 96
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 67
    const-string v2, "Instruction index out of bounds: %d"

    invoke-direct {p0, v1, v2, v0}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 97
    iput p1, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;->instructionIndex:I

    return-void
.end method


# virtual methods
.method public getInstructionIndex()I
    .locals 0

    .line 101
    iget p0, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionIndex;->instructionIndex:I

    return p0
.end method
