.class Lcom/mahaan/tokensupport/MainActivity$108;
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

.field final synthetic val$emailHint:Ljava/lang/String;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3597
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$108;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$108;->val$pkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$108;->val$emailHint:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3600
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$108;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$108;->val$pkg:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$8802(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 3601
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$108;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$108;->val$emailHint:Ljava/lang/String;

    const/4 p2, 0x0

    invoke-static {p1, p0, p2}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
