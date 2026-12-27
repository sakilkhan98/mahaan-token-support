.class Lcom/mahaan/tokensupport/AppPickerDialog$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/AppPickerDialog;->showLoadedDialog(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/lang/Runnable;Lcom/mahaan/tokensupport/AppPickerDialog$Callback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$applyFilter:Ljava/lang/Runnable;

.field final synthetic val$hideShielded:[Z

.field final synthetic val$prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>([ZLandroid/content/SharedPreferences;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 211
    iput-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$5;->val$hideShielded:[Z

    iput-object p2, p0, Lcom/mahaan/tokensupport/AppPickerDialog$5;->val$prefs:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lcom/mahaan/tokensupport/AppPickerDialog$5;->val$applyFilter:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 214
    iget-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$5;->val$hideShielded:[Z

    const/4 v0, 0x0

    aput-boolean p2, p1, v0

    .line 215
    iget-object p1, p0, Lcom/mahaan/tokensupport/AppPickerDialog$5;->val$prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hide_shielded"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 216
    iget-object p0, p0, Lcom/mahaan/tokensupport/AppPickerDialog$5;->val$applyFilter:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
