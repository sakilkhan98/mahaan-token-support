.class Lcom/mahaan/tokensupport/MainActivity$78;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshToolsPulls()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$e:Lcom/mahaan/tokensupport/TokenVault$PullEvent;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/TokenVault$PullEvent;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2560
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$78;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$78;->val$e:Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2563
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$78;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$78;->val$e:Lcom/mahaan/tokensupport/TokenVault$PullEvent;

    iget-object p0, p0, Lcom/mahaan/tokensupport/TokenVault$PullEvent;->email:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p1, p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
