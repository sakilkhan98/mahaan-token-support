.class Lcom/mahaan/tokensupport/MainActivity$109;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->verifyTokenAndLaunch(Ljava/lang/String;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$launch:Landroid/content/Intent;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$res:Lcom/mahaan/tokensupport/TokenVault$ResolveResult;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3630
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$109;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$109;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$109;->val$launch:Landroid/content/Intent;

    iput-object p4, p0, Lcom/mahaan/tokensupport/MainActivity$109;->val$res:Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 3633
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$109;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$109;->val$pkg:Ljava/lang/String;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$109;->val$launch:Landroid/content/Intent;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$109;->val$res:Lcom/mahaan/tokensupport/TokenVault$ResolveResult;

    invoke-static {p1, p2, v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$9500(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Landroid/content/Intent;Lcom/mahaan/tokensupport/TokenVault$ResolveResult;)V

    return-void
.end method
