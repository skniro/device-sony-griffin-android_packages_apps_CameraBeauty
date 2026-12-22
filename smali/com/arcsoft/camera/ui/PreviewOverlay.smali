.class public Lcom/arcsoft/camera/ui/PreviewOverlay;
.super Landroid/view/View;
.source "PreviewOverlay.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;,
        Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;,
        Lcom/arcsoft/camera/ui/PreviewOverlay$OnPreviewTouchedListener;,
        Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;
    }
.end annotation


# static fields
.field private static final PREVIEW_ZOOM_MINIMUM_WAIT_MILLIS:J = 0x21L

.field public static final PREVIEW_ZOOM_MIN_RATIO:F = 1.0f


# instance fields
.field private mDelayZoomCallUntilMillis:J

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mOnPreviewTouchedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnPreviewTouchedListener;

.field private mOnTouchListener:Landroid/view/View$OnTouchListener;

.field private mZoomChangedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

.field private final mZoomGestureDetector:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

.field private final mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 48
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomChangedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    .line 49
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    .line 50
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mGestureDetector:Landroid/view/GestureDetector;

    .line 51
    new-instance p1, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;-><init>(Lcom/arcsoft/camera/ui/PreviewOverlay;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    const-wide/16 p1, 0x0

    .line 53
    iput-wide p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mDelayZoomCallUntilMillis:J

    .line 84
    new-instance p1, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

    invoke-direct {p1, p0}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;-><init>(Lcom/arcsoft/camera/ui/PreviewOverlay;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomGestureDetector:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomChangedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    return-object p0
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/PreviewOverlay;)J
    .locals 2

    .line 39
    iget-wide v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mDelayZoomCallUntilMillis:J

    return-wide v0
.end method

.method static synthetic access$302(Lcom/arcsoft/camera/ui/PreviewOverlay;J)J
    .locals 0

    .line 39
    iput-wide p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mDelayZoomCallUntilMillis:J

    return-wide p1
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomGestureDetector:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

    return-object p0
.end method


# virtual methods
.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 136
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 137
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 3

    .line 131
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    iget v0, p1, Landroid/graphics/RectF;->left:F

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    float-to-int v1, v1

    iget v2, p1, Landroid/graphics/RectF;->right:F

    float-to-int v2, v2

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-int p1, p1

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->layout(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz v0, :cond_0

    .line 110
    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    if-eqz v0, :cond_1

    .line 113
    invoke-interface {v0, p0, p1}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 115
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomGestureDetector:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 116
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mOnPreviewTouchedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnPreviewTouchedListener;

    if-eqz p0, :cond_2

    .line 117
    invoke-interface {p0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$OnPreviewTouchedListener;->onPreviewTouched(Landroid/view/MotionEvent;)V

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 163
    iput-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    .line 164
    iput-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mGestureDetector:Landroid/view/GestureDetector;

    .line 165
    iput-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomChangedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    return-void
.end method

.method public resetZoom()V
    .locals 1

    const/4 v0, 0x0

    .line 169
    iput-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomChangedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    return-void
.end method

.method public setGestureListener(Landroid/view/GestureDetector$OnGestureListener;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 149
    :cond_0
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mGestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method public setOnPreviewTouchedListener(Lcom/arcsoft/camera/ui/PreviewOverlay$OnPreviewTouchedListener;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mOnPreviewTouchedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnPreviewTouchedListener;

    return-void
.end method

.method public setTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mOnTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setZoom(F)V
    .locals 0

    .line 103
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->setZoom(F)V

    return-void
.end method

.method public setupZoom(FFLcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;)V
    .locals 0

    .line 98
    iput-object p3, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomChangedListener:Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    .line 99
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay;->mZoomProcessor:Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    invoke-static {p0, p1, p2}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->access$000(Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;FF)V

    return-void
.end method
