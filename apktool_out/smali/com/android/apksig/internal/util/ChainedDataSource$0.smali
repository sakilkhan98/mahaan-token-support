.class public final synthetic Lcom/android/apksig/internal/util/ChainedDataSource$0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/ToLongFunction;


# virtual methods
.method public final applyAsLong(Ljava/lang/Object;)J
    .locals 0

    check-cast p1, Lcom/android/apksig/util/DataSource;

    invoke-static {p1}, Lcom/android/apksig/internal/util/ChainedDataSource;->$r8$lambda$RDrwMZbhWYtOCLO9qaQEcuI1lFY(Lcom/android/apksig/util/DataSource;)J

    move-result-wide p0

    return-wide p0
.end method
