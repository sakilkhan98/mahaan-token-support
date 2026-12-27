.class Lcom/mahaan/tokensupport/MainActivity$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildAppsTab(Landroid/widget/FrameLayout;)V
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

    .line 746
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$10;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 749
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$10;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2200(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;

    move-result-object p1

    .line 750
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$10;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p1, Lcom/mahaan/tokensupport/JwtUtils$TokenInfo;->email:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    invoke-static {p0, p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1900(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
