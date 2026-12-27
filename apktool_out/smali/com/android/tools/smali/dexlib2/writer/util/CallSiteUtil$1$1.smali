.class Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1$1;
.super Lcom/android/tools/smali/dexlib2/base/value/BaseMethodHandleEncodedValue;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1;->getValue()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/value/BaseMethodHandleEncodedValue;-><init>()V

    return-void
.end method


# virtual methods
.method public getValue()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;
    .locals 0

    .line 59
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1$1;->this$0:Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/writer/util/CallSiteUtil$1;->val$callSiteReference:Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/reference/CallSiteReference;->getMethodHandle()Lcom/android/tools/smali/dexlib2/iface/reference/MethodHandleReference;

    move-result-object p0

    return-object p0
.end method
