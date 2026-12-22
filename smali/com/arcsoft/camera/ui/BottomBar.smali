.class public Lcom/arcsoft/camera/ui/BottomBar;
.super Landroid/widget/RelativeLayout;
.source "BottomBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnTouchListener;
.implements Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arcsoft/camera/ui/BottomBar$Scene;,
        Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;,
        Lcom/arcsoft/camera/ui/BottomBar$PmkCaptureAnimationFinishedListener;
    }
.end annotation


# static fields
.field public static final FRAME_NUM:I = 0x15

.field public static final SCENECAPTURE:I = 0x1

.field public static final SCENEREVIEW:I = 0x0

.field public static final SCENE_MEDIA_TYPE_IMAGE:I = 0x1

.field public static final SCENE_MEDIA_TYPE_VIDEO:I


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private mAppController:Lcom/arcsoft/camera/app/AppController;

.field private mBackButton:Landroid/widget/ImageView;

.field private mBackEnabled:Z

.field private mBackVisibility:I

.field private mBeforeSceneStartWork:Z

.field private mClickListener:Landroid/view/View$OnClickListener;

.field private final mContext:Landroid/content/Context;

.field private mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

.field private mCurrentOrientation:I

.field private mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

.field private mGalleryVisibility:I

.field private mLayoutCapture:Landroid/view/View;

.field private mLayoutCaptureVisibility:I

.field private mMainHandler:Landroid/os/Handler;

.field private mNeedInitFirstTime:Z

.field private mQuickMotionView:Landroid/widget/TextView;

.field private mRecordButton:Landroid/widget/ImageView;

.field private mRecordVisibility:I

.field private mRecordingTimeView:Landroid/widget/TextView;

.field private mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

.field private mShutterBtnResId:I

.field private mShutterButton:Landroid/widget/ImageView;

.field private mShutterVisibility:I

.field private mTimerCancleButton:Landroid/widget/ImageView;

.field private mTouchListener:Landroid/view/View$OnTouchListener;

.field private mbGalleryEnabled:Z

.field private mbRecordEnabled:Z

.field private mbShutterEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 91
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 43
    new-instance p2, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 p2, 0x4

    .line 70
    iput p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryVisibility:I

    const/4 p2, 0x0

    .line 79
    iput-object p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 80
    iput-object p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const/4 p2, 0x0

    .line 83
    iput p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurrentOrientation:I

    const p2, 0x7f0800b5

    .line 84
    iput p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    .line 92
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mContext:Landroid/content/Context;

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mNeedInitFirstTime:Z

    .line 94
    sget-object p2, Lcom/arcsoft/camera/ui/BottomBar$Scene;->CAPTURE:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    iput-object p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    .line 95
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBeforeSceneStartWork:Z

    return-void
.end method

.method static synthetic access$700(Lcom/arcsoft/camera/ui/BottomBar;)Lcom/arcsoft/camera/ui/GalleryThumbnail;
    .locals 0

    .line 42
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    return-object p0
.end method

.method private getIntentRelatedButtonVisible()I
    .locals 0

    .line 272
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-nez p0, :cond_0

    const/16 p0, 0x8

    return p0

    .line 274
    :cond_0
    invoke-static {p0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$000(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private getShutterBtnNormalId()I
    .locals 0

    .line 595
    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    sparse-switch p0, :sswitch_data_0

    return p0

    :sswitch_0
    const p0, 0x7f0800f7

    return p0

    :sswitch_1
    const p0, 0x7f0800f6

    return p0

    :sswitch_2
    const p0, 0x7f0800f5

    return p0

    :sswitch_3
    const p0, 0x7f0800d6

    return p0

    :sswitch_4
    const p0, 0x7f0800d5

    return p0

    :sswitch_5
    const p0, 0x7f0800b5

    return p0

    :sswitch_data_0
    .sparse-switch
        0x7f0800b6 -> :sswitch_5
        0x7f0800d7 -> :sswitch_4
        0x7f0800d8 -> :sswitch_3
        0x7f0800f5 -> :sswitch_2
        0x7f0800f6 -> :sswitch_1
        0x7f0800f7 -> :sswitch_0
    .end sparse-switch
.end method

.method private getShutterBtnPressedId()I
    .locals 0

    .line 575
    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    sparse-switch p0, :sswitch_data_0

    return p0

    :sswitch_0
    const p0, 0x7f0800f7

    return p0

    :sswitch_1
    const p0, 0x7f0800f6

    return p0

    :sswitch_2
    const p0, 0x7f0800f5

    return p0

    :sswitch_3
    const p0, 0x7f0800d8

    return p0

    :sswitch_4
    const p0, 0x7f0800d7

    return p0

    :sswitch_5
    const p0, 0x7f0800b6

    return p0

    :sswitch_data_0
    .sparse-switch
        0x7f0800b5 -> :sswitch_5
        0x7f0800d5 -> :sswitch_4
        0x7f0800d6 -> :sswitch_3
        0x7f0800f5 -> :sswitch_2
        0x7f0800f6 -> :sswitch_1
        0x7f0800f7 -> :sswitch_0
    .end sparse-switch
.end method

.method private initLayoutCapture(Landroid/view/View;)V
    .locals 2

    const v0, 0x7f0901d1

    .line 189
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    .line 190
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 192
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setSoundEffectsEnabled(Z)V

    const v0, 0x7f090189

    .line 193
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    const v0, 0x7f090058

    .line 194
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    const v0, 0x7f09020c

    .line 195
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    const v0, 0x7f0900e2

    .line 196
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arcsoft/camera/ui/GalleryThumbnail;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    .line 197
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-virtual {v0, p0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 200
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09018a

    .line 202
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordingTimeView:Landroid/widget/TextView;

    const v0, 0x7f090186

    .line 203
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mQuickMotionView:Landroid/widget/TextView;

    const/4 v0, 0x4

    .line 204
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 205
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    return-void
.end method

.method private initViews()V
    .locals 1

    const v0, 0x7f09010c

    .line 167
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCapture:Landroid/view/View;

    .line 169
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->initLayoutCapture(Landroid/view/View;)V

    .line 171
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->isLandscape()Z

    move-result v0

    .line 172
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->optimalLayoutParams(Z)V

    return-void
.end method

.method private isLandscape()Z
    .locals 1

    .line 208
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private optimalLayoutParams(Z)V
    .locals 2

    .line 212
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    .line 218
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 219
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070094

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const/16 v0, 0x50

    .line 220
    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 221
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070096

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 223
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private releaseLayoutCapture()V
    .locals 3

    .line 227
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 228
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz v0, :cond_1

    .line 230
    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 231
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    const/16 v2, 0x8

    if-eqz v0, :cond_2

    .line 232
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 233
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 236
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 237
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 238
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 240
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_4

    .line 241
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    :cond_4
    iput-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    .line 243
    iput-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    .line 244
    iput-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    .line 245
    iput-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    .line 246
    iput-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    return-void
.end method

.method private releaseViews()V
    .locals 1

    .line 183
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->removeAllViews()V

    const/4 v0, 0x0

    .line 184
    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCapture:Landroid/view/View;

    .line 185
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->releaseLayoutCapture()V

    return-void
.end method

.method private restoreButtonVisableStatus()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    iget v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordVisibility:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 129
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    iget v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryVisibility:I

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    .line 130
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private setShutterButtonEnabledEx(Z)V
    .locals 1

    .line 518
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 519
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonImportantToA11y(Z)V

    return-void
.end method


# virtual methods
.method public backupButtonEnableStatus()V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mbShutterEnabled:Z

    .line 108
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mbRecordEnabled:Z

    .line 109
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mbGalleryEnabled:Z

    .line 110
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackEnabled:Z

    return-void
.end method

.method public backupButtonVisableStatus()V
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordVisibility:I

    .line 123
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->getVisibility()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryVisibility:I

    .line 124
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getVisibility()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackVisibility:I

    return-void
.end method

.method public backupLayoutVisable()V
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCapture:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCaptureVisibility:I

    return-void
.end method

.method public captureHideTimerCancelBtn()V
    .locals 2

    .line 325
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 328
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p0, :cond_1

    .line 329
    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public enableButton(IZ)V
    .locals 1

    const v0, 0x7f090058

    if-eq p1, v0, :cond_2

    const v0, 0x7f0900e2

    if-eq p1, v0, :cond_1

    const v0, 0x7f090189

    if-eq p1, v0, :cond_0

    return-void

    .line 618
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    goto :goto_0

    .line 621
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    .line 622
    invoke-virtual {p0, p2}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->enableButton(Z)V

    goto :goto_0

    .line 625
    :cond_2
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    :goto_0
    if-eqz p0, :cond_3

    .line 631
    invoke-virtual {p0, p2}, Landroid/view/View;->setEnabled(Z)V

    :cond_3
    return-void
.end method

.method public getQuickMotionView()Landroid/widget/TextView;
    .locals 0

    .line 692
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mQuickMotionView:Landroid/widget/TextView;

    return-object p0
.end method

.method public getRecordingTimeView()Landroid/widget/TextView;
    .locals 0

    .line 688
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordingTimeView:Landroid/widget/TextView;

    return-object p0
.end method

.method public hideShutterBtn()V
    .locals 1

    .line 334
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    const/4 v0, 0x4

    .line 335
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public hideTimerCancleBtn()V
    .locals 2

    .line 316
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/16 v1, 0x8

    .line 317
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 319
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 320
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public init(Lcom/arcsoft/camera/app/AppController;Landroid/os/Handler;)V
    .locals 0

    .line 134
    iput-object p2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mMainHandler:Landroid/os/Handler;

    .line 135
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 136
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 137
    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    .line 138
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->initViews()V

    .line 139
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->updateViews()V

    return-void
.end method

.method public isInIntentReview()Z
    .locals 0

    .line 486
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$000(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public isShutterButtonEnabled()Z
    .locals 0

    .line 278
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/widget/ImageView;->isEnabled()Z

    move-result p0

    return p0
.end method

.method public onCapturing(Z)V
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$100(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 291
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->backupButtonVisableStatus()V

    .line 292
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    .line 293
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 294
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 302
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->restoreButtonVisableStatus()V

    .line 303
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 544
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 551
    :sswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mClickListener:Landroid/view/View$OnClickListener;

    if-eqz p0, :cond_0

    .line 552
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x8000001 -> :sswitch_0
        0x7f090058 -> :sswitch_0
        0x7f090189 -> :sswitch_0
        0x7f0901d1 -> :sswitch_0
        0x7f09020c -> :sswitch_0
    .end sparse-switch
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 1

    .line 464
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->backupLayoutVisable()V

    .line 466
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->backupButtonEnableStatus()V

    .line 468
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->backupButtonVisableStatus()V

    .line 470
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->releaseViews()V

    .line 472
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mContext:Landroid/content/Context;

    const v0, 0x7f0c001e

    invoke-static {p1, v0, p0}, Lcom/arcsoft/camera/ui/BottomBar;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 474
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->initViews()V

    .line 476
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->restoreButtonVisableStatus()V

    .line 478
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->restoreButtonEnableStatus()V

    .line 480
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->restoreLayoutVisable()V

    .line 482
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->updateViews()V

    return-void
.end method

.method public onPreRecording()V
    .locals 1

    const/4 v0, 0x1

    .line 351
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBeforeSceneStartWork:Z

    return-void
.end method

.method public onRecording(Z)V
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$100(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$200(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    xor-int/lit8 p1, p1, 0x1

    .line 358
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBeforeSceneStartWork:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V
    .locals 0

    const-string p1, "pref_camera_countdown_duration_key"

    .line 754
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "pref_camera_touchcapture_key"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 756
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshShutterBtn()V

    :cond_1
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 562
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 563
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->getShutterBtnPressedId()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    .line 564
    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 565
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 566
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->getShutterBtnNormalId()I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    .line 567
    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 569
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTouchListener:Landroid/view/View$OnTouchListener;

    if-eqz p0, :cond_2

    .line 570
    invoke-interface {p0, p1, p2}, Landroid/view/View$OnTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public performClick(I)V
    .locals 1

    const v0, 0x7f0901d1

    if-ne p1, v0, :cond_0

    .line 282
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    .line 283
    invoke-virtual {p0}, Landroid/widget/ImageView;->performClick()Z

    :cond_0
    return-void
.end method

.method public refreshGalleryThumbnail(JLcom/arcsoft/camera/systemmgr/MediaUriManager;)V
    .locals 1

    .line 443
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz v0, :cond_0

    .line 444
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mMainHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->refreshGallery(Landroid/os/Handler;JLcom/arcsoft/camera/systemmgr/MediaUriManager;)V

    :cond_0
    return-void
.end method

.method public refreshGalleryThumbnail(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 449
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz v0, :cond_1

    .line 450
    invoke-virtual {v0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 451
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryVisibility:I

    .line 453
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->refreshGallery(Landroid/graphics/Bitmap;)V

    :cond_1
    return-void
.end method

.method public refreshIntentRelatedButton()V
    .locals 1

    .line 438
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 439
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/BottomBar;->getIntentRelatedButtonVisible()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public refreshLayout()V
    .locals 2

    .line 422
    sget-object v0, Lcom/arcsoft/camera/ui/BottomBar$2;->$SwitchMap$com$arcsoft$camera$ui$BottomBar$Scene:[I

    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 427
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCapture:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 424
    :cond_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCapture:Landroid/view/View;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public refreshShutterBtn()V
    .locals 4

    .line 143
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v1, "default_scope"

    const-string v2, "pref_camera_touchcapture_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 144
    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object v2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {v2}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pref_camera_countdown_duration_key"

    invoke-virtual {v1, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v2, 0x7f0800b5

    .line 146
    iput v2, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    const/16 v2, 0xa

    const/4 v3, 0x3

    if-eqz v0, :cond_2

    if-ne v1, v3, :cond_0

    const v0, 0x7f0800f7

    .line 149
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    goto :goto_0

    :cond_0
    if-ne v1, v2, :cond_1

    const v0, 0x7f0800f6

    .line 151
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    goto :goto_0

    :cond_1
    const v0, 0x7f0800f5

    .line 153
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    goto :goto_0

    :cond_2
    if-ne v1, v3, :cond_3

    const v0, 0x7f0800d6

    .line 157
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    goto :goto_0

    :cond_3
    if-ne v1, v2, :cond_4

    const v0, 0x7f0800d5

    .line 159
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    .line 163
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterBtnResId:I

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public releaseGalleryThumbnailThread()V
    .locals 0

    .line 458
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz p0, :cond_0

    .line 459
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->releaseThread()V

    :cond_0
    return-void
.end method

.method public restoreButtonEnableStatus()V
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mbShutterEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 115
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    iget-boolean v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mbRecordEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 116
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    iget-boolean v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mbGalleryEnabled:Z

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setEnabled(Z)V

    .line 117
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    iget-boolean p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackEnabled:Z

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setEnabled(Z)V

    return-void
.end method

.method public restoreLayoutVisable()V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCapture:Landroid/view/View;

    iget p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mLayoutCaptureVisibility:I

    invoke-virtual {v0, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public rotateUI(I)V
    .locals 3

    const/16 v0, -0x5a

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    :cond_0
    move v0, v1

    goto :goto_0

    .line 707
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurrentOrientation:I

    if-ne p1, v0, :cond_2

    const/16 v0, -0xb4

    goto :goto_0

    :cond_2
    const/16 v0, 0xb4

    goto :goto_0

    :cond_3
    const/16 v0, 0x5a

    .line 720
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    int-to-float v1, v0

    .line 721
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 724
    :cond_5
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz p1, :cond_6

    int-to-float v1, v0

    .line 725
    invoke-virtual {p1, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setRotation(F)V

    .line 728
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_7

    int-to-float v1, v0

    .line 729
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 732
    :cond_7
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_8

    int-to-float v1, v0

    .line 733
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 736
    :cond_8
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordingTimeView:Landroid/widget/TextView;

    if-eqz p1, :cond_9

    int-to-float v1, v0

    .line 737
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 740
    :cond_9
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_a

    int-to-float v1, v0

    .line 741
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 744
    :cond_a
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mQuickMotionView:Landroid/widget/TextView;

    if-eqz p1, :cond_b

    int-to-float v1, v0

    .line 745
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setRotation(F)V

    .line 748
    :cond_b
    iput v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurrentOrientation:I

    return-void
.end method

.method public setBottomBarClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 494
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setBottomBarTouchListener(Landroid/view/View$OnTouchListener;)V
    .locals 0

    .line 490
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public setGalleryButtonEnabled(Z)V
    .locals 2

    .line 523
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$100(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 525
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    new-instance v1, Lcom/arcsoft/camera/ui/BottomBar$1;

    invoke-direct {v1, p0, p1}, Lcom/arcsoft/camera/ui/BottomBar$1;-><init>(Lcom/arcsoft/camera/ui/BottomBar;Z)V

    invoke-virtual {v0, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public setShutterButtonEnabled(Z)V
    .locals 1

    .line 506
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$100(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 512
    :cond_0
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonEnabledEx(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setShutterButtonImportantToA11y(Z)V
    .locals 1

    .line 537
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$100(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 539
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, 0x2

    :goto_0
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImportantForAccessibility(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method public setShutterButtonState(Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;)V
    .locals 2

    .line 254
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 255
    sget-object v0, Lcom/arcsoft/camera/ui/BottomBar$2;->$SwitchMap$com$arcsoft$camera$ui$BottomBar$ShutterButtonState:[I

    invoke-virtual {p1}, Lcom/arcsoft/camera/ui/BottomBar$ShutterButtonState;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 263
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonEnabledEx(Z)V

    goto :goto_0

    .line 260
    :cond_1
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonEnabledEx(Z)V

    goto :goto_0

    .line 257
    :cond_2
    invoke-direct {p0, v0}, Lcom/arcsoft/camera/ui/BottomBar;->setShutterButtonEnabledEx(Z)V

    :cond_3
    :goto_0
    return-void
.end method

.method public showBottomBarExceptShutterBtn(I)V
    .locals 1

    .line 344
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mBackButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 345
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 346
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz p0, :cond_1

    .line 347
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showGallery(Z)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 177
    :goto_0
    iput p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryVisibility:I

    .line 178
    invoke-virtual {v0, p1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public showGalleryRecordButton()V
    .locals 2

    .line 696
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mRecordButton:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 697
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mGalleryButton:Lcom/arcsoft/camera/ui/GalleryThumbnail;

    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/ui/GalleryThumbnail;->setVisibility(I)V

    return-void
.end method

.method public showShutterBtn()V
    .locals 1

    .line 339
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    .line 340
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public showTimerCancleBtn()V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mTimerCancleButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 309
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 310
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mShutterButton:Landroid/widget/ImageView;

    if-eqz p0, :cond_1

    const/4 v0, 0x4

    .line 311
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public switchToCapture()V
    .locals 2

    .line 377
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$300(Lcom/arcsoft/camera/ui/BottomBar$Scene;)I

    move-result v0

    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$000(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/ui/BottomBar;->switchToCaptureParams(IZ)V

    return-void
.end method

.method public switchToCaptureParams(IZ)V
    .locals 3

    .line 381
    sget-object v0, Lcom/arcsoft/camera/ui/BottomBar$2;->$SwitchMap$com$arcsoft$camera$ui$BottomBar$Scene:[I

    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 390
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v1, v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$400(ILcom/arcsoft/camera/ui/BottomBar$Scene;)Lcom/arcsoft/camera/ui/BottomBar$Scene;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    .line 391
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshLayout()V

    goto :goto_0

    .line 383
    :cond_1
    iget-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mNeedInitFirstTime:Z

    if-eqz v0, :cond_2

    .line 384
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v1, v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$400(ILcom/arcsoft/camera/ui/BottomBar$Scene;)Lcom/arcsoft/camera/ui/BottomBar$Scene;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    .line 385
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshLayout()V

    const/4 v0, 0x0

    .line 386
    iput-boolean v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mNeedInitFirstTime:Z

    .line 397
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$300(Lcom/arcsoft/camera/ui/BottomBar$Scene;)I

    move-result v0

    if-eq v0, p1, :cond_3

    .line 398
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v0, p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$500(Lcom/arcsoft/camera/ui/BottomBar$Scene;I)V

    .line 401
    :cond_3
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {p1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$000(Lcom/arcsoft/camera/ui/BottomBar$Scene;)Z

    move-result p1

    if-eq p1, p2, :cond_4

    .line 402
    iget-object p1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {p1, p2}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$600(Lcom/arcsoft/camera/ui/BottomBar$Scene;Z)V

    .line 403
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshIntentRelatedButton()V

    :cond_4
    return-void
.end method

.method public switchToReview()V
    .locals 2

    .line 408
    sget-object v0, Lcom/arcsoft/camera/ui/BottomBar$2;->$SwitchMap$com$arcsoft$camera$ui$BottomBar$Scene:[I

    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 410
    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-static {v0, v1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->access$400(ILcom/arcsoft/camera/ui/BottomBar$Scene;)Lcom/arcsoft/camera/ui/BottomBar$Scene;

    move-result-object v0

    iput-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    .line 411
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshLayout()V

    :goto_0
    return-void
.end method

.method public updateViews()V
    .locals 2

    .line 363
    sget-object v0, Lcom/arcsoft/camera/ui/BottomBar$2;->$SwitchMap$com$arcsoft$camera$ui$BottomBar$Scene:[I

    iget-object v1, p0, Lcom/arcsoft/camera/ui/BottomBar;->mCurScene:Lcom/arcsoft/camera/ui/BottomBar$Scene;

    invoke-virtual {v1}, Lcom/arcsoft/camera/ui/BottomBar$Scene;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 365
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BottomBar;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    .line 367
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BottomBar;->refreshIntentRelatedButton()V

    :goto_0
    return-void
.end method
