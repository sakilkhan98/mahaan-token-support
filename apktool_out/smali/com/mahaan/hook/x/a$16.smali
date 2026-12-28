.class Lcom/mahaan/hook/x/a$16;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->afterAnnouncement(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$upper:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 816
    iput-object p1, p0, Lcom/mahaan/hook/x/a$16;->val$upper:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 818
    iget-object v0, p0, Lcom/mahaan/hook/x/a$16;->val$upper:Ljava/lang/String;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->fetchKeyBlocking(Ljava/lang/String;)Lcom/mahaan/hook/x/a$FoundKey;

    move-result-object v0

    .line 819
    sget-boolean v1, Lcom/mahaan/hook/x/a;->keyLookupNetFail:Z

    .line 820
    sget-object v2, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v3, Lcom/mahaan/hook/x/a$16$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/mahaan/hook/x/a$16$1;-><init>(Lcom/mahaan/hook/x/a$16;Lcom/mahaan/hook/x/a$FoundKey;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
