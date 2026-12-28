.class Lcom/mahaan/hook/x/a$58;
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


# direct methods
.method constructor <init>(ZLandroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2842
    iput-boolean p1, p0, Lcom/mahaan/hook/x/a$58;->val$off:Z

    iput-object p2, p0, Lcom/mahaan/hook/x/a$58;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 2844
    iget-boolean p1, p0, Lcom/mahaan/hook/x/a$58;->val$off:Z

    if-eqz p1, :cond_8

    invoke-static {}, Lcom/mahaan/hook/x/a;->exitApp()V

    return-void

    :cond_8
    invoke-static {}, Lcom/mahaan/hook/x/a;->dismissShowing()V

    iget-object p1, p0, Lcom/mahaan/hook/x/a$58;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->showLivePopups(Landroid/app/Activity;)V

    return-void
.end method
