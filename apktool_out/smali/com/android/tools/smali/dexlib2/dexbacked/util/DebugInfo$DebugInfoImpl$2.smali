.class Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/LocalInfo;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$2;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getName()Ljava/lang/String;
    .locals 0

    .line 149
    const-string p0, "this"

    return-object p0
.end method

.method public getSignature()Ljava/lang/String;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public getType()Ljava/lang/String;
    .locals 0

    .line 150
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl$2;->this$0:Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;->access$000(Lcom/android/tools/smali/dexlib2/dexbacked/util/DebugInfo$DebugInfoImpl;)Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;

    move-result-object p0

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethodImplementation;->method:Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/dexbacked/DexBackedMethod;->getDefiningClass()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
