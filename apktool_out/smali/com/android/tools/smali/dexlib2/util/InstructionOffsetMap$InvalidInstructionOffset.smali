.class public Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;
.super Lcom/android/tools/smali/util/ExceptionWithContext;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "InvalidInstructionOffset"
.end annotation


# instance fields
.field private final instructionOffset:I


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .line 83
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    .line 67
    const-string v2, "No instruction at offset %d"

    invoke-direct {p0, v1, v2, v0}, Lcom/android/tools/smali/util/ExceptionWithContext;-><init>(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 84
    iput p1, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;->instructionOffset:I

    return-void
.end method


# virtual methods
.method public getInstructionOffset()I
    .locals 0

    .line 88
    iget p0, p0, Lcom/android/tools/smali/dexlib2/util/InstructionOffsetMap$InvalidInstructionOffset;->instructionOffset:I

    return p0
.end method
