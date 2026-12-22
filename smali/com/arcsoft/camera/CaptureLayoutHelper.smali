.class public Lcom/arcsoft/camera/CaptureLayoutHelper;
.super Ljava/lang/Object;
.source "CaptureLayoutHelper.java"

# interfaces
.implements Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$PreviewAspectRatioChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mCameraAspectRatio:F

.field private mCameraPositionConfiguration:Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

.field private mCaptureWindowHeight:I

.field private mCaptureWindowWidth:I

.field private mPhotoRotation:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 16
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CaptureLayoutHelper"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/CaptureLayoutHelper;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowWidth:I

    .line 19
    iput v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowHeight:I

    const/4 v1, 0x0

    .line 23
    iput v1, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraAspectRatio:F

    const/4 v1, 0x0

    .line 24
    iput-object v1, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraPositionConfiguration:Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    .line 25
    iput v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mPhotoRotation:I

    return-void
.end method

.method private getPositionConfiguration(IIFI)Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;
    .locals 7

    if-le p1, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 103
    :goto_0
    new-instance p4, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    invoke-direct {p4}, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;-><init>()V

    const/4 v0, 0x0

    sub-float v1, p3, v0

    .line 104
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    const-wide v3, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v1, v1, v3

    if-gez v1, :cond_1

    .line 105
    iget-object p0, p4, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;->mPreviewAreaRect:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    invoke-virtual {p0, v0, v0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_3

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v2, p3, v1

    if-gez v2, :cond_2

    div-float p3, v1, p3

    .line 111
    :cond_2
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 112
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p2, v1

    mul-float v1, p2, p3

    int-to-float p1, p1

    sub-float v2, p1, v1

    cmpl-float v2, v0, v2

    const/high16 v3, 0x40000000    # 2.0f

    if-ltz v2, :cond_4

    div-float p3, p1, p3

    if-eqz p0, :cond_3

    sub-float p0, p2, p3

    div-float/2addr p0, v3

    add-float/2addr p2, p3

    div-float/2addr p2, v3

    goto :goto_1

    :cond_3
    sub-float p0, p2, p3

    div-float/2addr p0, v3

    add-float/2addr p2, p3

    div-float/2addr p2, v3

    move v5, v0

    move v0, p0

    move p0, v5

    move v6, p2

    move p2, p1

    move p1, v6

    .line 138
    :goto_1
    iget-object p3, p4, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;->mPreviewAreaRect:Landroid/graphics/RectF;

    invoke-virtual {p3, v0, p0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_3

    :cond_4
    if-eqz p0, :cond_5

    sub-float p0, p2, p2

    div-float/2addr p0, v3

    add-float/2addr p2, p2

    div-float/2addr p2, v3

    goto :goto_2

    :cond_5
    sub-float p0, p2, p2

    div-float/2addr p0, v3

    add-float/2addr p2, p2

    div-float/2addr p2, v3

    move v5, v0

    move v0, p0

    move p0, v5

    move v6, v1

    move v1, p2

    move p2, v6

    .line 157
    :goto_2
    iget-object p1, p4, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;->mPreviewAreaRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, p0, v1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 161
    :goto_3
    iget-object p0, p4, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;->mPreviewAreaRect:Landroid/graphics/RectF;

    invoke-static {p0}, Lcom/arcsoft/camera/CaptureLayoutHelper;->round(Landroid/graphics/RectF;)V

    return-object p4
.end method

.method public static round(Landroid/graphics/RectF;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 174
    :cond_0
    iget v0, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    .line 175
    iget v1, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v1, v1

    .line 176
    iget v2, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v2, v2

    .line 177
    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v3, v3

    .line 178
    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private updatePositionConfiguration()V
    .locals 4

    .line 47
    iget v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowWidth:I

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowHeight:I

    if-nez v1, :cond_0

    goto :goto_0

    .line 50
    :cond_0
    iget v2, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraAspectRatio:F

    iget v3, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mPhotoRotation:I

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/arcsoft/camera/CaptureLayoutHelper;->getPositionConfiguration(IIFI)Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraPositionConfiguration:Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public getFullscreenRect()Landroid/graphics/RectF;
    .locals 3

    .line 73
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowWidth:I

    int-to-float v1, v1

    iget p0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowHeight:I

    int-to-float p0, p0

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getPreviewRect()Landroid/graphics/RectF;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraPositionConfiguration:Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    if-nez v0, :cond_0

    .line 58
    invoke-direct {p0}, Lcom/arcsoft/camera/CaptureLayoutHelper;->updatePositionConfiguration()V

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraPositionConfiguration:Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    if-nez v0, :cond_1

    .line 62
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0

    .line 64
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    iget-object p0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraPositionConfiguration:Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;

    iget-object p0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper$PositionConfiguration;->mPreviewAreaRect:Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public onNonDecorWindowSizeChanged(III)V
    .locals 0

    .line 78
    iput p1, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowWidth:I

    .line 79
    iput p2, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCaptureWindowHeight:I

    .line 80
    iput p3, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mPhotoRotation:I

    .line 81
    invoke-direct {p0}, Lcom/arcsoft/camera/CaptureLayoutHelper;->updatePositionConfiguration()V

    return-void
.end method

.method public onPreviewAspectRatioChanged(F)V
    .locals 4

    .line 39
    iget v0, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraAspectRatio:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    cmpg-double v0, v0, v2

    if-gez v0, :cond_0

    return-void

    .line 42
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/CaptureLayoutHelper;->mCameraAspectRatio:F

    .line 43
    invoke-direct {p0}, Lcom/arcsoft/camera/CaptureLayoutHelper;->updatePositionConfiguration()V

    return-void
.end method
