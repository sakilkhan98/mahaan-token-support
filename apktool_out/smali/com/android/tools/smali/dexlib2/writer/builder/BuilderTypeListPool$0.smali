.class public final synthetic Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic f$0:Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;


# direct methods
.method public synthetic constructor <init>(Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;I)V
    .locals 0

    iput p2, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool$0;->$r8$classId:I

    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool$0;->f$0:Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool$0;->$r8$classId:I

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool$0;->f$0:Lcom/android/tools/smali/dexlib2/writer/builder/BaseBuilderPool;

    packed-switch v0, :pswitch_data_0

    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;

    check-cast p1, Lcom/android/tools/smali/dexlib2/iface/Annotation;

    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;->$r8$lambda$8uJbdyff5VqEdzUhJIUVPJjvkSc(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotationSetPool;Lcom/android/tools/smali/dexlib2/iface/Annotation;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderAnnotation;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p0, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p0, p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;->$r8$lambda$d-y7DU24oNXeyvKcQZKfuGMOoQE(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeListPool;Ljava/lang/CharSequence;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
