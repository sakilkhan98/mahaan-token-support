.class Lcom/mahaan/tokensupport/MainActivity$99;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->addWorkspaceFilterChip(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$ws:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3339
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$99;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$99;->val$ws:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 3342
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$99;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$8902(Lcom/mahaan/tokensupport/MainActivity;I)I

    .line 3343
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$99;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$99;->val$ws:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$9002(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 3344
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$99;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    return-void
.end method
