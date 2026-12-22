.class public Lcom/arcsoft/camera/ui/CountDownView;
.super Landroid/widget/RelativeLayout;
.source "CountDownView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/CountDownView$MainHandler;,
        Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private static final SET_TIMER_TEXT:I = 0x1

.field private static final TIMER_END_CAPTURE:I = 0x2


# instance fields
.field private bPlaySound:Z

.field private circleView:Lcom/arcsoft/camera/ui/CountDownCircleView;

.field private hintTxtHeight:I

.field private hintTxtRotation:I

.field private hintTxtWidth:I

.field layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private mAnimation:Landroid/view/animation/Animation;

.field private mContext:Landroid/content/Context;

.field private mCountDownHintView:Landroid/widget/TextView;

.field private mCountDownStatusListener:Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;

.field private final mMainHandler:Landroid/os/Handler;

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private final mPreviewAreaRectF:Landroid/graphics/RectF;

.field private mRemainingSeconds:I

.field private mRemainingSecondsView:Landroid/widget/ImageView;

.field private manager:Landroid/app/NotificationManager;

.field private needRotateHintTxt:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "CountDownView"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/CountDownView;->LOG_TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 63
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 40
    iput p2, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSeconds:I

    .line 42
    new-instance v0, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/arcsoft/camera/ui/CountDownView$MainHandler;-><init>(Lcom/arcsoft/camera/ui/CountDownView;Lcom/arcsoft/camera/ui/CountDownView$1;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mMainHandler:Landroid/os/Handler;

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mPreviewAreaRectF:Landroid/graphics/RectF;

    .line 47
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/CountDownView;->bPlaySound:Z

    .line 49
    iput p2, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtRotation:I

    .line 50
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/CountDownView;->needRotateHintTxt:Z

    .line 303
    new-instance p2, Lcom/arcsoft/camera/ui/CountDownView$1;

    invoke-direct {p2, p0}, Lcom/arcsoft/camera/ui/CountDownView$1;-><init>(Lcom/arcsoft/camera/ui/CountDownView;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/CountDownView;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 64
    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    const-string p2, "notification"

    .line 65
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/NotificationManager;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->manager:Landroid/app/NotificationManager;

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/CountDownView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSeconds:I

    return p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/CountDownView;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->remainingSecondsChanged(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/CountDownView;)Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownStatusListener:Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;

    return-object p0
.end method

.method static synthetic access$402(Lcom/arcsoft/camera/ui/CountDownView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtHeight:I

    return p1
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/ui/CountDownView;)Landroid/widget/TextView;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$602(Lcom/arcsoft/camera/ui/CountDownView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtWidth:I

    return p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/ui/CountDownView;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->needRotateHintTxt:Z

    return p0
.end method

.method static synthetic access$702(Lcom/arcsoft/camera/ui/CountDownView;Z)Z
    .locals 0

    .line 30
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->needRotateHintTxt:Z

    return p1
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/ui/CountDownView;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/CountDownView;->rotateHintTextView()V

    return-void
.end method

.method private getResIdByRemainingSecs(I)I
    .locals 0

    packed-switch p1, :pswitch_data_0

    const p0, 0x7f0800d9

    return p0

    :pswitch_0
    const p0, 0x7f0800e2

    return p0

    :pswitch_1
    const p0, 0x7f0800e1

    return p0

    :pswitch_2
    const p0, 0x7f0800e0

    return p0

    :pswitch_3
    const p0, 0x7f0800df

    return p0

    :pswitch_4
    const p0, 0x7f0800de

    return p0

    :pswitch_5
    const p0, 0x7f0800dd

    return p0

    :pswitch_6
    const p0, 0x7f0800dc

    return p0

    :pswitch_7
    const p0, 0x7f0800db

    return p0

    :pswitch_8
    const p0, 0x7f0800da

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private layoutHintTextView(I)V
    .locals 4

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 275
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x42600000    # 56.0f

    iget-object v3, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    .line 276
    invoke-static {v2, v3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v2

    invoke-direct {p1, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 277
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    const/high16 v2, 0x43a40000    # 328.0f

    iget-object v3, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 278
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x0

    .line 279
    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 280
    iget-object v2, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    iput v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtRotation:I

    goto :goto_0

    .line 283
    :cond_0
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    const/high16 v2, 0x43080000    # 136.0f

    invoke-static {v2, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v1

    const/4 v3, -0x2

    invoke-direct {p1, v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 285
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 286
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v1, 0x42400000    # 48.0f

    .line 287
    iget-object v2, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v1

    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/16 v1, 0xe

    .line 288
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xa

    .line 289
    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    .line 290
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p1, 0x5a

    .line 291
    iput p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtRotation:I

    .line 293
    :goto_0
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->needRotateHintTxt:Z

    return-void
.end method

.method private remainingSecondsChanged(I)V
    .locals 2

    .line 80
    iput p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSeconds:I

    if-nez p1, :cond_0

    .line 87
    iget-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 p1, 0x4

    .line 88
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->setVisibility(I)V

    .line 89
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mMainHandler:Landroid/os/Handler;

    const/4 p1, 0x2

    const-wide/16 v0, 0x1f4

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSecondsView:Landroid/widget/ImageView;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->getResIdByRemainingSecs(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 101
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/CountDownView;->startFadeOutAnimation()V

    .line 103
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mMainHandler:Landroid/os/Handler;

    const/4 p1, 0x1

    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :goto_0
    return-void
.end method

.method private rotateHintTextView()V
    .locals 3

    .line 297
    iget v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtWidth:I

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mContext:Landroid/content/Context;

    const/high16 v2, 0x42a80000    # 84.0f

    invoke-static {v2, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtHeight:I

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 298
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setPivotX(F)V

    .line 299
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setPivotY(F)V

    .line 300
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    iget p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->hintTxtRotation:I

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setRotation(F)V

    return-void
.end method

.method private startFadeOutAnimation()V
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSecondsView:Landroid/widget/ImageView;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mAnimation:Landroid/view/animation/Animation;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method


# virtual methods
.method public cancelCountDown()V
    .locals 2

    .line 207
    iget v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSeconds:I

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 209
    iput v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSeconds:I

    .line 210
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 211
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    const/4 v0, 0x4

    .line 212
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/CountDownView;->setVisibility(I)V

    .line 213
    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 215
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mAnimation:Landroid/view/animation/Animation;

    if-eqz v0, :cond_1

    .line 217
    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    .line 220
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->circleView:Lcom/arcsoft/camera/ui/CountDownCircleView;

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->cancelSelfTimerAnimation()V

    .line 221
    invoke-static {}, Lcom/arcsoft/camera/utils/SoundPlayer;->getInstance()Lcom/arcsoft/camera/utils/SoundPlayer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/arcsoft/camera/utils/SoundPlayer;->stop()V

    return-void
.end method

.method public isCountingDown()Z
    .locals 0

    .line 70
    iget p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSeconds:I

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method protected onFinishInflate()V
    .locals 2

    .line 145
    invoke-super {p0}, Landroid/widget/RelativeLayout;->onFinishInflate()V

    const v0, 0x7f09018c

    .line 146
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/CountDownView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSecondsView:Landroid/widget/ImageView;

    const v0, 0x7f0901bc

    .line 147
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/CountDownView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/CountDownCircleView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->circleView:Lcom/arcsoft/camera/ui/CountDownCircleView;

    const v0, 0x7f09009c

    .line 148
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/CountDownView;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    .line 149
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownView;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f01001a

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mAnimation:Landroid/view/animation/Animation;

    const/4 p0, 0x1

    .line 150
    invoke-virtual {v0, p0}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    return-void
.end method

.method public onPreviewAreaChanged(Landroid/graphics/RectF;)V
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mPreviewAreaRectF:Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method public rotateUI(I)V
    .locals 2

    .line 243
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mRemainingSecondsView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    goto :goto_0

    :cond_1
    const/high16 p1, 0x42b40000    # 90.0f

    .line 257
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setRotation(F)V

    const/16 p1, 0x5a

    .line 258
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->layoutHintTextView(I)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 250
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setRotation(F)V

    const/4 p1, 0x0

    .line 251
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->layoutHintTextView(I)V

    :goto_0
    return-void
.end method

.method public setCountDownStatusListener(Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;)V
    .locals 0

    .line 155
    iput-object p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownStatusListener:Lcom/arcsoft/camera/ui/CountDownView$OnCountDownStatusListener;

    return-void
.end method

.method public setPlaySound(Z)V
    .locals 0

    .line 268
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/CountDownView;->bPlaySound:Z

    return-void
.end method

.method public startCountDown(I)V
    .locals 2

    if-lez p1, :cond_2

    .line 162
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownView;->isCountingDown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 164
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/CountDownView;->cancelCountDown()V

    .line 167
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/CountDownView;->layoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 168
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->mCountDownHintView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 169
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/ui/CountDownView;->setVisibility(I)V

    .line 170
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/CountDownView;->remainingSecondsChanged(I)V

    .line 171
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->circleView:Lcom/arcsoft/camera/ui/CountDownCircleView;

    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/CountDownCircleView;->setAnimator(I)V

    .line 172
    iget-object v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->circleView:Lcom/arcsoft/camera/ui/CountDownCircleView;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/CountDownCircleView;->startAnimation()V

    .line 174
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/CountDownView;->bPlaySound:Z

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/arcsoft/camera/ui/CountDownView;->manager:Landroid/app/NotificationManager;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I

    move-result p0

    const/4 v0, 0x1

    if-gt p0, v0, :cond_2

    .line 199
    invoke-static {}, Lcom/arcsoft/camera/utils/SoundPlayer;->getInstance()Lcom/arcsoft/camera/utils/SoundPlayer;

    move-result-object p0

    const/16 v0, 0xa

    if-ne p1, v0, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/4 p1, 0x3

    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/utils/SoundPlayer;->play(I)V

    :cond_2
    return-void
.end method
