.class public Lcom/arcsoft/camera/ui/FaceView;
.super Landroid/view/View;
.source "FaceView.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/FocusIndicator;
.implements Lcom/arcsoft/camera/ui/Rotatable;
.implements Lcom/arcsoft/camera/ui/PreviewStatusListener$CameraPreviewAreaChangedListener;


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field protected mAppController:Lcom/arcsoft/camera/app/AppController;

.field private volatile mBlocked:Z

.field private mContext:Landroid/content/Context;

.field private mDisplayOrient:I

.field private final mFaceObject:Ljava/lang/Object;

.field private mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

.field private final mLeft:I

.field private mMirror:Z

.field private final mPreviewArea:Landroid/graphics/RectF;

.field private mPreviewHeight:I

.field private mPreviewWidth:I

.field private mSmileDrawable:Landroid/graphics/drawable/Drawable;

.field private final mTop:I

.field private final mTopbarIconSize:I

.field private npInactive:Landroid/graphics/NinePatch;

.field private npLocked:Landroid/graphics/NinePatch;

.field private npSelected:Landroid/graphics/NinePatch;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "FaceView"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/FaceView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 53
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 27
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mMirror:Z

    .line 28
    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mDisplayOrient:I

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mSmileDrawable:Landroid/graphics/drawable/Drawable;

    .line 37
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    .line 40
    iput-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    .line 41
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceObject:Ljava/lang/Object;

    .line 42
    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    .line 43
    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    .line 54
    iput-object p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mContext:Landroid/content/Context;

    .line 60
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f070410

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mLeft:I

    .line 61
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f070411

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result p2

    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mTop:I

    .line 62
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f080127

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mSmileDrawable:Landroid/graphics/drawable/Drawable;

    .line 64
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    const/4 v1, 0x1

    const/high16 v2, 0x425c0000    # 55.0f

    invoke-static {v1, v2, p2}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mTopbarIconSize:I

    .line 65
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f0800ae

    invoke-static {p2, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 66
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0800af

    invoke-static {v1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 67
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v2, 0x7f0800ad

    invoke-static {p1, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 68
    new-instance v2, Landroid/graphics/NinePatch;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getNinePatchChunk()[B

    move-result-object v3

    invoke-direct {v2, p2, v3, v0}, Landroid/graphics/NinePatch;-><init>(Landroid/graphics/Bitmap;[BLjava/lang/String;)V

    iput-object v2, p0, Lcom/arcsoft/camera/ui/FaceView;->npInactive:Landroid/graphics/NinePatch;

    .line 69
    new-instance p2, Landroid/graphics/NinePatch;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getNinePatchChunk()[B

    move-result-object v2

    invoke-direct {p2, v1, v2, v0}, Landroid/graphics/NinePatch;-><init>(Landroid/graphics/Bitmap;[BLjava/lang/String;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FaceView;->npSelected:Landroid/graphics/NinePatch;

    .line 70
    new-instance p2, Landroid/graphics/NinePatch;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getNinePatchChunk()[B

    move-result-object v1

    invoke-direct {p2, p1, v1, v0}, Landroid/graphics/NinePatch;-><init>(Landroid/graphics/Bitmap;[BLjava/lang/String;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FaceView;->npLocked:Landroid/graphics/NinePatch;

    return-void
.end method

.method private checkOutOfPreview(Landroid/graphics/Rect;)Z
    .locals 2

    .line 272
    iget v0, p1, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    int-to-float p1, p1

    iget-object p0, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    cmpl-float p0, p1, p0

    if-lez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private convertFaceRectByDisplayOrient(Landroid/graphics/Rect;F)Landroid/graphics/Rect;
    .locals 12

    .line 191
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v0}, Lcom/arcsoft/camera/app/AppController;->getCameraAppUI()Lcom/arcsoft/camera/app/CameraAppUI;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceHeight()I

    move-result v1

    .line 194
    invoke-virtual {v0}, Lcom/arcsoft/camera/app/CameraAppUI;->getSurfaceWidth()I

    move-result v0

    .line 195
    sget-object v2, Lcom/arcsoft/camera/ui/FaceView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[sixTag] convertFaceRectByDisplayOrient, rh="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", rw = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 196
    iget v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    .line 197
    iget v3, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    .line 198
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[sixTag] previewHeight = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", previewWidth = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    int-to-float v1, v1

    mul-float/2addr v1, p2

    float-to-int v1, v1

    int-to-float v3, v3

    mul-float/2addr v3, p2

    float-to-int p2, v3

    .line 202
    iget v3, p1, Landroid/graphics/Rect;->left:I

    .line 203
    iget v4, p1, Landroid/graphics/Rect;->top:I

    .line 204
    iget v5, p1, Landroid/graphics/Rect;->right:I

    .line 205
    iget v6, p1, Landroid/graphics/Rect;->bottom:I

    .line 209
    iget v7, p0, Lcom/arcsoft/camera/ui/FaceView;->mTopbarIconSize:I

    sub-int/2addr v0, v1

    .line 210
    div-int/lit8 v0, v0, 0x2

    .line 212
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_1

    .line 213
    iget v8, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    mul-int/lit8 v9, v8, 0x3

    iget v10, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    mul-int/lit8 v11, v10, 0x4

    if-ne v9, v11, :cond_0

    const/16 v7, 0x92

    goto :goto_0

    :cond_0
    if-ne v8, v10, :cond_5

    .line 216
    iget-object v7, p0, Lcom/arcsoft/camera/ui/FaceView;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0703b8

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    iget-object v8, p0, Lcom/arcsoft/camera/ui/FaceView;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f0703f3

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v8

    add-int/2addr v7, v8

    goto :goto_0

    .line 219
    :cond_1
    iget v7, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    mul-int/lit8 v8, v7, 0x9

    iget v10, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    mul-int/lit8 v11, v10, 0x10

    if-ne v8, v11, :cond_3

    :cond_2
    move v7, v9

    goto :goto_0

    :cond_3
    mul-int/lit8 v8, v7, 0x3

    mul-int/lit8 v11, v10, 0x4

    if-ne v8, v11, :cond_4

    .line 222
    iget-object v7, p0, Lcom/arcsoft/camera/ui/FaceView;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0703bc

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    goto :goto_0

    :cond_4
    if-ne v7, v10, :cond_2

    .line 224
    iget-object v7, p0, Lcom/arcsoft/camera/ui/FaceView;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f0703ba

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    .line 230
    :cond_5
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[sixTag] mDisplayOrient="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, p0, Lcom/arcsoft/camera/ui/FaceView;->mDisplayOrient:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", topOffset = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ", leftOffset = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 231
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[sixTag] mMirror = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-boolean v9, p0, Lcom/arcsoft/camera/ui/FaceView;->mMirror:Z

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 232
    iget v2, p0, Lcom/arcsoft/camera/ui/FaceView;->mDisplayOrient:I

    const/16 v8, 0x5a

    if-eq v2, v8, :cond_6

    goto :goto_2

    .line 236
    :cond_6
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/FaceView;->mMirror:Z

    if-eqz p0, :cond_7

    sub-int p0, p2, v5

    add-int/2addr p0, v7

    .line 237
    iput p0, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, v3

    add-int/2addr p2, v7

    .line 238
    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    goto :goto_1

    :cond_7
    add-int/2addr v3, v7

    .line 240
    iput v3, p1, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v7

    .line 241
    iput v5, p1, Landroid/graphics/Rect;->bottom:I

    :goto_1
    sub-int p0, v1, v6

    add-int/2addr p0, v0

    .line 243
    iput p0, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v4

    add-int/2addr v1, v0

    .line 244
    iput v1, p1, Landroid/graphics/Rect;->right:I

    :goto_2
    return-object p1
.end method

.method private drawSmileFrame(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .locals 4

    .line 260
    iget v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mLeft:I

    int-to-float v0, v0

    iget v1, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    .line 261
    iget v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mTop:I

    int-to-float v1, v1

    iget p2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, p2

    float-to-int p2, v1

    .line 262
    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mSmileDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    add-int/2addr v2, v0

    iget-object v3, p0, Lcom/arcsoft/camera/ui/FaceView;->mSmileDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    add-int/2addr v3, p2

    invoke-virtual {v1, v0, p2, v2, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 263
    iget-object p0, p0, Lcom/arcsoft/camera/ui/FaceView;->mSmileDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private updateUI()V
    .locals 0

    .line 109
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->invalidate()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceObject:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 125
    :try_start_0
    iput-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    .line 126
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/FaceView;->updateUI()V

    return-void

    :catchall_0
    move-exception p0

    .line 126
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public existFace()Z
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceObject:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_0
    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget p0, p0, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 105
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 151
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceObject:Ljava/lang/Object;

    monitor-enter v0

    .line 152
    :try_start_0
    iget-boolean v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mBlocked:Z

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    if-eqz v1, :cond_4

    iget v1, v1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-lez v1, :cond_4

    .line 153
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 155
    iget-object v1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    .line 156
    iget-object v2, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    float-to-int v2, v2

    .line 158
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    iget v3, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 159
    sget-object v2, Lcom/arcsoft/camera/ui/FaceView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[sixTag] onDraw, ratio = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mFaceResult.facenumber = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget v4, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 161
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x0

    .line 163
    :goto_0
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget v4, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    if-ge v3, v4, :cond_3

    .line 164
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v4, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->face:[Landroid/graphics/Rect;

    aget-object v4, v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 165
    iget v4, v2, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    iput v4, v2, Landroid/graphics/Rect;->left:I

    .line 166
    iget v4, v2, Landroid/graphics/Rect;->top:I

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    iput v4, v2, Landroid/graphics/Rect;->top:I

    .line 167
    iget v4, v2, Landroid/graphics/Rect;->right:I

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    iput v4, v2, Landroid/graphics/Rect;->right:I

    .line 168
    iget v4, v2, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    mul-float/2addr v4, v1

    float-to-int v4, v4

    iput v4, v2, Landroid/graphics/Rect;->bottom:I

    .line 169
    invoke-direct {p0, v2, v1}, Lcom/arcsoft/camera/ui/FaceView;->convertFaceRectByDisplayOrient(Landroid/graphics/Rect;F)Landroid/graphics/Rect;

    move-result-object v2

    .line 171
    invoke-direct {p0, v2}, Lcom/arcsoft/camera/ui/FaceView;->checkOutOfPreview(Landroid/graphics/Rect;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 172
    monitor-exit v0

    return-void

    .line 174
    :cond_0
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v4, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    aget v4, v4, v3

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 175
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->npSelected:Landroid/graphics/NinePatch;

    invoke-virtual {v4, p1, v2}, Landroid/graphics/NinePatch;->draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    goto :goto_1

    .line 176
    :cond_1
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget-object v4, v4, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    aget v4, v4, v3

    const/4 v5, 0x2

    if-ne v4, v5, :cond_2

    .line 177
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->npLocked:Landroid/graphics/NinePatch;

    invoke-virtual {v4, p1, v2}, Landroid/graphics/NinePatch;->draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    goto :goto_1

    .line 179
    :cond_2
    iget-object v4, p0, Lcom/arcsoft/camera/ui/FaceView;->npInactive:Landroid/graphics/NinePatch;

    invoke-virtual {v4, p1, v2}, Landroid/graphics/NinePatch;->draw(Landroid/graphics/Canvas;Landroid/graphics/Rect;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 182
    :cond_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 184
    :cond_4
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    :catchall_0
    move-exception p0

    .line 184
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 0

    .line 256
    iget-object p0, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewArea:Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method public onPreviewSizeChanged(II)V
    .locals 0

    .line 267
    iput p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewWidth:I

    .line 268
    iput p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mPreviewHeight:I

    return-void
.end method

.method public pause()V
    .locals 0

    return-void
.end method

.method public resume()V
    .locals 0

    return-void
.end method

.method public setAppController(Lcom/arcsoft/camera/app/AppController;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    return-void
.end method

.method public setBlockDraw(Z)V
    .locals 0

    .line 144
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mBlocked:Z

    return-void
.end method

.method public setDisplayOrientation(I)V
    .locals 3

    .line 74
    sget-object v0, Lcom/arcsoft/camera/ui/FaceView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mDisplayOrient="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 75
    iput p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mDisplayOrient:I

    return-void
.end method

.method public setFaces(Lcom/arcsoft/camera/engine/def/MFaceResult;I)V
    .locals 2

    .line 79
    iget-object p2, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceObject:Ljava/lang/Object;

    monitor-enter p2

    .line 80
    :try_start_0
    iput-object p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    if-eqz p1, :cond_0

    .line 82
    iget v0, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    new-array v0, v0, [I

    iput-object v0, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    .line 83
    iget-object p1, p1, Lcom/arcsoft/camera/engine/def/MFaceResult;->status:[I

    iget-object v0, p0, Lcom/arcsoft/camera/ui/FaceView;->mFaceResult:Lcom/arcsoft/camera/engine/def/MFaceResult;

    iget v0, v0, Lcom/arcsoft/camera/engine/def/MFaceResult;->facenumber:I

    div-int/lit8 v0, v0, 0x2

    const/4 v1, 0x1

    aput v1, p1, v0

    .line 85
    :cond_0
    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FaceView;->invalidate()V

    return-void

    :catchall_0
    move-exception p0

    .line 85
    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public setMirror(Z)V
    .locals 0

    .line 94
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FaceView;->mMirror:Z

    return-void
.end method

.method public setOrientation(IZ)V
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/FaceView;->updateUI()V

    return-void
.end method

.method public showFail(Z)V
    .locals 0

    .line 119
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/FaceView;->updateUI()V

    return-void
.end method

.method public showStart()V
    .locals 0

    .line 136
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/FaceView;->updateUI()V

    return-void
.end method

.method public showSuc(Z)V
    .locals 0

    .line 114
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/FaceView;->updateUI()V

    return-void
.end method
