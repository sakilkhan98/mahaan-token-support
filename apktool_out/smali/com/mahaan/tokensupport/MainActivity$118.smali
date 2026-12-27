.class Lcom/mahaan/tokensupport/MainActivity$118;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->checkMainUninstallCompleted(Ljava/lang/String;ILjava/io/File;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$attemptsLeft:I

.field final synthetic val$chainedApk:Ljava/io/File;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$req:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;ILjava/io/File;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3995
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$118;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$pkg:Ljava/lang/String;

    iput p3, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$req:I

    iput-object p4, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$chainedApk:Ljava/io/File;

    iput p5, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$attemptsLeft:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3998
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$118;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$118;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3999
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$118;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$pkg:Ljava/lang/String;

    iget v2, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$req:I

    iget-object v3, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$chainedApk:Ljava/io/File;

    iget p0, p0, Lcom/mahaan/tokensupport/MainActivity$118;->val$attemptsLeft:I

    add-int/lit8 p0, p0, -0x1

    invoke-static {v0, v1, v2, v3, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$9800(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;ILjava/io/File;I)V

    :cond_0
    return-void
.end method
