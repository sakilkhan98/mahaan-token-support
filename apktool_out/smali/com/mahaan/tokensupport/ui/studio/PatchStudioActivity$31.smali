.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildQueueAndOutputCards(Ljava/lang/String;Landroid/content/SharedPreferences;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$origPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1639
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;->val$origPkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1642
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$31;->val$origPkg:Ljava/lang/String;

    const/4 v0, -0x1

    invoke-static {p1, p0, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;I)V

    return-void
.end method
