.class public final Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Map$Entry;


# instance fields
.field public final key:Ljava/lang/Object;

.field public final value:Ljava/lang/Short;


# direct methods
.method public constructor <init>(Lcom/android/tools/smali/util/Range;Ljava/lang/Short;)V
    .locals 0

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    iput-object p1, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->key:Ljava/lang/Object;

    .line 187
    iput-object p2, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->value:Ljava/lang/Short;

    return-void
.end method


# virtual methods
.method public final getKey()Ljava/lang/Object;
    .locals 0

    .line 192
    iget-object p0, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->key:Ljava/lang/Object;

    return-object p0
.end method

.method public final getValue()Ljava/lang/Object;
    .locals 0

    .line 197
    iget-object p0, p0, Lcom/android/tools/smali/util/UnmodifiableRangeMap$UnmodifiableEntry;->value:Ljava/lang/Short;

    return-object p0
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 202
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method
