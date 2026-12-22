.class public Lcom/arcsoft/camera/ui/TopBar;
.super Landroid/widget/LinearLayout;
.source "TopBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;


# static fields
.field public static final FLASH_AUTO:I = 0x1

.field public static final FLASH_OFF:I = 0x0

.field public static final FLASH_ON:I = 0x2

.field private static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field public static final VIDEO_FLASH_OFF:I = 0x1

.field public static final VIDEO_FLASH_TORCH:I


# instance fields
.field private mAppController:Lcom/arcsoft/camera/app/AppController;

.field private mBtnFrontBack:Landroid/widget/ImageView;

.field private mBtnMirror:Landroid/widget/ImageView;

.field private mBtnResolution:Landroid/widget/ImageView;

.field private mBtnSetting:Landroid/widget/ImageView;

.field private mBtnTimer:Landroid/widget/ImageView;

.field private mBtnTouchCapture:Landroid/widget/ImageView;

.field private mClickListener:Landroid/view/View$OnClickListener;

.field private mContext:Landroid/content/Context;

.field private mCurrentOrientation:I

.field private mMirrorLayout:Landroid/widget/RelativeLayout;

.field private mResolutionLayout:Landroid/widget/RelativeLayout;

.field private mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

.field private mTimerLayout:Landroid/widget/RelativeLayout;

.field private mTouchCaptureLayout:Landroid/widget/RelativeLayout;

.field private mbCapturing:Z

.field private screenWidht:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "TopBar"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 39
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    .line 40
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    .line 41
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    .line 42
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnResolution:Landroid/widget/ImageView;

    .line 43
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTouchCapture:Landroid/widget/ImageView;

    .line 44
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnMirror:Landroid/widget/ImageView;

    .line 46
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    .line 47
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    .line 48
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    .line 49
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mMirrorLayout:Landroid/widget/RelativeLayout;

    .line 51
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 52
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const/4 p2, 0x0

    .line 56
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mbCapturing:Z

    .line 58
    iput p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mCurrentOrientation:I

    .line 59
    iput p2, p0, Lcom/arcsoft/camera/ui/TopBar;->screenWidht:I

    .line 63
    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 39
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    .line 40
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    .line 41
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    .line 42
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnResolution:Landroid/widget/ImageView;

    .line 43
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTouchCapture:Landroid/widget/ImageView;

    .line 44
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnMirror:Landroid/widget/ImageView;

    .line 46
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    .line 47
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    .line 48
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    .line 49
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mMirrorLayout:Landroid/widget/RelativeLayout;

    .line 51
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 52
    iput-object p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const/4 p2, 0x0

    .line 56
    iput-boolean p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mbCapturing:Z

    .line 58
    iput p2, p0, Lcom/arcsoft/camera/ui/TopBar;->mCurrentOrientation:I

    .line 59
    iput p2, p0, Lcom/arcsoft/camera/ui/TopBar;->screenWidht:I

    .line 68
    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    return-void
.end method

.method private initLayout(Z)V
    .locals 4

    .line 160
    sget-object v0, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "initLayout   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 161
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initLayout   isLandscape: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 163
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    .line 164
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/4 v2, -0x2

    .line 165
    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 166
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const p1, 0x7f09006b

    .line 168
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    const/4 v2, 0x1

    .line 169
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 170
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09006a

    .line 173
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    .line 174
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 175
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09020d

    .line 177
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    const p1, 0x7f09018d

    .line 178
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    const p1, 0x7f090218

    .line 179
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    const p1, 0x7f090137

    .line 180
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mMirrorLayout:Landroid/widget/RelativeLayout;

    const p1, 0x7f09006c

    .line 182
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    .line 183
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_0

    .line 184
    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    const p1, 0x7f090069

    .line 187
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnResolution:Landroid/widget/ImageView;

    .line 188
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_1

    .line 189
    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    :cond_1
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->refreshResolutionBtn()V

    const p1, 0x7f09006d

    .line 194
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTouchCapture:Landroid/widget/ImageView;

    .line 195
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_2

    .line 196
    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    const p1, 0x7f090067

    .line 198
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnMirror:Landroid/widget/ImageView;

    .line 199
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mMirrorLayout:Landroid/widget/RelativeLayout;

    if-eqz p1, :cond_3

    .line 200
    invoke-virtual {p1, p0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    :cond_3
    iget p1, p0, Lcom/arcsoft/camera/ui/TopBar;->screenWidht:I

    if-lez p1, :cond_4

    const/high16 v2, 0x42400000    # 48.0f

    .line 205
    iget-object v3, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr p1, v2

    div-int/lit8 p1, p1, 0x3

    if-lez p1, :cond_4

    .line 207
    iget-object v2, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 208
    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 209
    iget-object v3, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v3, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 211
    iget-object v2, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 212
    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 213
    iget-object v3, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v3, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 215
    iget-object v2, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 216
    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 217
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v2}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    :cond_4
    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public enableButton(IZ)V
    .locals 3

    .line 115
    sget-object v0, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enableButton, resId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", enable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    packed-switch p1, :pswitch_data_0

    return-void

    .line 125
    :pswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    goto :goto_0

    .line 119
    :pswitch_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    goto :goto_0

    .line 122
    :pswitch_2
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    .line 130
    :goto_0
    invoke-virtual {p0, p2}, Landroid/widget/ImageView;->setEnabled(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x7f09006a
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public getResolutionId()I
    .locals 5

    .line 296
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03001b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 299
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    const v2, 0x7f030019

    invoke-static {v1, v2}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v1

    .line 302
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v2, "default_scope"

    const-string v3, "pref_camera_picturesize_front_key"

    invoke-virtual {p0, v2, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 303
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const v3, 0x7f08010c

    if-eqz v2, :cond_0

    return v3

    :cond_0
    const/4 v2, 0x0

    .line 306
    :goto_0
    array-length v4, v0

    if-ge v2, v4, :cond_2

    .line 307
    aget-object v4, v0, v2

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 308
    aget v3, v1, v2

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v3
.end method

.method public getTimerResId()I
    .locals 4

    .line 281
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030020

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    .line 282
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    const v2, 0x7f03001e

    invoke-static {v1, v2}, Lcom/arcsoft/camera/ui/UIGlobalDef;->overrideImageIds(Landroid/content/Context;I)[I

    move-result-object v1

    .line 284
    iget-object v2, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p0}, Lcom/arcsoft/camera/app/AppController;->getCameraScope()Ljava/lang/String;

    move-result-object p0

    const-string v3, "pref_camera_countdown_duration_key"

    invoke-virtual {v2, p0, v3}, Lcom/arcsoft/camera/settings/SettingsManager;->getInteger(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v2, 0x0

    .line 285
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 286
    aget v3, v0, v2

    if-ne p0, v3, :cond_0

    .line 287
    aget p0, v1, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const p0, 0x7f0800e3

    :goto_1
    return p0
.end method

.method public init(Lcom/arcsoft/camera/app/AppController;)V
    .locals 3

    .line 72
    sget-object v0, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "init   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 74
    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    .line 75
    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getSettingsManager()Lcom/arcsoft/camera/settings/SettingsManager;

    move-result-object p1

    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    .line 76
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "window"

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    .line 77
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 78
    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 79
    iget p1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput p1, p0, Lcom/arcsoft/camera/ui/TopBar;->screenWidht:I

    .line 81
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne p1, v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 83
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iput v1, p0, Lcom/arcsoft/camera/ui/TopBar;->screenWidht:I

    goto :goto_1

    .line 85
    :cond_1
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iput v1, p0, Lcom/arcsoft/camera/ui/TopBar;->screenWidht:I

    .line 86
    :goto_1
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->initLayout(Z)V

    .line 87
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    invoke-virtual {p1, p0}, Lcom/arcsoft/camera/settings/SettingsManager;->addListener(Lcom/arcsoft/camera/settings/SettingsManager$OnSettingChangedListener;)V

    const-string p0, "init   --->"

    .line 89
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onCapturing(Z)V
    .locals 3

    .line 134
    sget-object v0, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onCapturing   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 136
    iget-boolean v1, p0, Lcom/arcsoft/camera/ui/TopBar;->mbCapturing:Z

    if-ne v1, p1, :cond_0

    return-void

    .line 140
    :cond_0
    iput-boolean p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mbCapturing:Z

    .line 142
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCapturing   isCapturing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 145
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x4

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 146
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 147
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mMirrorLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 148
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_0

    .line 150
    :cond_1
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mTimerLayout:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 151
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mResolutionLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 152
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mMirrorLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 153
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mTouchCaptureLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :goto_0
    const-string p0, "onCapturing   --->"

    .line 156
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 248
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 253
    :sswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mClickListener:Landroid/view/View$OnClickListener;

    if-eqz p0, :cond_0

    .line 254
    invoke-interface {p0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f090137 -> :sswitch_0
        0x7f09018d -> :sswitch_0
        0x7f09020d -> :sswitch_0
        0x7f090218 -> :sswitch_0
    .end sparse-switch
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 5

    .line 225
    sget-object v0, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "onLayoutOrientationChanged   <---"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 226
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onLayoutOrientationChanged   isLandscape: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 229
    iget-object v1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->isEnabled()Z

    move-result v1

    .line 230
    iget-object v2, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->isEnabled()Z

    move-result v2

    .line 232
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->removeAllViews()V

    .line 234
    iget-object v3, p0, Lcom/arcsoft/camera/ui/TopBar;->mContext:Landroid/content/Context;

    const v4, 0x7f0c007e

    invoke-static {v3, v4, p0}, Lcom/arcsoft/camera/ui/TopBar;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 236
    invoke-direct {p0, p1}, Lcom/arcsoft/camera/ui/TopBar;->initLayout(Z)V

    .line 238
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mAppController:Lcom/arcsoft/camera/app/AppController;

    invoke-interface {p1}, Lcom/arcsoft/camera/app/AppController;->getCameraIntent()Landroid/content/Intent;

    .line 240
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 241
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setEnabled(Z)V

    const-string p0, "onLayoutOrientationChanged   --->"

    .line 243
    invoke-static {v0, p0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public onSettingChanged(Lcom/arcsoft/camera/settings/SettingsManager;Ljava/lang/String;)V
    .locals 3

    .line 263
    sget-object p1, Lcom/arcsoft/camera/ui/TopBar;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "onSettingChanged   <---"

    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 264
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "refreshMode   key: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    const-string v1, "pref_camera_countdown_duration_key"

    .line 266
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 267
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->refreshTimer()V

    goto :goto_0

    :cond_0
    const-string v1, "pref_camera_mirror_key"

    .line 268
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 269
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->refreshMirrorBtn()V

    goto :goto_0

    :cond_1
    const-string v1, "pref_camera_touchcapture_key"

    .line 270
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 271
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->refreshTouchCaptureBtn()V

    goto :goto_0

    :cond_2
    const-string v1, "pref_camera_picturesize_front_key"

    .line 272
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 273
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->refreshResolutionBtn()V

    .line 276
    :cond_3
    :goto_0
    invoke-static {p1, v0}, Lcom/arcsoft/camera/debug/LogUtil;->d(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public refreshMirrorBtn()V
    .locals 3

    .line 322
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnMirror:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 323
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v1, "default_scope"

    const-string v2, "pref_camera_mirror_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 324
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnMirror:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const v0, 0x7f0800c6

    goto :goto_0

    :cond_0
    const v0, 0x7f0800c4

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
    return-void
.end method

.method public refreshResolutionBtn()V
    .locals 1

    .line 337
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnResolution:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 338
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->getResolutionId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method

.method public refreshTimer()V
    .locals 1

    .line 316
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 317
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/TopBar;->getTimerResId()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_0
    return-void
.end method

.method public refreshTouchCaptureBtn()V
    .locals 3

    .line 329
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTouchCapture:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mSettingsManager:Lcom/arcsoft/camera/settings/SettingsManager;

    const-string v1, "default_scope"

    const-string v2, "pref_camera_touchcapture_key"

    invoke-virtual {v0, v1, v2}, Lcom/arcsoft/camera/settings/SettingsManager;->getBoolean(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    .line 331
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTouchCapture:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const v0, 0x7f0800fa

    goto :goto_0

    :cond_0
    const v0, 0x7f0800f8

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_1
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

    .line 349
    :cond_1
    iget p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mCurrentOrientation:I

    if-ne p1, v0, :cond_2

    const/16 v0, -0xb4

    goto :goto_0

    :cond_2
    const/16 v0, 0xb4

    goto :goto_0

    :cond_3
    const/16 v0, 0x5a

    .line 362
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    if-eqz p1, :cond_5

    int-to-float v1, v0

    .line 363
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 365
    :cond_5
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnResolution:Landroid/widget/ImageView;

    if-eqz p1, :cond_6

    int-to-float v1, v0

    .line 366
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 368
    :cond_6
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTouchCapture:Landroid/widget/ImageView;

    if-eqz p1, :cond_7

    int-to-float v1, v0

    .line 369
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 371
    :cond_7
    iget-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnMirror:Landroid/widget/ImageView;

    if-eqz p1, :cond_8

    int-to-float v1, v0

    .line 372
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 375
    :cond_8
    iput v0, p0, Lcom/arcsoft/camera/ui/TopBar;->mCurrentOrientation:I

    return-void
.end method

.method public setTopBarListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/arcsoft/camera/ui/TopBar;->mClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public showButton(IZ)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    return-void

    .line 106
    :pswitch_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnTimer:Landroid/widget/ImageView;

    goto :goto_0

    .line 100
    :pswitch_1
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnFrontBack:Landroid/widget/ImageView;

    goto :goto_0

    .line 103
    :pswitch_2
    iget-object p0, p0, Lcom/arcsoft/camera/ui/TopBar;->mBtnSetting:Landroid/widget/ImageView;

    :goto_0
    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :cond_0
    const/16 p1, 0x8

    .line 111
    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x7f09006a
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
