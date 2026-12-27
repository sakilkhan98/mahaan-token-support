.class Lcom/mahaan/tokensupport/MainActivity$60;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshGmailTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2055
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$60;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$60;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2058
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$60;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$60;->val$acct:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$7000(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;)V

    return-void
.end method
