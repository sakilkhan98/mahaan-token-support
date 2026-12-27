.class public final synthetic Lcom/android/apksig/util/RunnablesExecutor$1$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/apksig/util/RunnablesProvider;

.field public final synthetic f$1:Ljava/util/concurrent/Phaser;


# direct methods
.method public synthetic constructor <init>(Lcom/android/apksig/util/RunnablesProvider;Ljava/util/concurrent/Phaser;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/apksig/util/RunnablesExecutor$1$0;->f$0:Lcom/android/apksig/util/RunnablesProvider;

    iput-object p2, p0, Lcom/android/apksig/util/RunnablesExecutor$1$0;->f$1:Ljava/util/concurrent/Phaser;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/android/apksig/util/RunnablesExecutor$1$0;->f$0:Lcom/android/apksig/util/RunnablesProvider;

    iget-object p0, p0, Lcom/android/apksig/util/RunnablesExecutor$1$0;->f$1:Ljava/util/concurrent/Phaser;

    invoke-static {v0, p0}, Lcom/android/apksig/util/RunnablesExecutor$1;->$r8$lambda$fxWL_rz76F6NIYryj7aiLW7dVE8(Lcom/android/apksig/util/RunnablesProvider;Ljava/util/concurrent/Phaser;)V

    return-void
.end method
