.class Lcom/mahaan/tokensupport/AppScanner$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppScanner;->scanCandidatesParallel(Ljava/util/List;Landroid/content/SharedPreferences;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/mahaan/tokensupport/AppScanner$AppEntry;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$c:Lcom/mahaan/tokensupport/AppScanner$Candidate;

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/AppScanner$Candidate;Landroid/content/SharedPreferences;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 283
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppScanner$2;->val$c:Lcom/mahaan/tokensupport/AppScanner$Candidate;

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppScanner$2;->val$prefs:Landroid/content/SharedPreferences;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Lcom/mahaan/tokensupport/AppScanner$AppEntry;
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppScanner$2;->val$c:Lcom/mahaan/tokensupport/AppScanner$Candidate;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$2;->val$prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/AppScanner;->access$100(Lcom/mahaan/tokensupport/AppScanner$Candidate;Landroid/content/SharedPreferences;)Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 283
    invoke-virtual {p0}, Lcom/mahaan/tokensupport/AppScanner$2;->call()Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    move-result-object p0

    return-object p0
.end method
