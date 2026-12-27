.class public final synthetic Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;I)V
    .locals 0

    iput p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;->$r8$classId:I

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;->f$0:Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;->$r8$classId:I

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder$0;->f$0:Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;

    packed-switch v0, :pswitch_data_0

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;

    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->$r8$lambda$FINDrFG_OIQ3s66wBn726ilc8sc(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;Lcom/android/tools/smali/dexlib2/iface/value/EncodedValue;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderEncodedValues$BuilderEncodedValue;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/MethodParameter;

    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->$r8$lambda$VgjjttX44QcEpKJw71M6z99beog(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;Lcom/android/tools/smali/dexlib2/iface/MethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;

    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;->$r8$lambda$FaW2dep4X6bS6UEmMZvopZNnDSs(Lcom/android/tools/smali/dexlib2/writer/builder/DexBuilder;Lcom/android/tools/smali/dexlib2/iface/AnnotationElement;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationElement;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
