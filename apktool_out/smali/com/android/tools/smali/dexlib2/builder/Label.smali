.class public Lcom/android/tools/smali/dexlib2/builder/Label;
.super Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/android/tools/smali/dexlib2/builder/MethodLocation;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    return-void
.end method


# virtual methods
.method public getCodeAddress()I
    .locals 0

    .line 44
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/Label;->getLocation()Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/builder/MethodLocation;->getCodeAddress()I

    move-result p0

    return p0
.end method

.method public getLocation()Lcom/android/tools/smali/dexlib2/builder/MethodLocation;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/builder/ItemWithLocation;->location:Lcom/android/tools/smali/dexlib2/builder/MethodLocation;

    if-eqz p0, :cond_0

    return-object p0

    .line 50
    :cond_0
    const-string p0, "Cannot get the location of a label that hasn\'t been placed yet."

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method
