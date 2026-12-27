.class Lcom/mahaan/tokensupport/MainActivity$86;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$wsTarget:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2948
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$86;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$86;->val$wsTarget:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2951
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$86;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$8400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;

    move-result-object p1

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$86;->val$wsTarget:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/ui/main/AppActionController;->showWorkspaceRunnerSheet(Lcom/mahaan/tokensupport/ui/main/AppActionController$Host;Ljava/lang/String;)V

    return-void
.end method
