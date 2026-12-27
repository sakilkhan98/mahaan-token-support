.class Lcom/mahaan/tokensupport/AppPickerDialog$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$callback:Lcom/mahaan/tokensupport/AppPickerDialog$Callback;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$loading:Landroid/app/AlertDialog;

.field final synthetic val$onOpenBuiltApks:Ljava/lang/Runnable;

.field final synthetic val$title:Ljava/lang/String;

.field final synthetic val$ui:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroid/app/AlertDialog;Ljava/lang/String;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ui:Landroid/os/Handler;

    iput-object p3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$loading:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$title:Ljava/lang/String;

    iput-object p5, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$onOpenBuiltApks:Ljava/lang/Runnable;

    iput-object p6, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$callback:Lcom/mahaan/tokensupport/AppPickerDialog$Callback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcom/mahaan/tokensupport/AppScanner;->listAllUserAppsForPatching(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 67
    iget-object v1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$1;->val$ui:Landroid/os/Handler;

    new-instance v2, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;

    invoke-direct {v2, p0, v0}, Lcom/mahaan/tokensupport/AppPickerDialog$1$1;-><init>(Lcom/mahaan/tokensupport/AppPickerDialog$1;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
