.class Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;
.super Landroid/view/ScaleGestureDetector;
.source "PreviewOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/PreviewOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomGestureDetector"
.end annotation


# instance fields
.field private mDeltaX:F

.field private mDeltaY:F

.field final synthetic this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/ui/PreviewOverlay;)V
    .locals 1

    .line 179
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    .line 180
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$100(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    return-void
.end method


# virtual methods
.method public getAngle()F
    .locals 4

    .line 199
    iget v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->mDeltaY:F

    neg-float v0, v0

    float-to-double v0, v0

    iget p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->mDeltaX:F

    float-to-double v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 185
    iget-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 187
    :cond_0
    invoke-super {p0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 188
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    .line 189
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v4

    sub-float/2addr v2, v4

    iput v2, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->mDeltaY:F

    .line 190
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p1

    sub-float/2addr v2, p1

    iput v2, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->mDeltaX:F

    :cond_1
    return v0
.end method
