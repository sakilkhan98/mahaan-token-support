.class public Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/formats/SparseSwitchPayload;


# static fields
.field public static final OPCODE:Lcom/android/tools/smali/dexlib2/Opcode;


# instance fields
.field protected final switchElements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSwitchElement;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    sget-object v0, Lcom/android/tools/smali/dexlib2/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/android/tools/smali/dexlib2/Opcode;

    sput-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->OPCODE:Lcom/android/tools/smali/dexlib2/Opcode;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/builder/SwitchLabelElement;",
            ">;)V"
        }
    .end annotation

    .line 53
    sget-object v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->OPCODE:Lcom/android/tools/smali/dexlib2/Opcode;

    invoke-direct {p0, v0}, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    if-nez p1, :cond_0

    .line 55
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->switchElements:Ljava/util/List;

    return-void

    .line 57
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload$1;

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload$1;-><init>(Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;)V

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    .line 62
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->switchElements:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCodeUnits()I
    .locals 0

    .line 68
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->switchElements:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    mul-int/lit8 p0, p0, 0x4

    add-int/lit8 p0, p0, 0x2

    return p0
.end method

.method public getFormat()Lcom/android/tools/smali/dexlib2/Format;
    .locals 0

    .line 69
    sget-object p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->OPCODE:Lcom/android/tools/smali/dexlib2/Opcode;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/Opcode;->format:Lcom/android/tools/smali/dexlib2/Format;

    return-object p0
.end method

.method public getSwitchElements()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSwitchElement;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSparseSwitchPayload;->switchElements:Ljava/util/List;

    return-object p0
.end method
