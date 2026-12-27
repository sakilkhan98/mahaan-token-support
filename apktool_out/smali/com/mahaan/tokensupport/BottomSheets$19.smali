.class Lcom/mahaan/tokensupport/BottomSheets$19;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/BottomSheets;->showBrowserPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$b:Lcom/mahaan/tokensupport/AppScanner$BrowserOption;

.field final synthetic val$dlgRef:[Landroid/app/Dialog;

.field final synthetic val$listener:Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;


# direct methods
.method public constructor <init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;Lcom/mahaan/tokensupport/AppScanner$BrowserOption;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcom/mahaan/tokensupport/BottomSheets$19;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BottomSheets$19;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;

    iput-object p3, p0, Lcom/mahaan/tokensupport/BottomSheets$19;->val$b:Lcom/mahaan/tokensupport/AppScanner$BrowserOption;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 311
    iget-object p1, p0, Lcom/mahaan/tokensupport/BottomSheets$19;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 312
    iget-object p1, p0, Lcom/mahaan/tokensupport/BottomSheets$19;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;

    iget-object p0, p0, Lcom/mahaan/tokensupport/BottomSheets$19;->val$b:Lcom/mahaan/tokensupport/AppScanner$BrowserOption;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$BrowserOption;->packageName:Ljava/lang/String;

    invoke-interface {p1, p0}, Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;->onPicked(Ljava/lang/String;)V

    return-void
.end method
