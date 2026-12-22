.class Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;
.super Ljava/lang/Object;
.source "PreviewBufferManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DebugInfo"
.end annotation


# instance fields
.field private consumeTimeStamp:J

.field private copyTime:I

.field private produceTimeStamp:J

.field private sdkInterval:I

.field private sdkTime:I

.field final synthetic this$0:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

.field private used:I


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;)V
    .locals 2

    .line 40
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->this$0:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 41
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->copyTime:I

    .line 42
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->sdkTime:I

    .line 43
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->sdkInterval:I

    .line 44
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->used:I

    const-wide/16 v0, 0x0

    .line 45
    iput-wide v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->produceTimeStamp:J

    .line 46
    iput-wide v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->consumeTimeStamp:J

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;-><init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->copyTime:I

    return p0
.end method

.method static synthetic access$1002(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->copyTime:I

    return p1
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->sdkTime:I

    return p0
.end method

.method static synthetic access$1102(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->sdkTime:I

    return p1
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->sdkInterval:I

    return p0
.end method

.method static synthetic access$1202(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->sdkInterval:I

    return p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->used:I

    return p0
.end method

.method static synthetic access$702(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->used:I

    return p1
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->produceTimeStamp:J

    return-wide v0
.end method

.method static synthetic access$802(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;J)J
    .locals 0

    .line 33
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->produceTimeStamp:J

    return-wide p1
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;)J
    .locals 2

    .line 33
    iget-wide v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->consumeTimeStamp:J

    return-wide v0
.end method

.method static synthetic access$902(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;J)J
    .locals 0

    .line 33
    iput-wide p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$DebugInfo;->consumeTimeStamp:J

    return-wide p1
.end method
