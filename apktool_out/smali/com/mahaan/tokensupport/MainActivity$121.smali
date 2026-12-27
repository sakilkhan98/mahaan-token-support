.class Lcom/mahaan/tokensupport/MainActivity$121;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->rebuildThemeChips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$m:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4220
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$121;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/MainActivity$121;->val$m:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 4223
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$121;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->getThemeMode(Landroid/content/Context;)I

    move-result p1

    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity$121;->val$m:I

    if-eq p1, v0, :cond_0

    .line 4224
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$121;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->setThemeMode(Landroid/content/Context;I)V

    .line 4225
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$121;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    :cond_0
    return-void
.end method
