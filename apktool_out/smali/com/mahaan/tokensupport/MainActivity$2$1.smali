.class Lcom/mahaan/tokensupport/MainActivity$2$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$2;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$2;

.field final synthetic val$apkFile:Ljava/io/File;

.field final synthetic val$cPkg:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$2;Ljava/lang/String;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 294
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$2;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2$1;->val$cPkg:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$2$1;->val$apkFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 297
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$2$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$2;

    iget-object p1, p1, Lcom/mahaan/tokensupport/MainActivity$2;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$2$1;->val$cPkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$2$1;->val$apkFile:Ljava/io/File;

    const/16 v0, 0x3ef

    invoke-static {p1, p2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method
