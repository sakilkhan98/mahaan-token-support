.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->appendCompletedOutputCard(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

.field final synthetic val$targetPkg:Ljava/lang/String;

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2156
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;->val$targetPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2159
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;->val$targetPkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$42;->val$title:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6900(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
