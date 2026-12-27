.class Lcom/mahaan/tokensupport/MainActivity$77;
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


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2467
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$77;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$77;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2470
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$77;->val$f:Ljava/io/File;

    invoke-static {p1}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->deleteBuiltApk(Ljava/io/File;)Z

    .line 2471
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$77;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$900(Lcom/mahaan/tokensupport/MainActivity;)V

    return-void
.end method
