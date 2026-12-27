.class Lcom/mahaan/tokensupport/MainActivity$72;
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

.field final synthetic val$uninstallPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2428
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$72;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$72;->val$uninstallPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$72;->val$f:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2431
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$72;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$72;->val$uninstallPkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$72;->val$f:Ljava/io/File;

    const/16 v1, 0x3ef

    invoke-static {p1, v0, p0, v1}, Lcom/mahaan/tokensupport/MainActivity;->access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method
