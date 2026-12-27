.class Lcom/mahaan/tokensupport/MainActivity$29;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->buildToolsTab(Landroid/widget/FrameLayout;)V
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

    .line 1205
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$29;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    if-eqz p2, :cond_0

    .line 1209
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$29;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$4300(Lcom/mahaan/tokensupport/MainActivity;Z)V

    return-void

    .line 1210
    :cond_0
    invoke-static {}, Lcom/mahaan/tokensupport/TokenServerService;->isServerListening()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1211
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$29;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const-class v0, Lcom/mahaan/tokensupport/TokenServerService;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1212
    const-string p2, "com.mahaan.tokensupport.SERVER_STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1213
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$29;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_1
    return-void
.end method
