.class public Lcom/arcsoft/camera/ui/indicator/IndicatorView;
.super Ljava/lang/Object;
.source "IndicatorView.java"

# interfaces
.implements Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;
.implements Lcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;,
        Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;
    }
.end annotation


# static fields
.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mAppController:Lcom/arcsoft/camera/app/AppController;

.field private mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

.field private mBeautyItemsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/RelativeLayout;",
            ">;"
        }
    .end annotation
.end field

.field private mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

.field private mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

.field private mClickKey:I

.field private final mContext:Landroid/content/Context;

.field private mCurrentOrientation:I

.field private mDoAnimation:Z

.field private mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

.field private mFrontAngleBtn:Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;

.field private mIndicatorValueView:Landroid/widget/TextView;

.field private final mItemBuilder:Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;

.field private mListener:Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;

.field private mNeedAnimation:Z

.field private final mOnBlurstrengthChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

.field private final mOnEyeenlargeChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

.field private final mOnSkinbrightChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

.field private final mOnSkinsoftenChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

.field private final mOnSlenderfaceChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

.field private mPreviewRect:Landroid/graphics/Rect;

.field private final mRootView:Landroid/widget/FrameLayout;

.field private mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

.field private mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

.field private mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

.field private mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

.field private maxSeekBar:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 34
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "IndicatorView"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/arcsoft/camera/app/AppController;Landroid/widget/FrameLayout;Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;Landroid/graphics/Rect;)V
    .locals 2

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    .line 43
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->maxSeekBar:I

    const/4 v0, 0x0

    .line 50
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    .line 53
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 54
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 55
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    const/4 v1, 0x0

    .line 59
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 60
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mDoAnimation:Z

    .line 62
    iput-boolean v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mNeedAnimation:Z

    .line 64
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    .line 66
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mListener:Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;

    .line 67
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mPreviewRect:Landroid/graphics/Rect;

    .line 69
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnSlenderfaceChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    .line 77
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$2;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$2;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnSkinsoftenChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    .line 84
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$3;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$3;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnSkinbrightChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    .line 91
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$4;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$4;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnEyeenlargeChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    .line 98
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$5;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$5;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnBlurstrengthChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    .line 106
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    .line 107
    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 108
    invoke-interface {p2}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p2

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 109
    iput-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    .line 110
    iput-object p4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mListener:Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;

    .line 112
    new-instance p2, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;

    iget-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-direct {p2, p1, p3, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;-><init>(Landroid/content/Context;Lcom/arcsoft/camera/settings/SettingsManager;Lcom/arcsoft/camera/ui/indicator/IndicatorDef$Callback;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mItemBuilder:Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;

    .line 113
    new-instance p2, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;

    invoke-direct {p2, p1}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mFrontAngleBtn:Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;

    .line 114
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 115
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    const-string p3, "default_scope"

    const-string p4, "pref_camera_front_angle_default"

    invoke-virtual {p1, p3, p4}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    const p3, 0x7f080092

    const p4, 0x7f080090

    .line 114
    invoke-virtual {p2, p3, p4, p1, p0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->init(IIZLcom/arcsoft/camera/ui/SwitchButton$onSwitchChangedListener;)V

    .line 117
    iput-object p5, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mPreviewRect:Landroid/graphics/Rect;

    .line 119
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000()Lcom/arcsoft/camera/debug/LogUtil$Tag;
    .locals 1

    .line 33
    sget-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-object v0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->updateSlenderface(I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinsoftenBar(Z)V

    return-void
.end method

.method static synthetic access$1100(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinbrightBar(Z)V

    return-void
.end method

.method static synthetic access$1200(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showEyeenlargeBar(Z)V

    return-void
.end method

.method static synthetic access$1300(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showBlurstrengthBar(Z)V

    return-void
.end method

.method static synthetic access$1400(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showFirstLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V

    return-void
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->updateSkinsoften(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->updateSkinbright(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->updateEyeenlarge(I)V

    return-void
.end method

.method static synthetic access$500(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->updateBlurstrength(I)V

    return-void
.end method

.method static synthetic access$602(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)Z
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mDoAnimation:Z

    return p1
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    return p0
.end method

.method static synthetic access$702(Lcom/arcsoft/camera/ui/indicator/IndicatorView;I)I
    .locals 0

    .line 33
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    return p1
.end method

.method static synthetic access$800(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)Landroid/widget/FrameLayout;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$900(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSlenderfaceBar(Z)V

    return-void
.end method

.method private clearItemSelected()V
    .locals 2

    .line 456
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 457
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 458
    instance-of v1, v0, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 459
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setSelected(Z)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private clearList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/RelativeLayout;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 153
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 154
    invoke-interface {p1}, Ljava/util/List;->clear()V

    :cond_0
    return-void
.end method

.method private clickIndicatorItemFirst(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)V
    .locals 2

    .line 466
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mListener:Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;

    if-eqz v0, :cond_0

    .line 467
    invoke-interface {v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;->onIndicateItemClick()V

    .line 468
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->clearItemSelected()V

    .line 469
    iget v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getItemKey()I

    move-result v1

    if-ne v0, v1, :cond_1

    .line 470
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->doHideSecondLevelBar()V

    const/4 p1, 0x0

    .line 471
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 474
    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->setSelect(Z)V

    .line 477
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->doHideSecondLevelBar()V

    .line 478
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getItemKey()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 479
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getItemKey()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 491
    :pswitch_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setupEyeenlargeBar()V

    goto :goto_0

    .line 481
    :pswitch_1
    sget-object p1, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "[arc_debug] clickIndicatorItemFirst(), INDICATOR_KEY_SLENDER_FACE"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 482
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setupSlenderfaceBar()V

    goto :goto_0

    .line 488
    :pswitch_2
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setupSkinbrightBar()V

    goto :goto_0

    .line 485
    :pswitch_3
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setupSkinsoftenBar()V

    goto :goto_0

    .line 494
    :pswitch_4
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setupBlurstrengthBar()V

    .line 499
    :goto_0
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->handleClickKey()V

    return-void

    :pswitch_data_0
    .packed-switch 0x2010
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private doHideSecondLevelBar()V
    .locals 1

    const/4 v0, 0x0

    .line 424
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSlenderfaceBar(Z)V

    .line 425
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinsoftenBar(Z)V

    .line 426
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinbrightBar(Z)V

    .line 427
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showEyeenlargeBar(Z)V

    .line 428
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showBlurstrengthBar(Z)V

    .line 429
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/16 v0, 0x8

    .line 430
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private doHideSecondLevelIndicator()V
    .locals 2

    const/4 v0, 0x0

    .line 435
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSlenderfaceBar(Z)V

    .line 436
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinsoftenBar(Z)V

    .line 437
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinbrightBar(Z)V

    .line 438
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showEyeenlargeBar(Z)V

    .line 439
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showBlurstrengthBar(Z)V

    .line 441
    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    if-eqz v1, :cond_1

    .line 443
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    if-eqz v1, :cond_0

    .line 444
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showFirstLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V

    .line 446
    :cond_0
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 447
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->clearItemSelected()V

    .line 450
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    if-eqz p0, :cond_2

    const/16 v0, 0x8

    .line 451
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private getCurValueStringIdByItemId(I)Ljava/lang/String;
    .locals 0

    packed-switch p1, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 862
    :pswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f100059

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 860
    :pswitch_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f100076

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 856
    :pswitch_2
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f100075

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 858
    :pswitch_3
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f100077

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 854
    :pswitch_4
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f100041

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x2010
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private getItem(I)Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 1

    .line 591
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 592
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    invoke-direct {p0, v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->getItemInList(Ljava/util/List;I)Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private getItemInList(Ljava/util/List;I)Lcom/arcsoft/camera/ui/indicator/IndicatorItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/RelativeLayout;",
            ">;I)",
            "Lcom/arcsoft/camera/ui/indicator/IndicatorItem;"
        }
    .end annotation

    .line 581
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 582
    instance-of v0, p1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    .line 583
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getItemKey()I

    move-result v0

    if-ne v0, p2, :cond_0

    return-object p1

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private handleClickKey()V
    .locals 3

    .line 503
    iget v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 515
    :pswitch_0
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showEyeenlargeBar(Z)V

    goto :goto_0

    .line 505
    :pswitch_1
    sget-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v2, "[arc_debug] handleClickKey(), showSlenderfaceBar & hideIndicatorDelay"

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 506
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSlenderfaceBar(Z)V

    goto :goto_0

    .line 512
    :pswitch_2
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinbrightBar(Z)V

    goto :goto_0

    .line 509
    :pswitch_3
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showSkinsoftenBar(Z)V

    goto :goto_0

    .line 518
    :pswitch_4
    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showBlurstrengthBar(Z)V

    .line 523
    :goto_0
    iget v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->getCurValueStringIdByItemId(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showCurValue(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2010
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private hideFirstLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 714
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mDoAnimation:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 715
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$HideFirstAnimator;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->doHideAnimation(Landroid/animation/Animator$AnimatorListener;)V

    :cond_0
    return-void
.end method

.method private hideSecondLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 720
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mDoAnimation:Z

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 746
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;

    invoke-direct {v0, p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1HideSecondAnimator;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->doHideAnimation(Landroid/animation/Animator$AnimatorListener;)V

    :cond_0
    return-void
.end method

.method private isVisibled(Landroid/view/View;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 169
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private layoutIndicatorValueView(I)V
    .locals 5

    .line 775
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    const/4 v1, -0x2

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    const/4 v2, 0x2

    if-eq p1, v0, :cond_0

    if-eq p1, v2, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto/16 :goto_3

    .line 790
    :cond_0
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x5

    .line 791
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 792
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    const/4 v1, 0x0

    .line 793
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 794
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 792
    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->measure(II)V

    .line 795
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v0

    .line 796
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v1

    if-le v1, v0, :cond_1

    move v3, v0

    goto :goto_0

    :cond_1
    move v3, v1

    :goto_0
    if-ne v3, v1, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    .line 801
    :goto_1
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    div-int/2addr v0, v2

    int-to-float v4, v0

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setPivotX(F)V

    .line 802
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setPivotY(F)V

    .line 803
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setRotation(F)V

    .line 805
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f07013c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 806
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mPreviewRect:Landroid/graphics/Rect;

    if-eqz v3, :cond_3

    .line 807
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v0

    div-int/2addr v0, v2

    div-int/2addr v1, v2

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mPreviewRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, v1

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_2

    .line 809
    :cond_3
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0703e2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    add-int/2addr v1, v0

    iput v1, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 812
    :goto_2
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :cond_4
    const/4 p1, 0x0

    .line 778
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setRotation(F)V

    .line 779
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 780
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07013b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    const/16 v0, 0x31

    .line 781
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 782
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    :goto_3
    return-void
.end method

.method private removeView(Landroid/widget/RelativeLayout;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 149
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private setBarVisibleGone(Landroid/widget/RelativeLayout;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 158
    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/16 p0, 0x8

    .line 159
    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method private setGoneAndRemoveView(Landroid/widget/RelativeLayout;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 163
    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x8

    .line 164
    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 165
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private showBlurstrengthBar(Z)V
    .locals 0

    .line 414
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 416
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 418
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showCurValue(Ljava/lang/String;)V
    .locals 4

    .line 599
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 600
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    .line 601
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f06007e

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 602
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 603
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f07014f

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    .line 604
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v2, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 605
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    const/16 v2, 0x31

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 606
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    const/high16 v2, -0x1000000

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v3, v3, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 607
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 608
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f07013b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 609
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    :cond_0
    sget-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "showCurValue strText= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 612
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private showEyeenlargeBar(Z)V
    .locals 0

    .line 383
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 385
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 387
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showFirstLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 3

    .line 619
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->rotateUI(IZ)V

    if-eqz p1, :cond_2

    .line 622
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    .line 623
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 626
    :cond_0
    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mNeedAnimation:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    .line 627
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->doShowAnimation(Landroid/animation/Animator$AnimatorListener;)V

    .line 629
    :cond_1
    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private showSecondLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 634
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mDoAnimation:Z

    if-nez v0, :cond_1

    .line 652
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$1ShowSecondAnimator;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorView;)V

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->doShowAnimation(Landroid/animation/Animator$AnimatorListener;)V

    .line 653
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 654
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    invoke-virtual {p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    :cond_0
    const/4 p0, 0x0

    .line 656
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private showSkinbrightBar(Z)V
    .locals 0

    .line 352
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 354
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 356
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showSkinsoftenBar(Z)V
    .locals 0

    .line 321
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 323
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 325
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showSlenderfaceBar(Z)V
    .locals 0

    .line 290
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 292
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    .line 294
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private updateBlurstrength(I)V
    .locals 4

    .line 575
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_blur_strength_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 576
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v1

    const-string v3, "BEAUTY_BOKEH"

    invoke-virtual {v1, v3, v0, p1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeEffectSetting(Ljava/lang/String;II)V

    .line 577
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v2, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private updateEyeenlarge(I)V
    .locals 4

    .line 569
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_eyeenlarge_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 570
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v1

    const-string v3, "BEAUTY_EYE_ENLARGEMENT"

    invoke-virtual {v1, v3, v0, p1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeEffectSetting(Ljava/lang/String;II)V

    .line 571
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v2, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private updateSkinbright(I)V
    .locals 4

    .line 563
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_skinbright_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 564
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v1

    const-string v3, "BEAUTY_SKIN_BRIGHTNESS"

    invoke-virtual {v1, v3, v0, p1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeEffectSetting(Ljava/lang/String;II)V

    .line 565
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v2, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private updateSkinsoften(I)V
    .locals 4

    .line 557
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_skinsoften_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 558
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v1

    const-string v3, "BEAUTY_SOFT_SKIN"

    invoke-virtual {v1, v3, v0, p1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeEffectSetting(Ljava/lang/String;II)V

    .line 559
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, v2, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private updateSlenderface(I)V
    .locals 5

    .line 547
    sget-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[arc_debug] updateSlenderFace, progress = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 548
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_beautyshot_slenderface_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 549
    invoke-static {}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->getInstance()Lcom/arcsoft/camera/contentprovider/UsageDataManager;

    move-result-object v2

    const-string v4, "BEAUTY_FACE_SLENDER"

    invoke-virtual {v2, v4, v1, p1}, Lcom/arcsoft/camera/contentprovider/UsageDataManager;->changeEffectSetting(Ljava/lang/String;II)V

    .line 550
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v3, p1}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    .line 551
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    .line 553
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[arc_debug] updateSlenderFace, curValue = "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public hideSecondLevelIndicator()V
    .locals 1

    .line 214
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mDoAnimation:Z

    if-nez v0, :cond_0

    .line 215
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->doHideSecondLevelIndicator()V

    :cond_0
    return-void
.end method

.method public init(Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)V
    .locals 0

    .line 123
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    return-void
.end method

.method public initExposure()V
    .locals 3

    .line 544
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v1, "pref_camera_exposure_key"

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public isIndicatorSecondLevel()Z
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isVisibled(Landroid/view/View;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 201
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isVisibled(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 203
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isVisibled(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    .line 205
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isVisibled(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_3

    return v1

    .line 207
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isVisibled(Landroid/view/View;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v1

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method public onClick(Landroid/widget/RelativeLayout;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 532
    :cond_0
    instance-of v0, p1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v0, :cond_1

    .line 533
    check-cast p1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    .line 534
    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->isFirstLevel()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 535
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->clickIndicatorItemFirst(Lcom/arcsoft/camera/ui/indicator/IndicatorItem;)V

    .line 540
    :cond_1
    invoke-static {}, Lcom/arcsoft/camera/app/OrientationConfig;->getOrientationDirecton()I

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->rotateUI(IZ)V

    return-void
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_0

    .line 221
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->onLayoutOrientationChanged(Z)V

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_1

    .line 224
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->onLayoutOrientationChanged(Z)V

    .line 226
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_2

    .line 227
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->onLayoutOrientationChanged(Z)V

    .line 229
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_3

    .line 230
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->onLayoutOrientationChanged(Z)V

    .line 232
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_4

    .line 233
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->onLayoutOrientationChanged(Z)V

    .line 236
    :cond_4
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    if-eqz p0, :cond_5

    .line 237
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->onLayoutOrientationChanged(Z)V

    :cond_5
    return-void
.end method

.method public onPreviewRectChanged(Landroid/graphics/Rect;)V
    .locals 0

    .line 881
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mPreviewRect:Landroid/graphics/Rect;

    return-void
.end method

.method public onSwitchChanged(Landroid/view/View;Z)V
    .locals 1

    .line 874
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mListener:Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;

    if-eqz p1, :cond_0

    .line 875
    invoke-interface {p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView$onIndicateItemClickListener;->onSwicthButtonClick()V

    .line 877
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string p1, "default_scope"

    const-string v0, "pref_camera_front_angle_default"

    invoke-virtual {p0, p1, v0, p2}, Lcom/arcsoft/camera/settings/SettingsManager;->set(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public release()V
    .locals 3

    .line 128
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->removeView(Landroid/widget/RelativeLayout;)V

    const/4 v0, 0x0

    .line 129
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 130
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->removeView(Landroid/widget/RelativeLayout;)V

    .line 131
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 132
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->removeView(Landroid/widget/RelativeLayout;)V

    .line 133
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 134
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->removeView(Landroid/widget/RelativeLayout;)V

    .line 135
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 136
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->removeView(Landroid/widget/RelativeLayout;)V

    .line 137
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 139
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->removeView(Landroid/widget/RelativeLayout;)V

    .line 140
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    .line 141
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    invoke-direct {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->clearList(Ljava/util/List;)V

    .line 143
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 144
    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    return-void
.end method

.method public rotateFrontAngleBtn(I)V
    .locals 5

    const/16 v0, -0x5a

    const/4 v1, 0x0

    const/16 v2, 0xb4

    const/16 v3, -0xb4

    if-eqz p1, :cond_5

    const/4 v4, 0x1

    if-eq p1, v4, :cond_4

    const/4 v4, 0x2

    if-eq p1, v4, :cond_2

    const/4 v4, 0x3

    if-eq p1, v4, :cond_1

    :cond_0
    :goto_0
    move v0, v1

    goto :goto_1

    .line 842
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    if-ne p1, v2, :cond_6

    .line 843
    iput v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    goto :goto_1

    .line 830
    :cond_2
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    if-ne p1, v0, :cond_3

    move v0, v3

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_1

    :cond_4
    const/16 v0, 0x5a

    .line 837
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    if-ne p1, v3, :cond_6

    .line 838
    iput v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    goto :goto_1

    .line 826
    :cond_5
    iget p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    if-ne p1, v3, :cond_0

    .line 827
    iput v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    goto :goto_0

    .line 847
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mFrontAngleBtn:Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;->rotateFrontAngel(I)V

    .line 848
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCurrentOrientation:I

    return-void
.end method

.method public rotateUI(IZ)V
    .locals 3

    .line 751
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 752
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 753
    instance-of v2, v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v2, :cond_0

    .line 754
    check-cast v1, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-virtual {v1, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->rotateUI(IZ)V

    goto :goto_0

    .line 759
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_2

    .line 760
    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->rotateUI(IZ)V

    .line 761
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_3

    .line 762
    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->rotateUI(IZ)V

    .line 763
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_4

    .line 764
    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->rotateUI(IZ)V

    .line 765
    :cond_4
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_5

    .line 766
    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->rotateUI(IZ)V

    .line 767
    :cond_5
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-eqz v0, :cond_6

    .line 768
    invoke-virtual {v0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->rotateUI(IZ)V

    .line 770
    :cond_6
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->layoutIndicatorValueView(I)V

    .line 771
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->rotateFrontAngleBtn(I)V

    return-void
.end method

.method public setupBlurstrengthBar()V
    .locals 4

    const/16 v0, 0x2010

    .line 396
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 400
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_blur_strength_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 401
    sget-object v1, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[arc_debug] setupBlurstrengthBar, blur strength progress="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 402
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-nez v2, :cond_0

    const-string v2, "[arc_debug] setupBlurstrengthBar, new & init mBlurstrengthBar"

    .line 403
    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 404
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 405
    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->maxSeekBar:I

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnBlurstrengthChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    invoke-virtual {v1, v2, v0, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V

    .line 406
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 407
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    .line 408
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    const v3, 0x7f100041

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 410
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->updateProgress(I)V

    return-void
.end method

.method public setupEyeenlargeBar()V
    .locals 4

    const/16 v0, 0x2014

    .line 365
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 369
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_eyeenlarge_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 370
    sget-object v1, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[arc_debug] setupEyeenlargeBar, eyeenlarge progress="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 371
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-nez v2, :cond_0

    const-string v2, "[arc_debug] setupEyeenlargeBar, new & init mEyeenlargeBar"

    .line 372
    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 373
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 374
    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->maxSeekBar:I

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnEyeenlargeChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    invoke-virtual {v1, v2, v0, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V

    .line 375
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 376
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    .line 377
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    const v3, 0x7f100059

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 379
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->updateProgress(I)V

    return-void
.end method

.method public setupSkinbrightBar()V
    .locals 4

    const/16 v0, 0x2012

    .line 334
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 338
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_skinbright_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 339
    sget-object v1, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[arc_debug] setupSkinbrightBar, skinbright progress="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 340
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-nez v2, :cond_0

    const-string v2, "[arc_debug] setupSkinbrightBar, new & init mSkinbrightBar"

    .line 341
    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 342
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 343
    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->maxSeekBar:I

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnSkinbrightChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    invoke-virtual {v1, v2, v0, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V

    .line 344
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 345
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    .line 346
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    const v3, 0x7f100075

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 348
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->updateProgress(I)V

    return-void
.end method

.method public setupSkinsoftenBar()V
    .locals 4

    const/16 v0, 0x2011

    .line 303
    iput v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 307
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v1}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v1

    const-string v2, "pref_beautyshot_skinsoften_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 308
    sget-object v1, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[arc_debug] setupSkinsoftenBar, skinsoften progress="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 309
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-nez v2, :cond_0

    const-string v2, "[arc_debug] setupSkinsoftenBar, new & init mSkinsoftenBar"

    .line 310
    invoke-static {v1, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 311
    new-instance v1, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 312
    iget v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->maxSeekBar:I

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnSkinsoftenChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    invoke-virtual {v1, v2, v0, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V

    .line 313
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 314
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    .line 315
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    const v3, 0x7f100077

    invoke-virtual {v2, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 317
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->updateProgress(I)V

    return-void
.end method

.method public setupSlenderfaceBar()V
    .locals 5

    .line 269
    sget-object v0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "[arc_debug] setupSlenderfaceBar +"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const/16 v1, 0x2013

    .line 270
    iput v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    const-string v1, "[arc_debug] setupSlenderfaceBar, hideFirstLevelLayout"

    .line 272
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 275
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_beautyshot_slenderface_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 276
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[arc_debug] setupSlenderfaceBar, slenderFace progress="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 277
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    if-nez v2, :cond_0

    const-string v2, "[arc_debug] setupSlenderfaceBar, mSlenderfaceBar is null"

    .line 278
    invoke-static {v0, v2}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 279
    new-instance v2, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    .line 280
    iget v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->maxSeekBar:I

    iget-object v4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mOnSlenderfaceChangeListener:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;

    invoke-virtual {v2, v3, v1, v4}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->init(IILcom/arcsoft/camera/ui/indicator/IndicatorSeekBar$OnValueChangedListener;)V

    .line 281
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mRootView:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 282
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setVisibility(I)V

    .line 283
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    const v4, 0x7f100076

    invoke-virtual {v3, v4}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 285
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;->updateProgress(I)V

    const-string p0, "[arc_debug] setupSlenderfaceBar -"

    .line 286
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public showBeautyIndicator(Z)V
    .locals 7

    .line 242
    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 245
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 247
    invoke-static {}, Lcom/arcsoft/camera/ui/indicator/IndicatorDef;->getBeautyList()[I

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, v0, v2

    .line 248
    iget-object v4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mItemBuilder:Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;

    iget-object v5, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mAppController:Lcom/arcsoft/camera/app/AppController;

    iget-object v6, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mCameraDevice:Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;

    invoke-virtual {v4, v3, v5, v6}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemBuilder;->getIndicatorItem(ILcom/arcsoft/camera/app/AppController;Lcom/arcsoft/camera2/portability/CameraAgent$CameraProxy;)Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v4, 0x1

    .line 251
    invoke-virtual {v3, v4}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->setFirstLevel(Z)V

    .line 252
    iget-object v4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 256
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    if-nez v0, :cond_4

    .line 257
    new-instance v0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    if-eqz p1, :cond_3

    .line 259
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mFrontAngleBtn:Lcom/arcsoft/camera/ui/SwitchButtonForFrontAngel;

    const/16 v1, 0x48

    const/16 v2, 0x30

    invoke-virtual {v0, p1, v1, v2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->addItemView(Landroid/view/View;II)V

    .line 260
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsList:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->initItemsList(Ljava/util/List;)V

    .line 262
    :cond_4
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->showFirstLevelLayout(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)V

    return-void
.end method

.method public showFirstLevelIndicator(Z)V
    .locals 0

    .line 193
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBeautyItemsLayout:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 194
    :goto_0
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showSecondLevelIndicator(Z)V
    .locals 1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    .line 177
    iput p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mClickKey:I

    .line 178
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSlenderfaceBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setBarVisibleGone(Landroid/widget/RelativeLayout;)V

    .line 179
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinsoftenBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setBarVisibleGone(Landroid/widget/RelativeLayout;)V

    .line 180
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mSkinbrightBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setBarVisibleGone(Landroid/widget/RelativeLayout;)V

    .line 181
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mEyeenlargeBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setBarVisibleGone(Landroid/widget/RelativeLayout;)V

    .line 182
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mBlurstrengthBar:Lcom/arcsoft/camera/ui/indicator/IndicatorSeekBar;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->setBarVisibleGone(Landroid/widget/RelativeLayout;)V

    .line 185
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->isVisibled(Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 186
    iget-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->mIndicatorValueView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 188
    :cond_0
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorView;->clearItemSelected()V

    :cond_1
    return-void
.end method
