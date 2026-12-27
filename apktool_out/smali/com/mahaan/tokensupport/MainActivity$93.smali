.class Lcom/mahaan/tokensupport/MainActivity$93;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$finalPinEmail:Ljava/lang/String;

.field final synthetic val$isBoundExpired:Z


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;ZLjava/lang/String;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3205
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$93;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-boolean p2, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$isBoundExpired:Z

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$finalPinEmail:Ljava/lang/String;

    iput-object p4, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 3208
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$isBoundExpired:Z

    .line 3228
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$93;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz p1, :cond_0

    .line 3209
    invoke-static {v0}, Lcom/mahaan/tokensupport/ui/UiTheme;->dialog(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Bound Gmail Expired"

    .line 3210
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$finalPinEmail:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " needs re-login for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3211
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$93$2;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$93$2;-><init>(Lcom/mahaan/tokensupport/MainActivity$93;)V

    .line 3212
    const-string v1, "\u21bb Refresh Gmail"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/mahaan/tokensupport/MainActivity$93$1;

    invoke-direct {v0, p0}, Lcom/mahaan/tokensupport/MainActivity$93$1;-><init>(Lcom/mahaan/tokensupport/MainActivity$93;)V

    .line 3219
    const-string p0, "Switch Account"

    invoke-virtual {p1, p0, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "Cancel"

    const/4 v0, 0x0

    .line 3225
    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 3226
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3228
    :cond_0
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$8700(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method
