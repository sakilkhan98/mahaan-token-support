.class Lcom/mahaan/tokensupport/MainActivity$88;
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

.field final synthetic val$isUnpatched:Z


# direct methods
.method public constructor <init>(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3032
    iput-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$88;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iput-boolean p3, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$isUnpatched:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 3035
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$88;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$3300(Lcom/mahaan/tokensupport/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 3036
    iget-object p1, p0, Lcom/mahaan/tokensupport/MainActivity$88;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sel_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v2, v2, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Lcom/mahaan/tokensupport/TokenVault;->safeGetBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 3037
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$88;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {v0}, Lcom/mahaan/tokensupport/MainActivity;->access$2700(Lcom/mahaan/tokensupport/MainActivity;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object v1, v1, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3038
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$88;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    invoke-static {p0}, Lcom/mahaan/tokensupport/MainActivity;->access$2400(Lcom/mahaan/tokensupport/MainActivity;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mahaan/tokensupport/MainActivity;->access$2500(Lcom/mahaan/tokensupport/MainActivity;Ljava/util/List;)V

    return-void

    .line 3039
    :cond_0
    iget-boolean p1, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$isUnpatched:Z

    .line 3042
    iget-object v0, p0, Lcom/mahaan/tokensupport/MainActivity$88;->this$0:Lcom/mahaan/tokensupport/MainActivity;

    if-eqz p1, :cond_1

    .line 3040
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$7500(Lcom/mahaan/tokensupport/MainActivity;Lcom/mahaan/tokensupport/AppScanner$AppEntry;)V

    return-void

    .line 3042
    :cond_1
    iget-object p0, p0, Lcom/mahaan/tokensupport/MainActivity$88;->val$entry:Lcom/mahaan/tokensupport/AppScanner$AppEntry;

    iget-object p0, p0, Lcom/mahaan/tokensupport/AppScanner$AppEntry;->packageName:Ljava/lang/String;

    invoke-static {v0, p0}, Lcom/mahaan/tokensupport/MainActivity;->access$6300(Lcom/mahaan/tokensupport/MainActivity;Ljava/lang/String;)V

    return-void
.end method
