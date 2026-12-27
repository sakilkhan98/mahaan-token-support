.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->enqueueCurrentBuild(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$countOverride:I

.field final synthetic val$finalPkg:Ljava/lang/String;

.field final synthetic val$origPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1697
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->val$origPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->val$finalPkg:Ljava/lang/String;

    iput p4, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->val$countOverride:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1700
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->val$origPkg:Ljava/lang/String;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->val$finalPkg:Ljava/lang/String;

    iget p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$32;->val$countOverride:I

    invoke-static {p1, p2, v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6100(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
