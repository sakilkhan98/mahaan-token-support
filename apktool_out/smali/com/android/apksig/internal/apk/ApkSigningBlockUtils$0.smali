.class public final synthetic Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/apksig/util/RunnablesProvider;


# instance fields
.field public final synthetic f$0:Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$ChunkSupplier;

.field public final synthetic f$1:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$ChunkSupplier;Ljava/util/ArrayList;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$0;->f$0:Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$ChunkSupplier;

    iput-object p2, p0, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$0;->f$1:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final createRunnable()Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$0;->f$0:Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$ChunkSupplier;

    iget-object p0, p0, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$0;->f$1:Ljava/util/ArrayList;

    invoke-static {v0, p0}, Lcom/android/apksig/internal/apk/ApkSigningBlockUtils;->$r8$lambda$ESRMFTYJ16T-VOYKHmsDUt1qUN4(Lcom/android/apksig/internal/apk/ApkSigningBlockUtils$ChunkSupplier;Ljava/util/ArrayList;)Ljava/lang/Runnable;

    move-result-object p0

    return-object p0
.end method
