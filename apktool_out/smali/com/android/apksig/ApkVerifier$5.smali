.class public final synthetic Lcom/android/apksig/ApkVerifier$5;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/android/apksig/ApkVerifier$5;->$r8$classId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    iget p0, p0, Lcom/android/apksig/ApkVerifier$5;->$r8$classId:I

    packed-switch p0, :pswitch_data_0

    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;

    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassPool;->$r8$lambda$b-Plx3iQXMCABFSyNBxmOmQ4oD4(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderMethodParameter;)Lcom/android/tools/smali/dexlib2/writer/builder/BuilderStringReference;

    move-result-object p0

    return-object p0

    :pswitch_0
    check-cast p1, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;

    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/writer/builder/BuilderClassDef;->$r8$lambda$mXBPMyBn8tWMwaGpKxI8vxwsKvo(Lcom/android/tools/smali/dexlib2/writer/builder/BuilderTypeReference;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p1, Ljava/lang/Class;

    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/analysis/reflection/ReflectionClassDef;->$r8$lambda$8iHSuP4gZphikNHbH6xrBphT4JA(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p1, Lcom/android/tools/smali/dexlib2/analysis/AnalyzedInstruction;

    invoke-static {p1}, Lcom/android/tools/smali/dexlib2/analysis/MethodAnalyzer;->$r8$lambda$Gg8L6iTK9Rx3UYmeJvnOBFsACyQ(Lcom/android/tools/smali/dexlib2/analysis/AnalyzedInstruction;)Lcom/android/tools/smali/dexlib2/iface/instruction/Instruction;

    move-result-object p0

    return-object p0

    :pswitch_3
    check-cast p1, Lcom/android/apksig/internal/util/Pair;

    invoke-virtual {p1}, Lcom/android/apksig/internal/util/Pair;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0

    :pswitch_4
    check-cast p1, Lcom/android/apksig/KeyConfig$Kms;

    invoke-static {p1}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->$r8$lambda$H8UzdMGL2zkDAQ0YTaa0h_FxZLk(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    :pswitch_5
    check-cast p1, Lcom/android/apksig/KeyConfig$Jca;

    invoke-static {p1}, Lcom/android/apksig/SigningCertificateLineage$SignerConfig;->$r8$lambda$4sahHIHbNUedzpGLfO36nqv2WZo(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    :pswitch_6
    check-cast p1, Lcom/android/apksig/KeyConfig$Kms;

    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->$r8$lambda$Iabf1jlYc9SzWcUxBbr2moH5vRk(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    :pswitch_7
    check-cast p1, Lcom/android/apksig/KeyConfig$Jca;

    invoke-static {p1}, Lcom/android/apksig/DefaultApkSignerEngine$SignerConfig;->$r8$lambda$St526pU1zTWoUwuROugyLTK26Qs(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    :pswitch_8
    check-cast p1, Lcom/android/apksig/KeyConfig$Kms;

    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig;->$r8$lambda$xtq72FlCcx2jCXbHba_FdYeN9CI(Lcom/android/apksig/KeyConfig$Kms;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    :pswitch_9
    check-cast p1, Lcom/android/apksig/KeyConfig$Jca;

    invoke-static {p1}, Lcom/android/apksig/ApkSigner$SignerConfig;->$r8$lambda$-0CT6ve0B_yEDHqrZGPb3MsE0Ns(Lcom/android/apksig/KeyConfig$Jca;)Ljava/security/PrivateKey;

    move-result-object p0

    return-object p0

    :pswitch_a
    check-cast p1, Lcom/android/apksig/ApkVerifier$IssueWithParams;

    invoke-static {p1}, Lcom/android/apksig/ApkVerifier;->$r8$lambda$VtgAJSN_RG_sNagRiCMpfc2SJKY(Lcom/android/apksig/ApkVerifier$IssueWithParams;)Lcom/android/apksig/ApkVerifier$Issue;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
