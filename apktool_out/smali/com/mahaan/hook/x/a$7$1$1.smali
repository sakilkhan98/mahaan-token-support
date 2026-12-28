.class Lcom/mahaan/hook/x/a$7$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$7$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mahaan/hook/x/a$7$1;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$7$1;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 670
    iput-object p1, p0, Lcom/mahaan/hook/x/a$7$1$1;->this$1:Lcom/mahaan/hook/x/a$7$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 671
    invoke-static {}, Lcom/mahaan/hook/x/a;->contactUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->openLink(Ljava/lang/String;)V

    return-void
.end method
