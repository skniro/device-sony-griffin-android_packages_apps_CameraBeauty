.class public Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;
.super Landroid/view/TextureView;
.source "CaptureFeedbackView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$ThreadFactoryImpl;,
        Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;,
        Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;,
        Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;
    }
.end annotation


# static fields
.field private static final DRAW_INTERVAL_MILLIS:J = 0x21L


# instance fields
.field private mAnimation:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;

.field private mAnimationElapsedTimeCount:Lcom/arcsoft/camera/utils/ReferenceClock;

.field private mCanvas:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

.field private mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private mIsAnimationRequested:Z

.field private mScheduledFuture:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field

.field private mSetInvisibleTask:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 33
    invoke-direct {p0, p1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 34
    new-instance p1, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mSetInvisibleTask:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;

    .line 35
    new-instance p1, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    invoke-direct {p1, p0, v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mCanvas:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    .line 36
    invoke-virtual {p0, p0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 37
    new-instance p1, Lcom/arcsoft/camera/utils/ReferenceClock;

    invoke-direct {p1}, Lcom/arcsoft/camera/utils/ReferenceClock;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mAnimationElapsedTimeCount:Lcom/arcsoft/camera/utils/ReferenceClock;

    .line 38
    new-instance p1, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$ThreadFactoryImpl;

    invoke-direct {p1, v0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$ThreadFactoryImpl;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V

    invoke-static {p1}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mCanvas:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$AnimationCanvas;

    return-object p0
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mAnimation:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;

    return-object p0
.end method

.method static synthetic access$600(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/utils/ReferenceClock;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mAnimationElapsedTimeCount:Lcom/arcsoft/camera/utils/ReferenceClock;

    return-object p0
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mSetInvisibleTask:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$SetInvisibleTask;

    return-object p0
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;)Ljava/util/concurrent/ScheduledFuture;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mScheduledFuture:Ljava/util/concurrent/ScheduledFuture;

    return-object p0
.end method


# virtual methods
.method public onPause()V
    .locals 0

    return-void
.end method

.method public onResume()V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 7

    .line 78
    iget-boolean p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mIsAnimationRequested:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 80
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mIsAnimationRequested:Z

    .line 81
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;

    const/4 p1, 0x0

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x21

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mScheduledFuture:Ljava/util/concurrent/ScheduledFuture;

    :cond_0
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public release()V
    .locals 0

    return-void
.end method

.method public start(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;)V
    .locals 7

    .line 62
    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mAnimation:Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackAnimation;

    .line 63
    iget-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mAnimationElapsedTimeCount:Lcom/arcsoft/camera/utils/ReferenceClock;

    invoke-virtual {p1}, Lcom/arcsoft/camera/utils/ReferenceClock;->start()V

    const/4 p1, 0x0

    .line 64
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->setVisibility(I)V

    .line 65
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->isAvailable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 67
    iget-object v0, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;

    const/4 p1, 0x0

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$DrawFrameTask;-><init>(Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView$1;)V

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x21

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mScheduledFuture:Ljava/util/concurrent/ScheduledFuture;

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 72
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/capturefeedback/CaptureFeedbackView;->mIsAnimationRequested:Z

    return-void
.end method
