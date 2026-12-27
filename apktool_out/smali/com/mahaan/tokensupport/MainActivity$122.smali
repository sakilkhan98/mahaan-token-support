.class Lcom/mahaan/tokensupport/MainActivity$122;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->rebuildThemeChips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$preset:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4244
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$122;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/MainActivity$122;->val$preset:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 4247
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$122;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/UiTheme;->accentPreset(Landroid/content/Context;)I

    move-result p1

    iget v0, p0, Lcom/mahaan/tokensupport/MainActivity$122;->val$preset:I

    if-eq p1, v0, :cond_0

    .line 4248
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$122;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/TokenVault;->setAccentPreset(Landroid/content/Context;I)V

    .line 4249
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$122;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V

    :cond_0
    return-void
.end method
