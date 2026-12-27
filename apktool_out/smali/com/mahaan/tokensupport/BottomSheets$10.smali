.class Lcom/mahaan/tokensupport/BottomSheets$10;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/BottomSheets;->showAppActions(Landroid/content/Context;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIZLcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$dlgRef:[Landroid/app/Dialog;

.field final synthetic val$listener:Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;


# direct methods
.method public constructor <init>([Landroid/app/Dialog;Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 177
    iput-object p1, p0, Lcom/mahaan/tokensupport/BottomSheets$10;->val$dlgRef:[Landroid/app/Dialog;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BottomSheets$10;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 178
    iget-object v0, p0, Lcom/mahaan/tokensupport/BottomSheets$10;->val$dlgRef:[Landroid/app/Dialog;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object p0, p0, Lcom/mahaan/tokensupport/BottomSheets$10;->val$listener:Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/BottomSheets$AppActionListener;->onPatchCustomize()V

    return-void
.end method
