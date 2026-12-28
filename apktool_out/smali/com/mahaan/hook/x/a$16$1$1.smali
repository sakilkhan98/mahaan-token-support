.class Lcom/mahaan/hook/x/a$16$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$16$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/hook/x/a$16$1;

.field final synthetic val$actAt:J

.field final synthetic val$canon:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$16$1;Ljava/lang/String;J)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 841
    iput-object p1, p0, Lcom/mahaan/hook/x/a$16$1$1;->this$1:Lcom/mahaan/hook/x/a$16$1;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$16$1$1;->val$canon:Ljava/lang/String;

    iput-wide p3, p0, Lcom/mahaan/hook/x/a$16$1$1;->val$actAt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 842
    iget-object v0, p0, Lcom/mahaan/hook/x/a$16$1$1;->val$canon:Ljava/lang/String;

    iget-wide v1, p0, Lcom/mahaan/hook/x/a$16$1$1;->val$actAt:J

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/mahaan/hook/x/a;->bindKeyBlocking(Ljava/lang/String;JZ)V

    return-void
.end method
