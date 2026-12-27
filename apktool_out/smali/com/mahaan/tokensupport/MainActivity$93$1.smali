.class Lcom/mahaan/tokensupport/MainActivity$93$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/MainActivity$93;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/tokensupport/MainActivity$93;


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity$93;)V
    .locals 0

    .line 3219
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$93$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$93;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3222
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$93$1;->this$1:Lcom/mahaan/tokensupport/MainActivity$93;

    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$93;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$93;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {p1, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$8700(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void
.end method
