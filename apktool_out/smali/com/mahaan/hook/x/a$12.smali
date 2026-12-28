.class Lcom/mahaan/hook/x/a$12;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->proceedAfterUpdate(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$action:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 751
    iput-object p1, p0, Lcom/mahaan/hook/x/a$12;->val$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$12;->val$action:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/hook/x/a$12;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 753
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 754
    iget-object p1, p0, Lcom/mahaan/hook/x/a$12;->val$url:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_10

    iget-object p1, p0, Lcom/mahaan/hook/x/a$12;->val$url:Ljava/lang/String;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->openLink(Ljava/lang/String;)V

    .line 755
    :cond_10
    const-string p1, "OFF"

    iget-object v0, p0, Lcom/mahaan/hook/x/a$12;->val$action:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1e

    invoke-static {}, Lcom/mahaan/hook/x/a;->exitApp()V

    return-void

    .line 756
    :cond_1e
    iget-object p1, p0, Lcom/mahaan/hook/x/a$12;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->afterCommand(Landroid/app/Activity;)V

    return-void
.end method
