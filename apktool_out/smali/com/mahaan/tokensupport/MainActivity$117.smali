.class Lcom/mahaan/tokensupport/MainActivity$117;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->checkMainUninstallCompleted(Ljava/lang/String;ILjava/io/File;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$chainedApk:Ljava/io/File;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3987
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$117;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$117;->val$chainedApk:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3990
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$117;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$117;->val$chainedApk:Ljava/io/File;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$9600(Lcom/mahaan/tokensupport/MainActivity;Ljava/io/File;)V

    return-void
.end method
