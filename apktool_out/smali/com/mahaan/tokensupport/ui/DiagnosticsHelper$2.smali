.class Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->inspectExternalApkUri(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$openListener:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$2;->val$openListener:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$2;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 111
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$2;->val$openListener:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$2;->val$uri:Landroid/net/Uri;

    invoke-interface {p1, p0}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;->onOpenUri(Landroid/net/Uri;)V

    return-void
.end method
