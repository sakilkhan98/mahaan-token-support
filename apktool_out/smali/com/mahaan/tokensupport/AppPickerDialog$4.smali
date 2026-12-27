.class Lcom/mahaan/tokensupport/AppPickerDialog$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;->showLoadedDialog(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$activeTab:[I

.field final synthetic val$applyFilter:Ljava/lang/Runnable;

.field final synthetic val$chipRow:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;[ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 200
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$chipRow:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$activeTab:[I

    iput-object p4, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$applyFilter:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 203
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 204
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$ctx:Landroid/content/Context;

    iget-object v2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$chipRow:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$activeTab:[I

    iget-object v6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$applyFilter:Ljava/lang/Runnable;

    const-string v3, "ShareChat / Mods"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$100(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V

    .line 205
    iget-object v7, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$ctx:Landroid/content/Context;

    iget-object v8, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$chipRow:Landroid/widget/LinearLayout;

    iget-object v11, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$activeTab:[I

    iget-object v12, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$applyFilter:Ljava/lang/Runnable;

    const-string v9, "All Apps"

    const/4 v10, 0x1

    invoke-static/range {v7 .. v12}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$100(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V

    .line 206
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$chipRow:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$activeTab:[I

    iget-object v5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$applyFilter:Ljava/lang/Runnable;

    const-string v2, "Ready / Patched"

    const/4 v3, 0x2

    invoke-static/range {v0 .. v5}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$100(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V

    .line 207
    iget-object v6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$chipRow:Landroid/widget/LinearLayout;

    iget-object v10, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$activeTab:[I

    iget-object v11, p0, Lcom/mahaan/tokensupport/AppPickerDialog$4;->val$applyFilter:Ljava/lang/Runnable;

    const-string v8, "Needs Patch"

    const/4 v9, 0x3

    invoke-static/range {v6 .. v11}, Lcom/mahaan/tokensupport/AppPickerDialog;->access$100(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V

    return-void
.end method
