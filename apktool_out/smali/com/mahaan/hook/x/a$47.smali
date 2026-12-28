.class Lcom/mahaan/hook/x/a$47;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a;->enterHome(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$urlEt:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2452
    iput-object p1, p0, Lcom/mahaan/hook/x/a$47;->val$urlEt:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$47;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 2454
    iget-object p1, p0, Lcom/mahaan/hook/x/a$47;->val$urlEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-nez p1, :cond_b

    const-string p1, ""

    goto :goto_19

    :cond_b
    iget-object p1, p0, Lcom/mahaan/hook/x/a$47;->val$urlEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2455
    :goto_19
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_25

    const-string p1, "URL likho"

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    return-void

    .line 2456
    :cond_25
    sget-object v0, Lcom/mahaan/hook/x/a;->sp:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    sget-object v1, Lcom/mahaan/hook/x/a;->K_URL_OVERRIDE:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2457
    const-string p1, "Firebase URL save holo"

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->toast(Ljava/lang/String;)V

    .line 2458
    iget-object p1, p0, Lcom/mahaan/hook/x/a$47;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/mahaan/hook/x/a;->showSplash(Landroid/app/Activity;)V

    .line 2459
    iget-object p1, p0, Lcom/mahaan/hook/x/a$47;->val$a:Landroid/app/Activity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mahaan/hook/x/a;->fetchAndProceed(Landroid/app/Activity;Z)V

    return-void
.end method
