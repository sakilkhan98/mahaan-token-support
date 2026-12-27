.class public interface abstract Lcom/android/apksig/SignerEngine;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract sign([B)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/InvalidKeyException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/security/InvalidAlgorithmParameterException;,
            Ljava/security/SignatureException;
        }
    .end annotation
.end method
