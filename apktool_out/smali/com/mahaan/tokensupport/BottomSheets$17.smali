.class Lcom/mahaan/tokensupport/BottomSheets$17;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/BottomSheets;->showAccountPicker(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/List;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$dlgRef:[Landroid/app/Dialog;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$listener:Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;


# direct methods
.method public constructor <init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/mahaan/tokensupport/BottomSheets$17;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BottomSheets$17;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;

    iput-object p3, p0, Lcom/mahaan/tokensupport/BottomSheets$17;->val$key:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/mahaan/tokensupport/BottomSheets$17;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/mahaan/tokensupport/BottomSheets$17;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;

    iget-object p0, p0, Lcom/mahaan/tokensupport/BottomSheets$17;->val$key:Ljava/lang/String;

    invoke-interface {v0, p0}, Lcom/mahaan/tokensupport/BottomSheets$AccountPickListener;->onPicked(Ljava/lang/String;)V

    return-void
.end method
