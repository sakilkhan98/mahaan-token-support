.class Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/apksig/internal/zip/ZipUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Zip64Fields"
.end annotation


# instance fields
.field public compressedSize:J

.field public localFileHeaderOffset:J

.field public uncompressedSize:J


# direct methods
.method public constructor <init>(JJ)V
    .locals 7

    const-wide/16 v5, -0x1

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    .line 734
    invoke-direct/range {v0 .. v6}, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;-><init>(JJJ)V

    return-void
.end method

.method public constructor <init>(JJJ)V
    .locals 0

    .line 737
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 738
    iput-wide p1, p0, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;->uncompressedSize:J

    .line 739
    iput-wide p3, p0, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;->compressedSize:J

    .line 740
    iput-wide p5, p0, Lcom/android/apksig/internal/zip/ZipUtils$Zip64Fields;->localFileHeaderOffset:J

    return-void
.end method
