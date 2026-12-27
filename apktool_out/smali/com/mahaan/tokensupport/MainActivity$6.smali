.class Lcom/mahaan/tokensupport/MainActivity$6;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$tabIdx:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 585
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$6;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/MainActivity$6;->val$tabIdx:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 588
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$6;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget p0, p0, Lcom/mahaan/tokensupport/MainActivity$6;->val$tabIdx:I

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1600(Lcom/mahaan/tokensupport/MainActivity;I)V

    return-void
.end method
