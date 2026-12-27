.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildModeAndStylerCard(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$baseLabel:Ljava/lang/String;

.field final synthetic val$origPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1272
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;->val$origPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;->val$baseLabel:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1275
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;->val$origPkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$19;->val$baseLabel:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p1, v1, v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$3000(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
