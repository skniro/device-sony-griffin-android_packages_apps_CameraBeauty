.class public Lcom/arcsoft/camera/TextureViewHelper;
.super Ljava/lang/Object;
.source "TextureViewHelper.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;
.implements Landroid/view/View$OnLayoutChangeListener;


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field public static final MATCH_SCREEN:F = 0.0f

.field private static final UNSET:I = -0x1


# instance fields
.field private final mArcCameraProvider:Lcom/arcsoft/camera/app/CameraProvider;

.field private mAspectRatio:F

.field private final mAspectRatioChangedListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mCameraPreviewArea:Landroid/graphics/RectF;

.field private mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

.field private mIsAutoAdjustTransform:Z

.field private mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

.field private final mPreviewSizeChangedListenerList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mPreviewTextureView:Landroid/view/TextureView;

.field private mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

.field private mTextureHeight:I

.field private mTextureViewOrientation:I

.field private mTextureWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 25
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "TexViewHelper"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/view/TextureView;Lcom/arcsoft/camera/CaptureLayoutHelper;Lcom/arcsoft/camera/app/CameraProvider;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mIsAutoAdjustTransform:Z

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    .line 31
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 32
    iput v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    .line 33
    iput v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureViewOrientation:I

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    .line 39
    iput-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewSizeChangedListenerList:Ljava/util/List;

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatioChangedListenerList:Ljava/util/List;

    .line 45
    iput-object p3, p0, Lcom/arcsoft/camera/TextureViewHelper;->mArcCameraProvider:Lcom/arcsoft/camera/app/CameraProvider;

    .line 46
    iput-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    .line 47
    invoke-virtual {p1, p0}, Landroid/view/TextureView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 48
    invoke-virtual {p1, p0}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 49
    iput-object p2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    return-void
.end method

.method private onAspectRatioChanged()V
    .locals 3

    .line 115
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/CaptureLayoutHelper;->onPreviewAspectRatioChanged(F)V

    .line 116
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatioChangedListenerList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;

    .line 117
    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    invoke-interface {v1, v2}, Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;->onPreviewAspectRatioChanged(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 3

    .line 234
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewSizeChangedListenerList:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 237
    iget-object v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    new-instance v2, Lcom/arcsoft/camera/TextureViewHelper$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/arcsoft/camera/TextureViewHelper$1;-><init>(Lcom/arcsoft/camera/TextureViewHelper;Ljava/util/List;Landroid/graphics/RectF;)V

    invoke-virtual {v1, v2}, Landroid/view/TextureView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setAspectRatio(F)V
    .locals 5

    .line 106
    sget-object v0, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setAspectRatio: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 107
    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double v1, v1, v3

    if-lez v1, :cond_0

    .line 108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "aspect ratio changed from: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 109
    iput p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    .line 110
    invoke-direct {p0}, Lcom/arcsoft/camera/TextureViewHelper;->onAspectRatioChanged()V

    :cond_0
    return-void
.end method

.method private updatePreviewArea(Landroid/graphics/Matrix;)V
    .locals 4

    .line 186
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    int-to-float v1, v1

    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 187
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 188
    iget-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    return-void
.end method

.method private updateTransform()Z
    .locals 10

    .line 209
    sget-object v0, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "updateTransform"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 210
    iget-boolean v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mIsAutoAdjustTransform:Z

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    .line 213
    :cond_0
    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    const/4 v3, 0x0

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v4, v1

    const-wide v6, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v1, v4, v6

    const/4 v4, 0x1

    if-ltz v1, :cond_3

    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    sub-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v8, v1

    cmpg-double v1, v8, v6

    if-ltz v1, :cond_3

    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-double v8, v1

    cmpg-double v1, v8, v6

    if-ltz v1, :cond_3

    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-double v1, v1

    cmpg-double v1, v1, v6

    if-gez v1, :cond_1

    goto :goto_1

    .line 218
    :cond_1
    iget-object v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mArcCameraProvider:Lcom/arcsoft/camera/app/CameraProvider;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/CameraProvider;->getCurrentCameraId()I

    move-result v1

    if-ltz v1, :cond_2

    .line 220
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mArcCameraProvider:Lcom/arcsoft/camera/app/CameraProvider;

    invoke-interface {v0, v1}, Lcom/arcsoft/camera/app/CameraProvider;->getCharacteristics(I)Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;

    move-result-object v0

    .line 221
    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureViewOrientation:I

    new-instance v2, Landroid/graphics/RectF;

    iget v5, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    int-to-float v5, v5

    iget v6, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    int-to-float v6, v6

    invoke-direct {v2, v3, v3, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    invoke-virtual {v3}, Lcom/arcsoft/camera/CaptureLayoutHelper;->getPreviewRect()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/arcsoft/camera2/portability/CameraDeviceInfo$Characteristics;->getPreviewTransform(ILandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/Matrix;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v1, "Unable to find current camera... defaulting to identity matrix"

    .line 223
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 224
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 227
    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    invoke-virtual {v1, v0}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 228
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/TextureViewHelper;->updatePreviewArea(Landroid/graphics/Matrix;)V

    :cond_3
    :goto_1
    return v4
.end method


# virtual methods
.method public addAspectRatioChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 122
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatioChangedListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 123
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatioChangedListenerList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public addPreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
    .locals 3

    if-eqz p1, :cond_1

    .line 287
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewSizeChangedListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 288
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewSizeChangedListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 289
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    .line 290
    new-instance v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    invoke-interface {p1, v0}, Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    goto :goto_0

    .line 292
    :cond_0
    new-instance v0, Landroid/graphics/RectF;

    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    int-to-float v2, v2

    iget p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    int-to-float p0, p0

    invoke-direct {v0, v1, v1, v2, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p1, v0}, Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public clearTransform()V
    .locals 4

    .line 85
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 86
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    iget v1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    int-to-float v1, v1

    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 87
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/TextureViewHelper;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    .line 88
    invoke-direct {p0, v3}, Lcom/arcsoft/camera/TextureViewHelper;->setAspectRatio(F)V

    return-void
.end method

.method public getFullscreenRect()Landroid/graphics/RectF;
    .locals 0

    .line 133
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    invoke-virtual {p0}, Lcom/arcsoft/camera/CaptureLayoutHelper;->getFullscreenRect()Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getPreviewArea()Landroid/graphics/RectF;
    .locals 1

    .line 251
    new-instance v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public getPreviewBitmap(I)Landroid/graphics/Bitmap;
    .locals 9

    .line 269
    invoke-virtual {p0}, Lcom/arcsoft/camera/TextureViewHelper;->getTextureArea()Landroid/graphics/RectF;

    move-result-object v0

    .line 270
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    div-int v5, v1, p1

    .line 271
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    float-to-int v0, v0

    div-int v6, v0, p1

    .line 272
    iget-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    invoke-virtual {p1, v5, v6}, Landroid/view/TextureView;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 273
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/TextureView;->getTransform(Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object v7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x1

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public getTextureArea()Landroid/graphics/RectF;
    .locals 5

    .line 259
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    if-nez v0, :cond_0

    .line 260
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0

    .line 262
    :cond_0
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 263
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 264
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    invoke-virtual {p0, v0}, Landroid/view/TextureView;->getTransform(Landroid/graphics/Matrix;)Landroid/graphics/Matrix;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-object v1
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 13

    move-object v0, p0

    .line 64
    sget-object v1, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "onLayoutChange"

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    sub-int v1, p4, p2

    sub-int v2, p5, p3

    .line 67
    iget-object v3, v0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    invoke-virtual {v3}, Landroid/view/TextureView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v3

    .line 68
    iget v4, v0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    if-ne v4, v1, :cond_0

    iget v4, v0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    if-ne v4, v2, :cond_0

    iget v4, v0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureViewOrientation:I

    if-eq v4, v3, :cond_1

    .line 69
    :cond_0
    iput v1, v0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    .line 70
    iput v2, v0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    .line 71
    iput v3, v0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureViewOrientation:I

    .line 72
    invoke-direct {p0}, Lcom/arcsoft/camera/TextureViewHelper;->updateTransform()Z

    move-result v1

    if-nez v1, :cond_1

    .line 73
    invoke-virtual {p0}, Lcom/arcsoft/camera/TextureViewHelper;->clearTransform()V

    .line 76
    :cond_1
    iget-object v3, v0, Lcom/arcsoft/camera/TextureViewHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v3, :cond_2

    move-object v4, p1

    move v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    .line 77
    invoke-interface/range {v3 .. v12}, Landroid/view/View$OnLayoutChangeListener;->onLayoutChange(Landroid/view/View;IIIIIIII)V

    :cond_2
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 1

    .line 313
    iget v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    if-eqz v0, :cond_0

    .line 315
    invoke-direct {p0}, Lcom/arcsoft/camera/TextureViewHelper;->updateTransform()Z

    .line 317
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz p0, :cond_1

    .line 318
    invoke-interface {p0, p1, p2, p3}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V

    :cond_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    .line 332
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz p0, :cond_0

    .line 333
    invoke-interface {p0, p1}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 324
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-nez p0, :cond_0

    return-void

    .line 327
    :cond_0
    invoke-interface {p0, p1, p2, p3}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 341
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    if-eqz p0, :cond_0

    .line 342
    invoke-interface {p0, p1}, Landroid/view/TextureView$SurfaceTextureListener;->onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V

    :cond_0
    return-void
.end method

.method public removePreviewAreaSizeChangedListener(Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 304
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewSizeChangedListenerList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 307
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewSizeChangedListenerList:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setAutoAdjustTransform(Z)V
    .locals 0

    .line 59
    iput-boolean p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mIsAutoAdjustTransform:Z

    return-void
.end method

.method public setOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mOnLayoutChangeListener:Landroid/view/View$OnLayoutChangeListener;

    return-void
.end method

.method public setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mSurfaceTextureListener:Landroid/view/TextureView$SurfaceTextureListener;

    return-void
.end method

.method public updateAspectRatio(F)V
    .locals 2

    .line 92
    sget-object v0, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "updateAspectRatio"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/4 v1, 0x0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    .line 95
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid aspect ratio: "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    div-float p1, v0, p1

    .line 101
    :cond_1
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->setAspectRatio(F)V

    .line 102
    invoke-direct {p0}, Lcom/arcsoft/camera/TextureViewHelper;->updateTransform()Z

    return-void
.end method

.method public updateTransform(Landroid/graphics/Matrix;)V
    .locals 9

    .line 158
    sget-object v0, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "updateTransform Matrix"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 159
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/arcsoft/camera/TextureViewHelper;->mTextureHeight:I

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 160
    invoke-virtual {p1, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 162
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    .line 163
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v3

    sub-float v5, v3, v4

    .line 164
    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    float-to-double v5, v5

    const-wide v7, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v5, v5, v7

    if-ltz v5, :cond_3

    sub-float v4, v2, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    float-to-double v4, v4

    cmpg-double v4, v4, v7

    if-gez v4, :cond_0

    goto :goto_0

    :cond_0
    div-float/2addr v2, v3

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v0

    if-gez v3, :cond_1

    div-float v2, v0, v2

    .line 170
    :cond_1
    iget v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    sub-float v0, v2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v3, v0

    cmpl-double v0, v3, v7

    if-lez v0, :cond_2

    .line 171
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/TextureViewHelper;->setAspectRatio(F)V

    .line 174
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CaptureLayoutHelper;->getPreviewRect()Landroid/graphics/RectF;

    move-result-object v0

    .line 175
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 176
    sget-object v3, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v2, v1, v0, v3}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 177
    invoke-virtual {p1, v2}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 178
    iget-object v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    invoke-virtual {v0, p1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 179
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->updatePreviewArea(Landroid/graphics/Matrix;)V

    return-void

    .line 165
    :cond_3
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Invalid preview size: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " x "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public updateTransformFullScreen(Landroid/graphics/Matrix;F)V
    .locals 4

    .line 145
    sget-object v0, Lcom/arcsoft/camera/TextureViewHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "updateTransformFullScreen"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v1, p2, v0

    if-gez v1, :cond_0

    div-float p2, v0, p2

    .line 147
    :cond_0
    iget v0, p0, Lcom/arcsoft/camera/TextureViewHelper;->mAspectRatio:F

    sub-float v0, p2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpl-double v0, v0, v2

    if-lez v0, :cond_1

    .line 148
    invoke-direct {p0, p2}, Lcom/arcsoft/camera/TextureViewHelper;->setAspectRatio(F)V

    .line 151
    :cond_1
    iget-object p2, p0, Lcom/arcsoft/camera/TextureViewHelper;->mPreviewTextureView:Landroid/view/TextureView;

    invoke-virtual {p2, p1}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 152
    iget-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCaptureLayoutHelper:Lcom/arcsoft/camera/CaptureLayoutHelper;

    invoke-virtual {p1}, Lcom/arcsoft/camera/CaptureLayoutHelper;->getPreviewRect()Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/TextureViewHelper;->mCameraPreviewArea:Landroid/graphics/RectF;

    .line 153
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/TextureViewHelper;->onPreviewAreaChanged(Landroid/graphics/RectF;)V

    return-void
.end method
