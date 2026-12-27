.class Lcom/mahaan/tokensupport/PatchDialogController$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mahaan/tokensupport/AppPickerDialog$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/PatchDialogController;->showInstalledAppsPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/PatchDialogController;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/PatchDialogController;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/mahaan/tokensupport/PatchDialogController$2;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAppPicked(Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 7

    .line 60
    iget-object v0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    .line 64
    iget-object v1, p0, Lcom/mahaan/tokensupport/PatchDialogController$2;->this$0:Lcom/mahaan/tokensupport/PatchDialogController;

    if-eqz v0, :cond_0

    .line 61
    new-instance v2, Ljava/io/File;

    iget-object p0, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->sourceDir:Ljava/lang/String;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->splitSourceDirs:[Ljava/lang/String;

    iget-object v4, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->label:Ljava/lang/String;

    iget-boolean v5, p1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->isSplitApk:Z

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lcom/mahaan/tokensupport/PatchDialogController;->access$100(Lcom/mahaan/tokensupport/PatchDialogController;Ljava/io/File;[Ljava/lang/String;Ljava/lang/String;ZZ)V

    return-void

    .line 64
    :cond_0
    invoke-static {v1}, Lcom/mahaan/tokensupport/PatchDialogController;->access$200(Lcom/mahaan/tokensupport/PatchDialogController;)Lcom/mahaan/tokensupport/MainActivity;

    move-result-object p0

    const-string p1, "APK path not readable."

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
