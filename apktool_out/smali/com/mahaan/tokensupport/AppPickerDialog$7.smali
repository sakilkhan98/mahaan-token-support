.class Lcom/mahaan/tokensupport/AppPickerDialog$7;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;->showLoadedDialog(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/mahaan/tokensupport/AppPickerDialog$Callback;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$filtered:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/app/AlertDialog;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$filtered:Ljava/util/List;

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$dlg:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$callback:Lcom/mahaan/tokensupport/AppPickerDialog$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    if-ltz p3, :cond_0

    .line 246
    iget-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$filtered:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p3, p1, :cond_0

    .line 247
    iget-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$filtered:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    .line 248
    iget-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 249
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$7;->val$callback:Lcom/mahaan/tokensupport/AppPickerDialog$Callback;

    invoke-interface {p0, p1}, Lcom/mahaan/tokensupport/AppPickerDialog$Callback;->onAppPicked(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    :cond_0
    return-void
.end method
