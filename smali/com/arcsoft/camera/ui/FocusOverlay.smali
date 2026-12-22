.class public Lcom/arcsoft/camera/ui/FocusOverlay;
.super Landroid/view/View;
.source "FocusOverlay.java"

# interfaces
.implements Lcom/arcsoft/camera/FocusOverlayManager$FocusUiInterface;


# static fields
.field private static final ALPHA_END:I = 0xff

.field private static final ALPHA_START:I = 0x0

.field private static final BLUR_END:F = 0.0f

.field private static final BLUR_START:F = 12.0f

.field private static final CAPTURE_DEBUG_UI:Z = false

.field private static final DURATION_RATIO:I = 0x1

.field private static final FOCUS_END_DURATION_MS:I = 0xa0

.field private static final FOCUS_START_DURATION_MS:I = 0xf0

.field private static final FOCUS_STATE_FAIL:I = 0x2

.field private static final FOCUS_STATE_NONE:I = 0x0

.field private static final FOCUS_STATE_START:I = 0x3

.field private static final FOCUS_STATE_SUCCESS:I = 0x1

.field private static final INTER_CIRCLE_WIDTH:I

.field private static final INTER_RADIUS_END:I

.field private static final INTER_RADIUS_START:I

.field private static final MSG_FAIL:I = 0x2

.field private static final MSG_SUCCEED:I = 0x1

.field private static final OUTER_CIRCLE_WIDTH:I

.field private static final OUTER_COLOR_B_END:I = 0x2d

.field private static final OUTER_COLOR_B_START:I = 0xff

.field private static final OUTER_COLOR_G_END:I = 0xd2

.field private static final OUTER_COLOR_G_START:I = 0xff

.field private static final OUTER_COLOR_R_END:I = 0xfe

.field private static final OUTER_COLOR_R_START:I = 0xff

.field private static final OUTER_RADIUS_END:I

.field private static final OUTER_RADIUS_START:I

.field private static final PENDING_DELAY:I = 0x46

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final mInterColor:I


# instance fields
.field private dstRt:Landroid/graphics/Rect;

.field private focusBmpNormal:Landroid/graphics/Bitmap;

.field private focusBmpSuccess:Landroid/graphics/Bitmap;

.field private mAlpha:I

.field private mBitPaint:Landroid/graphics/Paint;

.field private mBitmapHeight:I

.field private mBitmapWidth:I

.field private mBlurRadius:F

.field private mCaptureDebugCornersPaint:Landroid/graphics/Paint;

.field private mCaptureDebugFailColor:I

.field private mCaptureDebugSolidPaint:Landroid/graphics/Paint;

.field private mCaptureDebugStartColor:I

.field private mCaptureDebugSuccessColor:I

.field private mCaptureDebugTextPaint:Landroid/graphics/Paint;

.field private mCaptureFocusDebugCornersRect:Landroid/graphics/Rect;

.field private mCaptureFocusDebugSolidRect:Landroid/graphics/Rect;

.field private mDebugMessage:Ljava/lang/String;

.field private mEnableFocus:Z

.field private mFDDetected:Z

.field private mFocusPending:Z

.field private final mHandler:Landroid/os/Handler;

.field private mInterRadius:I

.field private mIsPassiveScan:Z

.field private mOuterColorB:I

.field private mOuterColorG:I

.field private mOuterColorR:I

.field private mOuterRadius:I

.field private final mPaint:Landroid/graphics/Paint;

.field private mPositionX:I

.field private mPositionY:I

.field private mShowIndicator:Z

.field private mState:I

.field private srcRt:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 44
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "FocusOverlay"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/FocusOverlay;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/16 v0, 0xff

    .line 66
    invoke-static {v0, v0, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->mInterColor:I

    const/16 v0, 0xc

    .line 77
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->INTER_CIRCLE_WIDTH:I

    const/16 v0, 0x36

    .line 78
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->INTER_RADIUS_START:I

    const/16 v0, 0x48

    .line 79
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->INTER_RADIUS_END:I

    const/4 v0, 0x3

    .line 80
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->OUTER_CIRCLE_WIDTH:I

    const/16 v0, 0xb9

    .line 81
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->OUTER_RADIUS_START:I

    const/16 v0, 0xb4

    .line 82
    invoke-static {v0}, Lcom/arcsoft/camera/utils/ScaleUtils;->scale(I)I

    move-result v0

    sput v0, Lcom/arcsoft/camera/ui/FocusOverlay;->OUTER_RADIUS_END:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 151
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 54
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    const/4 p2, 0x0

    .line 59
    iput p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBlurRadius:F

    .line 60
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mAlpha:I

    .line 61
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mInterRadius:I

    .line 62
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mOuterRadius:I

    .line 63
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mOuterColorR:I

    .line 64
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mOuterColorG:I

    .line 65
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mOuterColorB:I

    .line 102
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    .line 118
    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    .line 119
    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpSuccess:Landroid/graphics/Bitmap;

    .line 122
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapWidth:I

    .line 123
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapHeight:I

    .line 125
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFDDetected:Z

    .line 126
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mEnableFocus:Z

    .line 131
    new-instance p2, Lcom/arcsoft/camera/ui/FocusOverlay$1;

    invoke-direct {p2, p0}, Lcom/arcsoft/camera/ui/FocusOverlay$1;-><init>(Lcom/arcsoft/camera/ui/FocusOverlay;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mHandler:Landroid/os/Handler;

    .line 172
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0800ac

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    .line 173
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0800ab

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpSuccess:Landroid/graphics/Bitmap;

    .line 174
    iget-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    iput p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapWidth:I

    .line 175
    iget-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    iput p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapHeight:I

    .line 176
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->dstRt:Landroid/graphics/Rect;

    .line 177
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->srcRt:Landroid/graphics/Rect;

    .line 178
    iget v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapWidth:I

    iget v1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapHeight:I

    invoke-virtual {p2, p1, p1, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 179
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitPaint:Landroid/graphics/Paint;

    .line 180
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 181
    iget-object p0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p2}, Landroid/graphics/Paint;->setDither(Z)V

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/FocusOverlay;)I
    .locals 0

    .line 42
    iget p0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    return p0
.end method

.method static synthetic access$002(Lcom/arcsoft/camera/ui/FocusOverlay;I)I
    .locals 0

    .line 42
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    return p1
.end method

.method static synthetic access$100()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 42
    sget-object v0, Lcom/arcsoft/camera/ui/FocusOverlay;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$202(Lcom/arcsoft/camera/ui/FocusOverlay;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFocusPending:Z

    return p1
.end method

.method private cancelValueAnimations()V
    .locals 0

    return-void
.end method

.method private startValueAnimations()V
    .locals 0

    return-void
.end method


# virtual methods
.method public clearFocus()V
    .locals 2

    const/4 v0, 0x0

    .line 199
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mShowIndicator:Z

    .line 200
    iput v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    .line 201
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFocusPending:Z

    .line 202
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 206
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->invalidate()V

    return-void
.end method

.method public enableFocusUI(Z)V
    .locals 0

    .line 194
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mEnableFocus:Z

    return-void
.end method

.method public hasFaces()Z
    .locals 0

    .line 425
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFDDetected:Z

    return p0
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 441
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 442
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mEnableFocus:Z

    if-nez v0, :cond_0

    return-void

    .line 445
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 446
    iget v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    if-nez v0, :cond_1

    const/4 p0, 0x0

    .line 448
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p0, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1

    .line 452
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpSuccess:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    .line 455
    :cond_2
    iget v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpSuccess:Landroid/graphics/Bitmap;

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    :goto_0
    iget-object v1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->srcRt:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->dstRt:Landroid/graphics/Rect;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 458
    :goto_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_4
    :goto_2
    return-void
.end method

.method public onFocusFailed()V
    .locals 4

    .line 302
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFocusPending:Z

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    .line 303
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x46

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 305
    :cond_0
    iput v1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    :goto_0
    const/4 v0, 0x1

    .line 307
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mShowIndicator:Z

    .line 311
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->invalidate()V

    return-void
.end method

.method public onFocusStarted()V
    .locals 1

    const/4 v0, 0x3

    .line 260
    iput v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    const/4 v0, 0x1

    .line 261
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mShowIndicator:Z

    .line 262
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFocusPending:Z

    return-void
.end method

.method public onFocusSucceeded()V
    .locals 4

    .line 281
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFocusPending:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 282
    iget-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x46

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 284
    :cond_0
    iput v1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    .line 286
    :goto_0
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mShowIndicator:Z

    .line 290
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->invalidate()V

    return-void
.end method

.method public pauseFaceDetection()V
    .locals 1

    const/4 v0, 0x0

    .line 430
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFDDetected:Z

    return-void
.end method

.method public resumeFaceDetection()V
    .locals 1

    const/4 v0, 0x1

    .line 435
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mFDDetected:Z

    return-void
.end method

.method public setFocusPosition(IIZ)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 211
    invoke-virtual/range {v0 .. v5}, Lcom/arcsoft/camera/ui/FocusOverlay;->setFocusPosition(IIZII)V

    return-void
.end method

.method public setFocusPosition(IIZII)V
    .locals 2

    .line 216
    iput-boolean p3, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mIsPassiveScan:Z

    .line 217
    iput p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mPositionX:I

    .line 218
    iput p2, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mPositionY:I

    const/4 p3, 0x3

    .line 219
    iput p3, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mState:I

    .line 220
    iget-object p3, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->dstRt:Landroid/graphics/Rect;

    invoke-virtual {p3}, Landroid/graphics/Rect;->setEmpty()V

    .line 221
    iget p3, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapWidth:I

    div-int/lit8 p3, p3, 0x2

    .line 222
    iget p4, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitmapHeight:I

    div-int/lit8 p4, p4, 0x2

    .line 223
    iget-object p5, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->dstRt:Landroid/graphics/Rect;

    sub-int v0, p1, p3

    sub-int v1, p2, p4

    add-int/2addr p1, p3

    add-int/2addr p2, p4

    invoke-virtual {p5, v0, v1, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 244
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 245
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/FocusOverlay;->setVisibility(I)V

    .line 247
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->invalidate()V

    return-void
.end method

.method public setPassiveFocusSuccess(Z)V
    .locals 0

    const/4 p1, 0x0

    .line 320
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mShowIndicator:Z

    .line 324
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/FocusOverlay;->invalidate()V

    return-void
.end method

.method public showDebugMsg(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public unInit()V
    .locals 1

    const/4 v0, 0x0

    .line 188
    iput-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpNormal:Landroid/graphics/Bitmap;

    .line 189
    iput-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->focusBmpSuccess:Landroid/graphics/Bitmap;

    .line 190
    iput-object v0, p0, Lcom/arcsoft/camera/ui/FocusOverlay;->mBitPaint:Landroid/graphics/Paint;

    return-void
.end method
