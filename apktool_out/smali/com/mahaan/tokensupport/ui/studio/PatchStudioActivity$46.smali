.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->rebuildBadgeSwatchRow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$color:I


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2396
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->val$color:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2399
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->val$color:I

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$5202(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;I)I

    .line 2400
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$5700(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 2401
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$5000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    .line 2402
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$46;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$4500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V

    return-void
.end method
