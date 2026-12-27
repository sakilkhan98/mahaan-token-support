.class Lcom/mahaan/tokensupport/MainActivity$65;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 2191
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$65;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2194
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$65;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-class v1, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2195
    const-string v0, "watch_active"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 2196
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$65;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
