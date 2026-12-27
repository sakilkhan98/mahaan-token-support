.class public abstract Lcom/android/tools/smali/dexlib2/builder/BuilderDebugItem;
.super Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/iface/debug/DebugItem;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;-><init>()V

    return-void
.end method


# virtual methods
.method public getCodeAddress()I
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    if-eqz p0, :cond_0

    .line 45
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result p0

    return p0

    .line 42
    :cond_0
    const-string p0, "Cannot get the address of a BuilderDebugItem that isn\'t associated with a method."

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method
