.class Lcom/mahaan/hook/x/a$23;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->showDialogWithShots(Landroid/app/Activity;Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/Dialog;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1228
    iput-object p1, p0, Lcom/mahaan/hook/x/a$23;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$23;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1230
    iget-object v0, p0, Lcom/mahaan/hook/x/a$23;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/app/Activity;)V

    .line 1231
    iget-object v0, p0, Lcom/mahaan/hook/x/a$23;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->allowShots(Landroid/view/Window;)V

    return-void
.end method
