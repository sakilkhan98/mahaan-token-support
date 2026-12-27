.class final Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "XmlChunk"
.end annotation


# instance fields
.field attrSize:I

.field attrStart:I

.field attrs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$Attr;",
            ">;"
        }
    .end annotation
.end field

.field classIndex:I

.field comment:I

.field elemName:I

.field elemNs:I

.field extra:[B

.field headerSize:I

.field idIndex:I

.field lineNumber:I

.field prefix:I

.field styleIndex:I

.field type:I

.field uri:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$1;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Lcom/mahaan/tokensupport/patcher/AxmlBinaryEditor$XmlChunk;-><init>()V

    return-void
.end method
