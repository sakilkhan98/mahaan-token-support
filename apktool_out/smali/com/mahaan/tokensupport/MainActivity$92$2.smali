.class Lcom/mahaan/tokensupport/MainActivity$92$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$92;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$92;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$92;)V
    .locals 0

    .line 3146
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$92$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$92;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3149
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$92$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$92;

    iget-object p2, p1, Lcom/mahaan/tokensupport/MainActivity$92;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p1, p1, Lcom/mahaan/tokensupport/MainActivity$92;->val$expectedCid:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/TokenVault;->setActiveClientId(Landroid/content/Context;Ljava/lang/String;)V

    .line 3150
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$92$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$92;

    iget-object p2, p1, Lcom/mahaan/tokensupport/MainActivity$92;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p1, p1, Lcom/mahaan/tokensupport/MainActivity$92;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p1, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p2, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$8802(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 3151
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$92$2;->this$1:Lcom/mahaan/tokensupport/MainActivity$92;

    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$92;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$92;->val$targetTok:Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    iget-object p0, p0, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
