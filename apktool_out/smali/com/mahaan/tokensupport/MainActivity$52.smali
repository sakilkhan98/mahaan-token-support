.class Lcom/mahaan/tokensupport/MainActivity$52;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity;->refreshGuidedCard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/tokensupport/MainActivity;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;)V
    .locals 0

    .line 1742
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$52;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1745
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$52;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/mahaan/tokensupport/MainActivity;->access$1600(Lcom/mahaan/tokensupport/MainActivity;I)V

    return-void
.end method
