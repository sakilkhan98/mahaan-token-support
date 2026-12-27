.class public final Lcom/android/apksig/ApkSigOptions;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;
    }
.end annotation


# static fields
.field private static final sInstance:Lcom/android/apksig/ApkSigOptions;


# instance fields
.field private mByteBufferAllocationMode:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Lcom/android/apksig/ApkSigOptions;

    invoke-direct {v0}, Lcom/android/apksig/ApkSigOptions;-><init>()V

    sput-object v0, Lcom/android/apksig/ApkSigOptions;->sInstance:Lcom/android/apksig/ApkSigOptions;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    sget-object v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->HEAP:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    iput-object v0, p0, Lcom/android/apksig/ApkSigOptions;->mByteBufferAllocationMode:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    return-void
.end method

.method public static getInstance()Lcom/android/apksig/ApkSigOptions;
    .locals 1

    .line 50
    sget-object v0, Lcom/android/apksig/ApkSigOptions;->sInstance:Lcom/android/apksig/ApkSigOptions;

    return-object v0
.end method


# virtual methods
.method public getByteBufferAllocationMode()Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/apksig/ApkSigOptions;->mByteBufferAllocationMode:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    return-object p0
.end method

.method public setByteBufferAllocationMode(Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 65
    iput-object p1, p0, Lcom/android/apksig/ApkSigOptions;->mByteBufferAllocationMode:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    return-void

    .line 63
    :cond_0
    const-string p0, "ByteBufferAllocationMode cannot be null"

    invoke-static {p0}, Lcom/android/apksig/ApkVerifier$0;->m$2(Ljava/lang/String;)V

    return-void
.end method
