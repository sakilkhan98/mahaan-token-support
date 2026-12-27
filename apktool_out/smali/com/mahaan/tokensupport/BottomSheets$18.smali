.class Lcom/mahaan/tokensupport/BottomSheets$18;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/BottomSheets;->showBrowserPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$dlgRef:[Landroid/app/Dialog;

.field final synthetic val$listener:Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;


# direct methods
.method public constructor <init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 293
    iput-object p1, p0, Lcom/mahaan/tokensupport/BottomSheets$18;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BottomSheets$18;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 294
    iget-object v0, p0, Lcom/mahaan/tokensupport/BottomSheets$18;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object p0, p0, Lcom/mahaan/tokensupport/BottomSheets$18;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;

    const-string v0, ""

    invoke-interface {p0, v0}, Lcom/mahaan/tokensupport/BottomSheets$BrowserPickListener;->onPicked(Ljava/lang/String;)V

    return-void
.end method
