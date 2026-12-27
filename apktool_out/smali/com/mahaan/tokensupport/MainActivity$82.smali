.class Lcom/mahaan/tokensupport/MainActivity$82;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->showCrashFallback(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$trace:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2671
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$82;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$82;->val$trace:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2674
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$82;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v0, "Crash Log"

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$82;->val$trace:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$5500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 2675
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$82;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string p1, "Crash log copied"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
