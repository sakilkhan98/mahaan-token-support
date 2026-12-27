.class Lcom/mahaan/tokensupport/MainActivity$63;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->addGmailFilterChip(Ljava/lang/String;I)V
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

    .line 2090
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$63;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/MainActivity$63;->val$filterId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2093
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$63;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity$63;->val$filterId:I

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$7102(Lcom/mahaan/tokensupport/MainActivity;I)I

    .line 2094
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$63;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$3900(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method
