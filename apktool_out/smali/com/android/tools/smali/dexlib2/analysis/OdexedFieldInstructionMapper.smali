.class public Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;
    }
.end annotation


# static fields
.field private static final GET:I = 0x0

.field private static final INSTANCE:I = 0x0

.field private static final PRIMITIVE:I = 0x0

.field private static final PUT:I = 0x1

.field private static final REFERENCE:I = 0x2

.field private static final STATIC:I = 0x1

.field private static final WIDE:I = 0x1

.field private static final artFieldOpcodes:[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

.field private static final dalvikFieldOpcodes:[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;


# instance fields
.field private final opcodeMap:[[[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

.field private final opcodeValueTypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/tools/smali/dexlib2/Opcode;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 88

    .line 85
    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_BOOLEAN:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v4, 0x5a

    invoke-direct {v1, v4, v0, v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v5, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v6, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_BYTE:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v7, 0x42

    invoke-direct {v5, v7, v6, v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v8, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_SHORT:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v10, 0x53

    invoke-direct {v8, v10, v9, v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v11, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v12, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_CHAR:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v13, 0x43

    invoke-direct {v11, v13, v12, v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v14, v5

    new-instance v5, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v15, Lcom/android/tools/smali/dexlib2/Opcode;->IGET:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v13, 0x49

    invoke-direct {v5, v13, v15, v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object/from16 v17, v6

    new-instance v6, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    const/16 v13, 0x46

    invoke-direct {v6, v13, v15, v2, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v13, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v10, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_WIDE_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_WIDE_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    const/16 v4, 0x4a

    invoke-direct {v3, v4, v13, v10, v7}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object/from16 v23, v3

    move-object v3, v8

    new-instance v8, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    const/16 v4, 0x44

    invoke-direct {v8, v4, v13, v10, v7}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v7, v9

    new-instance v9, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v4, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v41, v0

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_OBJECT_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v26, v1

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_OBJECT_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v27, v2

    const/16 v2, 0x4c

    invoke-direct {v9, v2, v4, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object/from16 v28, v10

    new-instance v10, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    const/16 v2, 0x5b

    invoke-direct {v10, v2, v4, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v1, v4

    move-object v4, v11

    new-instance v11, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_BOOLEAN:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v42, v0

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v31, v1

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v32, v3

    const/16 v3, 0x5a

    invoke-direct {v11, v3, v2, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v3, v12

    new-instance v12, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v33, v2

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_BYTE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v34, v3

    const/16 v3, 0x42

    invoke-direct {v12, v3, v2, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v3, v13

    new-instance v13, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v35, v2

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_SHORT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v36, v3

    const/16 v3, 0x53

    invoke-direct {v13, v3, v2, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v3, v2

    move-object v2, v14

    new-instance v14, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v37, v2

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_CHAR:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v38, v3

    const/16 v3, 0x43

    invoke-direct {v14, v3, v2, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v3, v15

    new-instance v15, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v39, v2

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v40, v3

    const/16 v3, 0x49

    invoke-direct {v15, v3, v2, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v43, v4

    const/16 v4, 0x46

    invoke-direct {v3, v4, v2, v0, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v4, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v44, v0

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_WIDE_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v45, v2

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_WIDE_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v46, v3

    const/16 v3, 0x4a

    invoke-direct {v1, v3, v4, v0, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v47, v1

    const/16 v1, 0x44

    invoke-direct {v3, v1, v4, v0, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v48, v0

    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_OBJECT_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v49, v3

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_OBJECT_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v50, v4

    const/16 v4, 0x4c

    invoke-direct {v1, v4, v2, v0, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v4, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v51, v1

    const/16 v1, 0x5b

    invoke-direct {v4, v1, v2, v0, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_BOOLEAN:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v52, v2

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v53, v4

    const/4 v4, 0x1

    move-object/from16 v54, v5

    const/16 v5, 0x5a

    invoke-direct {v1, v5, v4, v3, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_BYTE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v55, v1

    const/16 v1, 0x42

    invoke-direct {v3, v1, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_SHORT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v56, v3

    const/16 v3, 0x53

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_CHAR:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v57, v1

    const/16 v1, 0x43

    invoke-direct {v3, v1, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v58, v3

    const/16 v3, 0x49

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v59, v1

    const/16 v1, 0x46

    invoke-direct {v3, v1, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_WIDE_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v60, v3

    const/16 v3, 0x4a

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v61, v1

    const/16 v1, 0x44

    invoke-direct {v3, v1, v4, v2, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SPUT_OBJECT_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v62, v3

    const/16 v3, 0x4c

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v63, v1

    const/16 v1, 0x5b

    invoke-direct {v3, v1, v4, v2, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_BOOLEAN:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v64, v3

    const/16 v3, 0x5a

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v2, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_BYTE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v65, v1

    const/16 v1, 0x42

    invoke-direct {v2, v1, v4, v3, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_SHORT:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v66, v2

    const/16 v2, 0x53

    invoke-direct {v3, v2, v4, v1, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_CHAR:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v67, v3

    const/16 v3, 0x43

    invoke-direct {v1, v3, v4, v2, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v2, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->SGET:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v68, v1

    const/16 v1, 0x49

    invoke-direct {v2, v1, v4, v3, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v69, v2

    const/16 v2, 0x46

    invoke-direct {v1, v2, v4, v3, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_WIDE:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v2, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_WIDE_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v70, v1

    const/16 v1, 0x4a

    invoke-direct {v3, v1, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v71, v3

    const/16 v3, 0x44

    invoke-direct {v1, v3, v4, v5, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v2, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_OBJECT:Lcom/android/tools/smali/dexlib2/Opcode;

    sget-object v3, Lcom/android/tools/smali/dexlib2/Opcode;->SGET_OBJECT_VOLATILE:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v72, v1

    const/16 v1, 0x4c

    invoke-direct {v2, v1, v4, v5, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v73, v2

    const/16 v2, 0x5b

    invoke-direct {v1, v2, v4, v5, v3}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CZLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object/from16 v74, v0

    move-object/from16 v75, v7

    move-object/from16 v7, v23

    move-object/from16 v79, v28

    move-object/from16 v80, v31

    move-object/from16 v3, v32

    move-object/from16 v81, v33

    move-object/from16 v76, v34

    move-object/from16 v82, v35

    move-object/from16 v78, v36

    move-object/from16 v2, v37

    move-object/from16 v83, v38

    move-object/from16 v84, v39

    move-object/from16 v77, v40

    move-object/from16 v4, v43

    move-object/from16 v85, v45

    move-object/from16 v16, v46

    move-object/from16 v18, v49

    move-object/from16 v86, v50

    move-object/from16 v19, v51

    move-object/from16 v87, v52

    move-object/from16 v20, v53

    move-object/from16 v5, v54

    move-object/from16 v21, v55

    move-object/from16 v22, v56

    move-object/from16 v23, v57

    move-object/from16 v24, v58

    move-object/from16 v25, v59

    move-object/from16 v28, v62

    move-object/from16 v29, v63

    move-object/from16 v30, v64

    move-object/from16 v31, v65

    move-object/from16 v32, v66

    move-object/from16 v33, v67

    move-object/from16 v34, v68

    move-object/from16 v35, v69

    move-object/from16 v36, v70

    move-object/from16 v37, v71

    move-object/from16 v38, v72

    move-object/from16 v39, v73

    const/16 v0, 0x5a

    move-object/from16 v40, v1

    move-object/from16 v45, v17

    move-object/from16 v1, v26

    move-object/from16 v43, v27

    move-object/from16 v17, v47

    move-object/from16 v26, v60

    move-object/from16 v27, v61

    filled-new-array/range {v1 .. v40}, [Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-result-object v1

    sput-object v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->dalvikFieldOpcodes:[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    .line 131
    new-instance v2, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_BOOLEAN_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v3, v41

    invoke-direct {v2, v0, v3, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v3, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_BYTE_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v4, v45

    const/16 v5, 0x42

    invoke-direct {v3, v5, v4, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v4, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v1, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_SHORT_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v7, v75

    const/16 v6, 0x53

    invoke-direct {v4, v6, v7, v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v7, Lcom/android/tools/smali/dexlib2/Opcode;->IGET_CHAR_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v8, v76

    const/16 v9, 0x43

    invoke-direct {v1, v9, v8, v7}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v7, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v8, v43

    move-object/from16 v10, v77

    const/16 v11, 0x49

    invoke-direct {v7, v11, v10, v8}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v12, v7

    new-instance v7, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    const/16 v13, 0x46

    invoke-direct {v7, v13, v10, v8}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v8, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v10, v78

    move-object/from16 v14, v79

    const/16 v15, 0x4a

    invoke-direct {v8, v15, v10, v14}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v15, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    const/16 v13, 0x44

    invoke-direct {v15, v13, v10, v14}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v10, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v13, v42

    move-object/from16 v14, v80

    const/16 v11, 0x4c

    invoke-direct {v10, v11, v14, v13}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v11, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    const/16 v9, 0x5b

    invoke-direct {v11, v9, v14, v13}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v13, v12

    new-instance v12, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v14, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_BOOLEAN_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v9, v81

    invoke-direct {v12, v0, v9, v14}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v0, v13

    new-instance v13, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v9, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_BYTE_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v14, v82

    invoke-direct {v13, v5, v14, v9}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v14, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_SHORT_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v9, v83

    invoke-direct {v14, v6, v9, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object v9, v15

    new-instance v15, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    sget-object v5, Lcom/android/tools/smali/dexlib2/Opcode;->IPUT_CHAR_QUICK:Lcom/android/tools/smali/dexlib2/Opcode;

    move-object/from16 v16, v0

    move-object/from16 v6, v84

    const/16 v0, 0x43

    invoke-direct {v15, v0, v6, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v17, v1

    move-object/from16 v5, v44

    move-object/from16 v6, v85

    const/16 v1, 0x49

    invoke-direct {v0, v1, v6, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v18, v0

    const/16 v0, 0x46

    invoke-direct {v1, v0, v6, v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v19, v1

    move-object/from16 v6, v48

    move-object/from16 v5, v86

    const/16 v1, 0x4a

    invoke-direct {v0, v1, v5, v6}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v20, v0

    const/16 v0, 0x44

    invoke-direct {v1, v0, v5, v6}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v21, v1

    move-object/from16 v6, v74

    move-object/from16 v5, v87

    const/16 v1, 0x4c

    invoke-direct {v0, v1, v5, v6}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    new-instance v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-object/from16 v22, v0

    const/16 v0, 0x5b

    invoke-direct {v1, v0, v5, v6}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;-><init>(CLcom/android/tools/smali/dexlib2/Opcode;Lcom/android/tools/smali/dexlib2/Opcode;)V

    move-object/from16 v6, v16

    move-object/from16 v5, v17

    move-object/from16 v16, v18

    move-object/from16 v17, v19

    move-object/from16 v18, v20

    move-object/from16 v19, v21

    move-object/from16 v20, v22

    move-object/from16 v21, v1

    filled-new-array/range {v2 .. v21}, [Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    move-result-object v0

    sput-object v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->artFieldOpcodes:[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 7

    .line 211
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 155
    new-array v0, v0, [I

    const/4 v1, 0x2

    const/16 v2, 0xa

    aput v2, v0, v1

    const/4 v2, 0x1

    aput v1, v0, v2

    const/4 v3, 0x0

    aput v1, v0, v3

    const-class v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeMap:[[[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    .line 156
    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x1e

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeValueTypeMap:Ljava/util/Map;

    if-eqz p1, :cond_0

    .line 214
    sget-object p1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->artFieldOpcodes:[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    goto :goto_0

    .line 216
    :cond_0
    sget-object p1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->dalvikFieldOpcodes:[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    .line 219
    :goto_0
    array-length v0, p1

    :goto_1
    if-ge v3, v0, :cond_3

    aget-object v1, p1, v3

    .line 220
    iget-object v4, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeMap:[[[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    iget-object v5, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->normalOpcode:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-static {v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->isGet(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v5

    xor-int/2addr v5, v2

    aget-object v4, v4, v5

    .line 221
    iget-object v5, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->normalOpcode:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-static {v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->isStatic(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v5

    aget-object v4, v4, v5

    iget-char v5, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->type:C

    .line 222
    invoke-static {v5}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->getTypeIndex(C)I

    move-result v5

    aput-object v1, v4, v5

    .line 224
    iget-object v4, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->quickOpcode:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eqz v4, :cond_1

    .line 225
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeValueTypeMap:Ljava/util/Map;

    iget-char v6, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->type:C

    invoke-static {v6}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->getValueType(C)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    :cond_1
    iget-object v4, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->volatileOpcode:Lcom/android/tools/smali/dexlib2/Opcode;

    if-eqz v4, :cond_2

    .line 228
    iget-object v5, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeValueTypeMap:Ljava/util/Map;

    iget-char v1, v1, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->type:C

    invoke-static {v1}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->getValueType(C)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v5, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static getTypeIndex(C)I
    .locals 3

    const/16 v0, 0x46

    if-eq p0, v0, :cond_6

    const/16 v0, 0x4c

    if-eq p0, v0, :cond_5

    const/16 v0, 0x53

    if-eq p0, v0, :cond_4

    const/16 v0, 0x49

    if-eq p0, v0, :cond_3

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_2

    const/16 v0, 0x5a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x5b

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    .line 200
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    const/4 p0, 0x7

    return p0

    :pswitch_1
    const/4 p0, 0x3

    return p0

    :pswitch_2
    const/4 p0, 0x1

    return p0

    :cond_0
    const/16 p0, 0x9

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    const/4 p0, 0x6

    return p0

    :cond_3
    const/4 p0, 0x4

    return p0

    :cond_4
    const/4 p0, 0x2

    return p0

    :cond_5
    const/16 p0, 0x8

    return p0

    :cond_6
    const/4 p0, 0x5

    return p0

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static getValueType(C)I
    .locals 3

    const/16 v0, 0x46

    if-eq p0, v0, :cond_2

    const/16 v0, 0x4c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x53

    if-eq p0, v0, :cond_2

    const/16 v0, 0x49

    if-eq p0, v0, :cond_2

    const/16 v0, 0x4a

    if-eq p0, v0, :cond_0

    const/16 v0, 0x5a

    if-eq p0, v0, :cond_2

    const/16 v0, 0x5b

    if-eq p0, v0, :cond_1

    packed-switch p0, :pswitch_data_0

    .line 174
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    :pswitch_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x2

    return p0

    :cond_2
    :pswitch_1
    const/4 p0, 0x0

    return p0

    :pswitch_data_0
    .packed-switch 0x42
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private isCompatible(Lcom/android/tools/smali/dexlib2/Opcode;C)Z
    .locals 1

    .line 248
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeValueTypeMap:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_1

    .line 252
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->getValueType(C)I

    move-result p1

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0

    .line 250
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    iget-object p1, p1, Lcom/android/tools/smali/dexlib2/Opcode;->name:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unexpected opcode: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static isGet(Lcom/android/tools/smali/dexlib2/Opcode;)Z
    .locals 0

    .line 204
    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->flags:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static isStatic(Lcom/android/tools/smali/dexlib2/Opcode;)Z
    .locals 0

    .line 208
    iget p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->flags:I

    and-int/lit16 p0, p0, 0x100

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public getAndCheckDeodexedOpcode(Ljava/lang/String;Lcom/android/tools/smali/dexlib2/Opcode;)Lcom/android/tools/smali/dexlib2/Opcode;
    .locals 3

    .line 235
    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->opcodeMap:[[[Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;

    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->isGet(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    aget-object v0, v0, v1

    .line 236
    invoke-static {p2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->isStatic(Lcom/android/tools/smali/dexlib2/Opcode;)Z

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    .line 237
    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->getTypeIndex(C)I

    move-result v2

    aget-object v0, v0, v2

    .line 239
    iget-char v2, v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->type:C

    invoke-direct {p0, p2, v2}, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper;->isCompatible(Lcom/android/tools/smali/dexlib2/Opcode;C)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 244
    iget-object p0, v0, Lcom/android/tools/smali/dexlib2/analysis/OdexedFieldInstructionMapper$FieldOpcode;->normalOpcode:Lcom/android/tools/smali/dexlib2/Opcode;

    return-object p0

    .line 240
    :cond_0
    new-instance p0, Lcom/android/tools/smali/dexlib2/analysis/AnalysisException;

    iget-object p2, p2, Lcom/android/tools/smali/dexlib2/Opcode;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Incorrect field type \""

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" for "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lcom/android/tools/smali/dexlib2/analysis/AnalysisException;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    throw p0
.end method
