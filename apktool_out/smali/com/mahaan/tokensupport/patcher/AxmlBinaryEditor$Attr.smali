.class final Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Attr"
.end annotation


# instance fields
.field data:I

.field name:I

.field ns:I

.field rawValue:I

.field typeAndSize:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V
    .locals 0

    .line 88
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;-><init>()V

    return-void
.end method
