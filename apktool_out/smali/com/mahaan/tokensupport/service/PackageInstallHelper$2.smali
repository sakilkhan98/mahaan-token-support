.class Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/service/PackageInstallHelper;->installApkOrBundle(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$appCtx:Landroid/content/Context;

.field final synthetic val$expectedPkgHint:Ljava/lang/String;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;->val$appCtx:Landroid/content/Context;

    iput-object p2, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;->val$expectedPkgHint:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;->val$appCtx:Landroid/content/Context;

    iget-object v1, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;->val$file:Ljava/io/File;

    iget-object p0, p0, Lcom/mahaan/tokensupport/service/PackageInstallHelper$2;->val$expectedPkgHint:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/mahaan/tokensupport/service/PackageInstallHelper;->access$300(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
