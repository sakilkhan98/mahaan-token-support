.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->buildLiveBanner()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)V
    .locals 0

    .line 568
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 571
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 572
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$300(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/io/File;

    move-result-object v0

    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$4;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$400(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$500(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
