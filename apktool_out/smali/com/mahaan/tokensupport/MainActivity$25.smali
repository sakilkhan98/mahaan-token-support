.class Lcom/mahaan/tokensupport/MainActivity$25;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildPatchTab(Landroid/widget/FrameLayout;)V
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

    .line 1077
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$25;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1080
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$25;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/16 p1, 0x3f1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/studio/FolderScannerDialog;->launchTreePicker(Landroid/app/Activity;I)V

    return-void
.end method
