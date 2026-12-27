.class Lcom/mahaan/tokensupport/MainActivity$66;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V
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

    .line 2200
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$66;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2203
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$66;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/service/PatchBuildService;->cancelAll(Landroid/content/Context;)V

    .line 2204
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$66;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-string p1, "Cancelling background build queue..."

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
