.class Lcom/mahaan/tokensupport/premium/SettingsActivity$5;
.super Ljava/lang/Object;
.source "SettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/premium/SettingsActivity;->confirmDeactivate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;


# direct methods
.method constructor <init>(Lcom/mahaan/tokensupport/premium/SettingsActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 441
    iput-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$5;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 444
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$5;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/premium/LicenseManager;->lock(Landroid/content/Context;)V

    .line 445
    iget-object p1, p0, Lcom/mahaan/tokensupport/premium/SettingsActivity$5;->this$0:Lcom/mahaan/tokensupport/premium/SettingsActivity;

    invoke-virtual {p1}, Lcom/mahaan/tokensupport/premium/SettingsActivity;->recreate()V

    .line 446
    return-void
.end method
