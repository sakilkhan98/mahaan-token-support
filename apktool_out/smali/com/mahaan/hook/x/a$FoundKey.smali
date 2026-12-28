.class final Lcom/mahaan/hook/x/a$FoundKey;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/hook/x/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FoundKey"
.end annotation


# instance fields
.field canonical:Ljava/lang/String;

.field obj:Lorg/json/JSONObject;

.field trialRecordFound:Z

.field trialStartedAt:J

.field typed:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 895
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
