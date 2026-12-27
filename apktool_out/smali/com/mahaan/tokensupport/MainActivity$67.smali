.class Lcom/mahaan/tokensupport/MainActivity$67;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshPatchTab()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$item:Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2247
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$67;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$67;->val$item:Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 2250
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$67;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$67;->val$item:Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;

    iget-object v0, v0, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->baseApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {p1, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$7300(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)Ljava/lang/String;

    move-result-object p1

    .line 2255
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$67;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-nez p1, :cond_0

    .line 2252
    const-string p0, "Base APK path unreadable."

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2100(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void

    .line 2255
    :cond_0
    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$67;->val$item:Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;

    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->baseApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-boolean v5, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$CloneUpdateItem;->cloneApp:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v6, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    iget-object v7, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    invoke-virtual/range {v1 .. v7}, Lcom/mahaan/tokensupport/PatchDialogController;->openCloneUpdate(Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
