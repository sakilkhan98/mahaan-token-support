.class Lcom/mahaan/tokensupport/MainActivity$126;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->runDeepDiagnosticsDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$reportHolder:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4341
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$126;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$126;->val$reportHolder:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 4344
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$126;->val$reportHolder:[Ljava/lang/String;

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    .line 4345
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$126;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$126;->val$reportHolder:[Ljava/lang/String;

    aget-object p2, v0, p2

    const-string v0, "Mahaan Studio Report"

    invoke-static {p1, v0, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$5500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 4346
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$126;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string p1, "Diagnostics report copied"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
