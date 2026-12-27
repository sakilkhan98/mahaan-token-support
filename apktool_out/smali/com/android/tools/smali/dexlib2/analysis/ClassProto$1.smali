.class Lcom/android/tools/smali/dexlib2/analysis/ClassProto$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/tools/smali/dexlib2/analysis/ClassProto;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lcom/android/tools/smali/dexlib2/iface/ClassDef;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/analysis/ClassProto;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$1;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public get()Lcom/android/tools/smali/dexlib2/iface/ClassDef;
    .locals 1

    .line 105
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$1;->this$0:Lcom/android/tools/smali/dexlib2/analysis/ClassProto;

    iget-object v0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->classPath:Lcom/android/tools/smali/dexlib2/analysis/ClassPath;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/analysis/ClassProto;->type:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassPath;->getClassDef(Ljava/lang/String;)Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/analysis/ClassProto$1;->get()Lcom/android/tools/smali/dexlib2/iface/ClassDef;

    move-result-object p0

    return-object p0
.end method
