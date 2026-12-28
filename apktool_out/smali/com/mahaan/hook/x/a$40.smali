.class Lcom/mahaan/hook/x/a$40;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->showLogin(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$d:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Landroid/app/Dialog;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2017
    iput-object p1, p0, Lcom/mahaan/hook/x/a$40;->val$d:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 2020
    sget-object p1, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/mahaan/hook/x/a$40;->val$d:Landroid/app/Dialog;

    if-ne p1, v0, :cond_e

    const/4 p1, 0x0

    .line 2021
    sput-object p1, Lcom/mahaan/hook/x/a;->showing:Landroid/app/Dialog;

    const/4 v0, 0x0

    .line 2022
    sput-boolean v0, Lcom/mahaan/hook/x/a;->loginShowing:Z

    .line 2023
    sput-object p1, Lcom/mahaan/hook/x/a;->loginEtRef:Landroid/widget/EditText;

    :cond_e
    return-void
.end method
