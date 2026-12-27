.class public final synthetic Lcom/android/apksig/internal/util/VerityTreeBuilder$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/apksig/internal/util/VerityTreeBuilder;

.field public final synthetic f$1:Ljava/nio/ByteBuffer;

.field public final synthetic f$2:I

.field public final synthetic f$3:[[B

.field public final synthetic f$4:Ljava/util/concurrent/Phaser;


# direct methods
.method public synthetic constructor <init>(Lcom/android/apksig/internal/util/VerityTreeBuilder;Ljava/nio/ByteBuffer;I[[BLjava/util/concurrent/Phaser;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$0:Lcom/android/apksig/internal/util/VerityTreeBuilder;

    iput-object p2, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$1:Ljava/nio/ByteBuffer;

    iput p3, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$2:I

    iput-object p4, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$3:[[B

    iput-object p5, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$4:Ljava/util/concurrent/Phaser;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$3:[[B

    iget-object v1, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$4:Ljava/util/concurrent/Phaser;

    iget-object v2, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$0:Lcom/android/apksig/internal/util/VerityTreeBuilder;

    iget-object v3, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$1:Ljava/nio/ByteBuffer;

    iget p0, p0, Lcom/android/apksig/internal/util/VerityTreeBuilder$0;->f$2:I

    invoke-static {v2, v3, p0, v0, v1}, Lcom/android/apksig/internal/util/VerityTreeBuilder;->$r8$lambda$DNUE8aDj91R1htZgn08mkcwPcEU(Lcom/android/apksig/internal/util/VerityTreeBuilder;Ljava/nio/ByteBuffer;I[[BLjava/util/concurrent/Phaser;)V

    return-void
.end method
