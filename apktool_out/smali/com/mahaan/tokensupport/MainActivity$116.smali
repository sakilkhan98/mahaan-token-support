.class Lcom/mahaan/tokensupport/MainActivity$116;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->installApkWithConflictGuard(Ljava/io/File;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$apkOrBundle:Ljava/io/File;

.field final synthetic val$conflict:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3914
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$116;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$116;->val$conflict:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iput-object p3, p0, Lcom/mahaan/tokensupport/MainActivity$116;->val$apkOrBundle:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 3917
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$116;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$116;->val$conflict:Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;

    iget-object p2, p2, Lcom/mahaan/tokensupport/service/PackageInstallHelper$InstallConflict;->conflictPkg:Ljava/lang/String;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$116;->val$apkOrBundle:Ljava/io/File;

    const/16 v0, 0x3ef

    invoke-static {p1, p2, p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1000(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;Ljava/io/File;I)V

    return-void
.end method
