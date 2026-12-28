.class Lcom/mahaan/hook/x/a$56;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->liveAfterConfig(Landroid/app/Activity;)V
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

    .line 2805
    iput-object p1, p0, Lcom/mahaan/hook/x/a$56;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 2806
    iget-object v0, p0, Lcom/mahaan/hook/x/a$56;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->showLivePopups(Landroid/app/Activity;)V

    return-void
.end method
