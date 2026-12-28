.class Lcom/mahaan/hook/x/a$42$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/hook/x/a$42;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mahaan/hook/x/a$42;

.field final synthetic val$ferr:Ljava/lang/String;

.field final synthetic val$ff:Lcom/mahaan/hook/x/a$FoundKey;


# direct methods
.method constructor <init>(Lcom/mahaan/hook/x/a$42;Ljava/lang/String;Lcom/mahaan/hook/x/a$FoundKey;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2150
    iput-object p1, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iput-object p2, p0, Lcom/mahaan/hook/x/a$42$1;->val$ferr:Ljava/lang/String;

    iput-object p3, p0, Lcom/mahaan/hook/x/a$42$1;->val$ff:Lcom/mahaan/hook/x/a$FoundKey;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    const-string v0, "Locked \u2014 "

    const-string v1, "Attempts left: "

    const/16 v2, 0x8

    const/4 v3, 0x1

    .line 2153
    :try_start_7
    iget-object v4, p0, Lcom/mahaan/hook/x/a$42$1;->val$ferr:Ljava/lang/String;

    const/4 v5, 0x0

    if-eqz v4, :cond_e4

    .line 2154
    iget-object v4, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v4, v4, Lcom/mahaan/hook/x/a$42;->val$spinner:Landroid/widget/ProgressBar;

    invoke-virtual {v4, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2155
    iget-object v4, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v4, v4, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2156
    iget-object v4, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v4, v4, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v6, v6, Lcom/mahaan/hook/x/a$42;->val$cfgPos:Ljava/lang/String;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2157
    const-string v4, "net"

    iget-object v6, p0, Lcom/mahaan/hook/x/a$42$1;->val$ferr:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d3

    const-string v4, "bindfail"

    iget-object v6, p0, Lcom/mahaan/hook/x/a$42$1;->val$ferr:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    goto/16 :goto_d3

    .line 2162
    :cond_3b
    sget v4, Lcom/mahaan/hook/x/a;->wrongCount:I

    add-int/2addr v4, v3

    sput v4, Lcom/mahaan/hook/x/a;->wrongCount:I

    .line 2163
    iget-object v4, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget v4, v4, Lcom/mahaan/hook/x/a$42;->val$maxAttempts:I

    sget v6, Lcom/mahaan/hook/x/a;->wrongCount:I

    sub-int/2addr v4, v6

    if-gtz v4, :cond_a2

    .line 2165
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget v1, v1, Lcom/mahaan/hook/x/a$42;->val$lockSeconds:I

    int-to-long v8, v1

    const-wide/16 v10, 0x3e8

    mul-long v8, v8, v10

    add-long/2addr v6, v8

    sput-wide v6, Lcom/mahaan/hook/x/a;->lockUntil:J

    .line 2166
    sput v5, Lcom/mahaan/hook/x/a;->wrongCount:I

    .line 2167
    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$errTv:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/mahaan/hook/x/a$42$1;->val$ferr:Ljava/lang/String;

    invoke-static {v5}, Lcom/mahaan/hook/x/a;->errorText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget v5, v5, Lcom/mahaan/hook/x/a$42;->val$lockSeconds:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " second lock hoye gelo."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2168
    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$attTv:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget v0, v0, Lcom/mahaan/hook/x/a$42;->val$lockSeconds:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "s wait koro"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_c2

    .line 2170
    :cond_a2
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$errTv:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/mahaan/hook/x/a$42$1;->val$ferr:Ljava/lang/String;

    invoke-static {v5}, Lcom/mahaan/hook/x/a;->errorText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2171
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$attTv:Landroid/widget/TextView;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2173
    :goto_c2
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$et:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2174
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$inputRow:Landroid/view/View;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->shake(Landroid/view/View;)V

    return-void

    .line 2158
    :cond_d3
    :goto_d3
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$errTv:Landroid/widget/TextView;

    const-string v1, "Internet / Rules problem \u2014 abar try koro"

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 2159
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$inputRow:Landroid/view/View;

    invoke-static {v0}, Lcom/mahaan/hook/x/a;->shake(Landroid/view/View;)V

    return-void

    .line 2179
    :cond_e4
    sput v5, Lcom/mahaan/hook/x/a;->wrongCount:I

    .line 2180
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->val$ff:Lcom/mahaan/hook/x/a$FoundKey;

    .line 2181
    invoke-static {v0}, Lcom/mahaan/hook/x/a;->saveSession(Lcom/mahaan/hook/x/a$FoundKey;)V

    .line 2182
    new-instance v1, Ljava/lang/Thread;

    new-instance v4, Lcom/mahaan/hook/x/a$42$1$1;

    invoke-direct {v4, p0, v0}, Lcom/mahaan/hook/x/a$42$1$1;-><init>(Lcom/mahaan/hook/x/a$42$1;Lcom/mahaan/hook/x/a$FoundKey;)V

    invoke-direct {v1, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 2186
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 2188
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/hook/x/a$42$1$2;

    invoke-direct {v1, p0}, Lcom/mahaan/hook/x/a$42$1$2;-><init>(Lcom/mahaan/hook/x/a$42$1;)V

    const-wide/16 v4, 0x28a

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2199
    sget-object v0, Lcom/mahaan/hook/x/a;->H:Landroid/os/Handler;

    new-instance v1, Lcom/mahaan/hook/x/a$42$1$3;

    invoke-direct {v1, p0}, Lcom/mahaan/hook/x/a$42$1$3;-><init>(Lcom/mahaan/hook/x/a$42$1;)V

    const-wide/16 v4, 0x546

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_110
    .catchall {:try_start_7 .. :try_end_110} :catchall_111

    return-void

    .line 2212
    :catchall_111
    :try_start_111
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$spinner:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2213
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2214
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$unlockBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v1, v1, Lcom/mahaan/hook/x/a$42;->val$cfgPos:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_12a
    .catchall {:try_start_111 .. :try_end_12a} :catchall_12a

    .line 2217
    :catchall_12a
    iget-object v0, p0, Lcom/mahaan/hook/x/a$42$1;->this$0:Lcom/mahaan/hook/x/a$42;

    iget-object v0, v0, Lcom/mahaan/hook/x/a$42;->val$errTv:Landroid/widget/TextView;

    const-string v1, "Kichu ekta problem holo, abar try koro."

    invoke-static {v0, v1}, Lcom/mahaan/hook/x/a;->setErr(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
