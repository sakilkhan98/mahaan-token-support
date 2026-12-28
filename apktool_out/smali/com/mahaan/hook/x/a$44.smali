.class Lcom/mahaan/hook/x/a$44;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2377
    iput-object p1, p0, Lcom/mahaan/hook/x/a$44;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 2379
    iget-object p1, p0, Lcom/mahaan/hook/x/a$44;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->showSplash(Landroid/app/Activity;)V

    .line 2380
    iget-object p1, p0, Lcom/mahaan/hook/x/a$44;->val$a:Landroid/app/Activity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mahaan/hook/x/a;->fetchAndProceed(Landroid/app/Activity;Z)V

    return-void
.end method
