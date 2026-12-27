.class Lcom/mahaan/tokensupport/ui/main/AppActionController$8;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/main/AppActionController;->showAppDetailsDialog(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

.field final synthetic val$reportHolder:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;[Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 366
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;->val$reportHolder:[Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 369
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;->val$reportHolder:[Ljava/lang/String;

    const/4 v0, 0x0

    aget-object p2, p2, v0

    const-string v0, "Mahaan App Diagnostics"

    invoke-interface {p1, v0, p2}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->copyText(Ljava/lang/String;Ljava/lang/String;)V

    .line 370
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$8;->val$act:Landroid/app/Activity;

    const-string p1, "Diagnostics report copied"

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->access$000(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
