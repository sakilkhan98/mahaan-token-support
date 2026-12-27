.class public Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;
.super Lcom/android/tools/smali/dexlib2/base/value/BaseFieldEncodedValue;
.source "SourceFile"

# interfaces
.implements Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableEncodedValue;


# instance fields
.field protected final value:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/android/tools/smali/dexlib2/base/value/BaseFieldEncodedValue;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;->value:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;

    return-void
.end method

.method public static of(Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;)Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;
    .locals 1

    .line 47
    instance-of v0, p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    if-eqz v0, :cond_0

    .line 48
    check-cast p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    return-object p0

    .line 50
    :cond_0
    new-instance v0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;

    invoke-interface {p0}, Lcom/android/tools/smali/dexlib2/iface/value/FieldEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;

    move-result-object p0

    invoke-static {p0}, Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;->of(Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;)Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;-><init>(Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic getValue()Lcom/android/tools/smali/dexlib2/iface/reference/FieldReference;
    .locals 0

    .line 39
    invoke-virtual {p0}, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;->getValue()Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;

    move-result-object p0

    return-object p0
.end method

.method public getValue()Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/android/tools/smali/dexlib2/immutable/value/ImmutableFieldEncodedValue;->value:Lcom/android/tools/smali/dexlib2/immutable/reference/ImmutableFieldReference;

    return-object p0
.end method
