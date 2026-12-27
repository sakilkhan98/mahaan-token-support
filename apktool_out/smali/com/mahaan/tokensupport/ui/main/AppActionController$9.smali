.class Lcom/mahaan/tokensupport/ui/main/AppActionController$9;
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
.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

.field final synthetic val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 360
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$9;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$9;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 363
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$9;->val$host:Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/main/AppActionController$9;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-interface {p1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;->launchTargetPackage(Ljava/lang/String;)V

    return-void
.end method
