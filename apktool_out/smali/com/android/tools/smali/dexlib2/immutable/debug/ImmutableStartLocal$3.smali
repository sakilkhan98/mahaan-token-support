.class Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal$3;
.super Lcom/android/tools/smali/dexlib2/base/reference/BaseStringReference;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal;->getSignatureReference()Lcom/android/tools/smali/dexlib2/iface/reference/StringReference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal$3;->this$0:Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal;

    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/reference/BaseStringReference;-><init>()V

    return-void
.end method


# virtual methods
.method public getString()Ljava/lang/String;
    .locals 0

    .line 95
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal$3;->this$0:Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal;

    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/debug/ImmutableStartLocal;->signature:Ljava/lang/String;

    return-object p0
.end method
