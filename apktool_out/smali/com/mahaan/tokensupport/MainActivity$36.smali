.class Lcom/mahaan/tokensupport/MainActivity$36;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildToolsTab(Landroid/widget/FrameLayout;)V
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

    .line 1296
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$36;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1299
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$36;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$1400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/mahaan/tokensupport/PatchDialogController;->openBuiltApksDialog()V

    return-void
.end method
