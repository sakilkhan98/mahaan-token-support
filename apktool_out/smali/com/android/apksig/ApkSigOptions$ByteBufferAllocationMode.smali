.class public final enum Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/ApkSigOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ByteBufferAllocationMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

.field public static final enum DIRECT:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

.field public static final enum HEAP:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;


# direct methods
.method private static synthetic $values()[Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;
    .locals 2

    .line 27
    sget-object v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->HEAP:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    sget-object v1, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->DIRECT:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    filled-new-array {v0, v1}, [Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 31
    new-instance v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    const-string v1, "HEAP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->HEAP:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    .line 36
    new-instance v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    const-string v1, "DIRECT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->DIRECT:Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    .line 27
    invoke-static {}, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->$values()[Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    move-result-object v0

    sput-object v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->$VALUES:[Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;
    .locals 1

    .line 27
    const-class v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    return-object p0
.end method

.method public static values()[Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;
    .locals 1

    .line 27
    sget-object v0, Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->$VALUES:[Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    invoke-virtual {v0}, [Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/apksig/ApkSigOptions$ByteBufferAllocationMode;

    return-object v0
.end method
