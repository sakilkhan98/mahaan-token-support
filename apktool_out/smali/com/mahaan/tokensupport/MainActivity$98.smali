.class Lcom/mahaan/tokensupport/MainActivity$98;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->addHomeFilterChip(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$filterId:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3323
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$98;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/MainActivity$98;->val$filterId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 3326
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$98;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity$98;->val$filterId:I

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$8902(Lcom/mahaan/tokensupport/MainActivity;I)I

    .line 3327
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$98;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$9002(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 3328
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$98;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    return-void
.end method
