.class Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;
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

.field final synthetic val$outFile:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2109
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->val$outFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2112
    iget-object p1, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->val$outFile:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;->access$6502(Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;Ljava/io/File;)Ljava/io/File;

    .line 2113
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2114
    const-string v0, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 2115
    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2116
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->val$outFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.extra.TITLE"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2118
    :try_start_0
    iget-object v0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    const/16 v1, 0x1006

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 2120
    iget-object p0, p0, Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity$37;->this$0:Lcom/mahaan/tokensupport/ui/studio/PatchStudioActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File saver unavailable: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2121
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 2120
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 2121
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
