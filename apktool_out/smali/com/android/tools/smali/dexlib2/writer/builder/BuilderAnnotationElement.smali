.class public Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;
.super Lcom/android/tools/smali/dexlib2/base/BaseAnnotationElement;
.source "SourceFile"


# instance fields
.field final name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

.field final value:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/BaseAnnotationElement;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;->name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    .line 45
    iput-object p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;->value:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;->name:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;->getString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;->value:Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    return-object p0
.end method
