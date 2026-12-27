.class public final Lcom/mahaan/tokensupport/UiKit$SearchBar;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/UiKit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SearchBar"
.end annotation


# instance fields
.field public final clearBtn:Landroid/view/View;

.field public final container:Landroid/widget/LinearLayout;

.field public final input:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/mahaan/tokensupport/UiKit$SearchBar;->container:Landroid/widget/LinearLayout;

    .line 68
    iput-object p2, p0, Lcom/mahaan/tokensupport/UiKit$SearchBar;->input:Landroid/widget/EditText;

    .line 69
    iput-object p3, p0, Lcom/mahaan/tokensupport/UiKit$SearchBar;->clearBtn:Landroid/view/View;

    return-void
.end method
