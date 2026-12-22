.class Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;
.super Ljava/lang/Object;
.source "PreviewOverlay.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arcsoft/camera/ui/PreviewOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ZoomProcessor"
.end annotation


# static fields
.field private static final PREVIEW_ZOOM_UI_DONUT:F = 0.25f

.field private static final PREVIEW_ZOOM_UI_SIZE:F = 0.8f

.field private static final mMinZoomRatio:F = 1.0f


# instance fields
.field private mCurrentZoomRatio:F

.field private final mDrawPaint:Landroid/graphics/Paint;

.field private mFingerAngle:D

.field private mMaxZoomRatio:F

.field private mPreviewInnerRadius:F

.field private mPreviewOuterRadius:F

.field private mSpaceCenterX:I

.field private mSpaceCenterY:I

.field private final mVisible:Z

.field private final mZoomStroke:I

.field final synthetic this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;


# direct methods
.method public constructor <init>(Lcom/arcsoft/camera/ui/PreviewOverlay;)V
    .locals 1

    .line 223
    iput-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mVisible:Z

    .line 224
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f070452

    .line 225
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mZoomStroke:I

    .line 226
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mDrawPaint:Landroid/graphics/Paint;

    const/4 p0, 0x1

    .line 227
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 p0, -0x1

    .line 228
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setColor(I)V

    .line 229
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    int-to-float p0, p1

    .line 230
    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 231
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;FF)V
    .locals 0

    .line 206
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->setupZoom(FF)V

    return-void
.end method

.method private setupZoom(FF)V
    .locals 0

    .line 315
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->setZoomMax(F)V

    .line 316
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->setZoom(F)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 0

    return-void
.end method

.method public layout(IIII)V
    .locals 0

    sub-int/2addr p4, p2

    .line 244
    div-int/lit8 p4, p4, 0x2

    iput p4, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mSpaceCenterY:I

    sub-int/2addr p3, p1

    .line 245
    div-int/lit8 p3, p3, 0x2

    iput p3, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mSpaceCenterX:I

    .line 247
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p2}, Lcom/arcsoft/camera/ui/PreviewOverlay;->getHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float/2addr p1, p2

    const p2, 0x3f4ccccd    # 0.8f

    mul-float/2addr p1, p2

    .line 248
    iput p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mPreviewOuterRadius:F

    const/high16 p2, 0x3e800000    # 0.25f

    mul-float/2addr p1, p2

    .line 249
    iput p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mPreviewInnerRadius:F

    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4

    .line 270
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    .line 271
    iget v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    const v1, 0x3ea8f5c3    # 0.33f

    add-float/2addr v0, v1

    mul-float/2addr v0, p1

    mul-float/2addr v0, p1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    const/high16 p1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, p1

    if-gez v0, :cond_0

    .line 273
    iput p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    .line 275
    :cond_0
    iget p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    iget v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mMaxZoomRatio:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 276
    iput v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    .line 279
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 280
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$300(Lcom/arcsoft/camera/ui/PreviewOverlay;)J

    move-result-wide v2

    cmp-long p1, v0, v2

    if-lez p1, :cond_3

    .line 281
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 282
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    iget v2, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    invoke-interface {p1, v2}, Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;->onZoomValueChanged(F)V

    .line 284
    :cond_2
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    const-wide/16 v2, 0x21

    add-long/2addr v0, v2

    invoke-static {p1, v0, v1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$302(Lcom/arcsoft/camera/ui/PreviewOverlay;J)J

    .line 286
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$400(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->getAngle()F

    move-result p1

    float-to-double v0, p1

    iput-wide v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mFingerAngle:D

    .line 287
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->invalidate()V

    const/4 p0, 0x1

    return p0
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 2

    .line 294
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 297
    :cond_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 298
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;->onZoomStart()V

    .line 300
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$400(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomGestureDetector;->getAngle()F

    move-result p1

    float-to-double v0, p1

    iput-wide v0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mFingerAngle:D

    .line 301
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->invalidate()V

    const/4 p0, 0x1

    return p0
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 0

    .line 308
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 309
    iget-object p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay;->access$200(Lcom/arcsoft/camera/ui/PreviewOverlay;)Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/arcsoft/camera/ui/PreviewOverlay$OnZoomChangedListener;->onZoomEnd()V

    .line 311
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->this$0:Lcom/arcsoft/camera/ui/PreviewOverlay;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/PreviewOverlay;->invalidate()V

    return-void
.end method

.method public setZoom(F)V
    .locals 0

    .line 239
    iput p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mCurrentZoomRatio:F

    return-void
.end method

.method public setZoomMax(F)V
    .locals 0

    .line 235
    iput p1, p0, Lcom/arcsoft/camera/ui/PreviewOverlay$ZoomProcessor;->mMaxZoomRatio:F

    return-void
.end method
