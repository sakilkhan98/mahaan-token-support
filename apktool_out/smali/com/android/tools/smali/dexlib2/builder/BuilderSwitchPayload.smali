.class public abstract Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;
.super Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/instruction/SwitchPayload;


# instance fields
.field referrer:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/Opcode;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/android/tools/smali/dexlib2/builder/BuilderInstruction;-><init>(Lcom/android/tools/smali/dexlib2/Opcode;)V

    return-void
.end method


# virtual methods
.method public getReferrer()Lcom/android/tools/smali/dexlib2/builder/MethodLocation;
    .locals 0

    .line 51
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/BuilderSwitchPayload;->referrer:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    if-eqz p0, :cond_0

    return-object p0

    .line 52
    :cond_0
    const-string p0, "The referrer has not been set yet"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public abstract getSwitchElements()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/android/tools/smali/dexlib2/builder/instruction/BuilderSwitchElement;",
            ">;"
        }
    .end annotation
.end method
