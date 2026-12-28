.class Lcom/mahaan/hook/x/a$57;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->showLivePopups(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$off:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ZLandroid/app/Activity;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2835
    iput-object p1, p0, Lcom/mahaan/hook/x/a$57;->val$url:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/mahaan/hook/x/a$57;->val$off:Z

    iput-object p3, p0, Lcom/mahaan/hook/x/a$57;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 2837
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    .line 2838
    iget-object p1, p0, Lcom/mahaan/hook/x/a$57;->val$url:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_10

    iget-object p1, p0, Lcom/mahaan/hook/x/a$57;->val$url:Ljava/lang/String;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->openLink(Ljava/lang/String;)V

    .line 2839
    :cond_10
    iget-boolean p1, p0, Lcom/mahaan/hook/x/a$57;->val$off:Z

    if-eqz p1, :cond_18

    invoke-static {}, Lcom/mahaan/hook/x/a;->exitApp()V

    return-void

    :cond_18
    iget-object p1, p0, Lcom/mahaan/hook/x/a$57;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->showLivePopups(Landroid/app/Activity;)V

    return-void
.end method
