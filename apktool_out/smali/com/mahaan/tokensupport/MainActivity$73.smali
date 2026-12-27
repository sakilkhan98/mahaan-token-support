.class Lcom/mahaan/tokensupport/MainActivity$73;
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

.field final synthetic val$inferredPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2436
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$73;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$73;->val$f:Ljava/io/File;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$73;->val$inferredPkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2439
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$73;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$73;->val$f:Ljava/io/File;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$73;->val$inferredPkg:Ljava/lang/String;

    invoke-static {p1, v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$7600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
