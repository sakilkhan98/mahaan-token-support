.class Lcom/mahaan/tokensupport/MainActivity$71;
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

.field final synthetic val$f:Ljava/io/File;

.field final synthetic val$rec:Lcom/mahaan/tokensupport/data/BuildRecord;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Lcom/mahaan/tokensupport/data/BuildRecord;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2414
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$71;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$71;->val$f:Ljava/io/File;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$71;->val$rec:Lcom/mahaan/tokensupport/data/BuildRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2417
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$71;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$1400(Lcom/mahaan/tokensupport/MainActivity;)Lcom/mahaan/tokensupport/PatchDialogController;

    move-result-object p1

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$71;->val$f:Ljava/io/File;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$71;->val$rec:Lcom/mahaan/tokensupport/data/BuildRecord;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/mahaan/tokensupport/data/BuildRecord;->appLabel:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    invoke-virtual {p1, v0, p0}, Lcom/mahaan/tokensupport/PatchDialogController;->openOutFileInStudio(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
