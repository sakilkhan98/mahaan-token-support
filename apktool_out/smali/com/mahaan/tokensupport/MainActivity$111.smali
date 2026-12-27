.class Lcom/mahaan/tokensupport/MainActivity$111;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->clearSavedTokenPrompt()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 3676
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$111;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3682
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$111;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-nez p2, :cond_0

    .line 3680
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->clearActiveOnly(Landroid/content/Context;)V

    goto :goto_0

    .line 3682
    :cond_0
    invoke-static {p1}, Lcom/mahaan/tokensupport/TokenVault;->clearAll(Landroid/content/Context;)V

    .line 3684
    :goto_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$111;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2000(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method
