.class Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;
.super Ljava/lang/Thread;
.source "PreviewBufferManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CousumeThread"
.end annotation


# instance fields
.field private mRunning:Z

.field final synthetic this$0:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;


# direct methods
.method private constructor <init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->this$0:Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    const-string p1, "CousumeThread"

    .line 76
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 73
    iput-boolean p1, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->mRunning:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$1;)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;-><init>(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;)V

    return-void
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->stopRunning()V

    return-void
.end method

.method private stopRunning()V
    .locals 1

    const/4 v0, 0x0

    .line 80
    iput-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->mRunning:Z

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 85
    :goto_0
    iget-boolean v0, p0, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager$CousumeThread;->mRunning:Z

    if-eqz v0, :cond_0

    .line 86
    invoke-static {}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->getInstance()Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;

    move-result-object v0

    invoke-static {v0}, Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;->access$200(Lcom/arcsoft/camera/systemmgr/PreviewBufferManager;)V

    goto :goto_0

    :cond_0
    return-void
.end method
