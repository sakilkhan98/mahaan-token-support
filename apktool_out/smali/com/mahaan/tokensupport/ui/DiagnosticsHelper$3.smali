.class Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->inspectExternalApkUri(Landroid/app/Activity;Landroid/net/Uri;Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$openListener:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;

.field final synthetic val$studioBtn:Landroid/widget/Button;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Landroid/net/Uri;Landroid/app/AlertDialog;Landroid/widget/Button;Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 122
    iput-object p1, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    iput-object p2, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$dlg:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$studioBtn:Landroid/widget/Button;

    iput-object p5, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$openListener:Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$OnOpenInStudioListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 125
    const-string v0, " ("

    const-string v1, ")\n"

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "xray_probe_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 130
    :try_start_0
    iget-object v4, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$uri:Landroid/net/Uri;

    invoke-static {v4, v5}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$200(Landroid/app/Activity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    .line 131
    iget-object v5, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    iget-object v6, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$uri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 132
    :try_start_1
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v5, :cond_15

    const v7, 0x8000

    .line 134
    :try_start_2
    new-array v7, v7, [B

    .line 136
    :goto_0
    invoke-virtual {v5, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, 0x0

    if-ltz v8, :cond_0

    invoke-virtual {v6, v7, v9, v8}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_5

    .line 137
    :cond_0
    :try_start_3
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 138
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 140
    invoke-static {v2}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->isSplitBundleFile(Ljava/io/File;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    .line 142
    new-instance v7, Ljava/io/File;

    iget-object v9, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "xray_bundle_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 143
    :try_start_5
    invoke-static {v2, v7}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->unpackBundle(Ljava/io/File;Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;

    move-result-object v9

    .line 144
    iget-object v10, v9, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->baseApk:Ljava/io/File;

    .line 145
    iget-object v9, v9, Lcom/mahaan/tokensupport/patcher/ApkPatcher$BundleSources;->splitApks:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    move-object v11, v10

    move v10, v9

    move v9, v8

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v3, v7

    goto/16 :goto_9

    :catchall_2
    move-exception v0

    goto/16 :goto_9

    :cond_1
    move-object v11, v2

    move-object v7, v3

    move v10, v9

    .line 148
    :goto_1
    iget-object v12, p0, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;->val$activity:Landroid/app/Activity;

    .line 149
    invoke-virtual {v12}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v12

    invoke-static {v11, v12, v8}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->inspect(Ljava/io/File;Landroid/content/pm/PackageManager;Z)Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;

    move-result-object v8

    if-nez v9, :cond_2

    .line 151
    invoke-static {v11}, Lcom/mahaan/tokensupport/patcher/ApkPatcher;->verifyBuiltApk(Ljava/io/File;)Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;

    move-result-object v3

    .line 153
    :cond_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 154
    const-string v12, "File: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_3

    .line 155
    const-string v4, "Format: Split Bundle (base + "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " splits)\n"

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_3
    const-string v4, "Package: "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "?"

    goto :goto_2

    :cond_4
    iget-object v4, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->packageName:Ljava/lang/String;

    :goto_2
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 157
    const-string v5, "Version: "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionName:Ljava/lang/String;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->versionCode:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 158
    const-string v0, "SDK: min "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->minSdkVersion:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " / target "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->targetSdkVersion:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 159
    const-string v0, "DEX Count: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexCount:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " (DEX "

    .line 160
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->dexBytes:J

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", Libs "

    .line 161
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->libBytes:J

    invoke-static {v5, v6}, Lcom/mahaan/tokensupport/UiKit;->formatMb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abis:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 163
    const-string v0, "ABIs: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->abis:Ljava/util/Set;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 165
    :cond_5
    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 166
    const-string v0, "Signer SHA-256: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->origCertSha256:Ljava/lang/String;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "...\n"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-eqz v3, :cond_9

    .line 169
    const-string v0, "Signatures: v2="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV2:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const-string v1, "no"

    const-string v5, "OK"

    if-eqz v0, :cond_7

    move-object v0, v5

    goto :goto_3

    :cond_7
    move-object v0, v1

    :goto_3
    :try_start_6
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 v3="

    .line 170
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, v3, Lcom/mahaan/tokensupport/patcher/ApkPatcher$VerifyReport;->sigV3:Z

    if-eqz v0, :cond_8

    move-object v1, v5

    :cond_8
    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 172
    :cond_9
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV12:Z

    if-eqz v0, :cond_a

    const-string v0, "MAHAAN_HOOK_V12 \u2713"

    goto :goto_4

    .line 173
    :cond_a
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV11:Z

    if-eqz v0, :cond_b

    const-string v0, "MAHAAN_HOOK_V11 (V12 update available)"

    goto :goto_4

    .line 174
    :cond_b
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV10:Z

    if-eqz v0, :cond_c

    const-string v0, "MAHAAN_HOOK_V10 (V12 available)"

    goto :goto_4

    .line 175
    :cond_c
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV9:Z

    if-eqz v0, :cond_d

    const-string v0, "MAHAAN_HOOK_V9 (V12 available)"

    goto :goto_4

    .line 176
    :cond_d
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHookV8:Z

    if-eqz v0, :cond_e

    const-string v0, "MAHAAN_HOOK_V8 (V12 available)"

    goto :goto_4

    .line 177
    :cond_e
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasMahaanHook:Z

    if-eqz v0, :cond_f

    const-string v0, "Older Hook (Update needed)"

    goto :goto_4

    :cond_f
    const-string v0, "Not Patched"

    .line 178
    :goto_4
    const-string v1, "Hook Status: "

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (~"

    .line 179
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->estimatedHookTargets:I

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " hook sites)\n"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    .line 181
    const-string v0, "Auth Stack: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->authStackSummary:Ljava/lang/String;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 183
    :cond_10
    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    .line 184
    const-string v0, "OAuth Client ID:\n  "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n  "

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->clientIds:Ljava/util/List;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 186
    :cond_11
    iget-boolean v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->hasVmpProtection:Z

    if-eqz v0, :cond_12

    .line 187
    const-string v0, "\nWARNING: "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->protectionReason:Ljava/lang/String;

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 189
    :cond_12
    iget-object v0, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 190
    const-string v0, "\nConflicts with installed apps:\n\u2022 "

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\u2022 "

    iget-object v1, v8, Lcom/mahaan/tokensupport/patcher/ApkPatcher$InspectionResult;->installedConflicts:Ljava/util/List;

    .line 191
    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    :cond_13
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-static {}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v3, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;

    invoke-direct {v3, p0, v0}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$1;-><init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 215
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_14

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_14
    if-eqz v7, :cond_18

    .line 216
    invoke-static {v7}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$300(Ljava/io/File;)V

    return-void

    :catchall_3
    move-exception v0

    goto :goto_7

    .line 133
    :cond_15
    :try_start_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot open file"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 131
    :goto_5
    :try_start_8
    invoke-virtual {v6}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v1

    :try_start_9
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :goto_7
    if-eqz v5, :cond_16

    :try_start_a
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_8

    :catchall_5
    move-exception v1

    :try_start_b
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16
    :goto_8
    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 206
    :goto_9
    :try_start_c
    invoke-static {}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$100()Landroid/os/Handler;

    move-result-object v1

    new-instance v4, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;

    invoke-direct {v4, p0, v0}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3$2;-><init>(Lcom/mahaan/tokensupport/ui/DiagnosticsHelper$3;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 215
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_17

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_17
    if-eqz v3, :cond_18

    .line 216
    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$300(Ljava/io/File;)V

    :cond_18
    return-void

    :catchall_6
    move-exception p0

    .line 215
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_19
    if-eqz v3, :cond_1a

    .line 216
    invoke-static {v3}, Lcom/mahaan/tokensupport/ui/DiagnosticsHelper;->access$300(Ljava/io/File;)V

    .line 217
    :cond_1a
    throw p0
.end method
