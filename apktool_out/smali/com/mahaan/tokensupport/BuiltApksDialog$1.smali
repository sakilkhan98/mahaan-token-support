.class Lcom/mahaan/tokensupport/BuiltApksDialog$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/BuiltApksDialog;->show(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

.field final synthetic val$activity:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$1;->val$activity:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$1;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 56
    iget-object p1, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$1;->val$activity:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->clearBuiltApks(Landroid/content/Context;)I

    move-result p1

    .line 57
    iget-object p2, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$1;->val$activity:Lcom/mahaan/tokensupport/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Deleted "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " APK(s)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p2, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 58
    iget-object p0, p0, Lcom/mahaan/tokensupport/BuiltApksDialog$1;->val$actions:Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;

    invoke-interface {p0}, Lcom/mahaan/tokensupport/BuiltApksDialog$Actions;->onChanged()V

    return-void
.end method
