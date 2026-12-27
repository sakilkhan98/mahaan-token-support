.class Lcom/mahaan/tokensupport/AppPickerDialog$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;->addFilterChip(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;I[ILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$activeTab:[I

.field final synthetic val$onSelect:Ljava/lang/Runnable;

.field final synthetic val$tabId:I


# direct methods
.method public constructor <init>([IILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$8;->val$activeTab:[I

    iput p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$8;->val$tabId:I

    iput-object p3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$8;->val$onSelect:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 272
    iget-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$8;->val$activeTab:[I

    const/4 v0, 0x0

    iget v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$8;->val$tabId:I

    aput v1, p1, v0

    .line 273
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$8;->val$onSelect:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
