.class Lcom/mahaan/tokensupport/MainActivity$96;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->populateTargets(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;

.field final synthetic val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3280
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$96;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$96;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 3283
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$96;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$96;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$6300(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
