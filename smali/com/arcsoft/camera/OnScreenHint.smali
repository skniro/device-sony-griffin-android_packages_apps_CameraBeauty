.class public Lcom/arcsoft/camera/OnScreenHint;
.super Ljava/lang/Object;
.source "OnScreenHint.java"


# static fields
.field static final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;


# instance fields
.field private mActivity:Landroid/app/Activity;

.field mGravity:I

.field private final mHandler:Landroid/os/Handler;

.field mMarginHorizontal:F

.field mMarginVertical:F

.field mOffsetX:I

.field mOffsetY:I

.field private final mParams:Landroid/view/WindowManager$LayoutParams;

.field private final mRunnableHide:Ljava/lang/Runnable;

.field private final mRunnableShow:Ljava/lang/Runnable;

.field mViewCur:Landroid/view/View;

.field mViewNext:Landroid/view/View;

.field private final mWindowManager:Landroid/view/WindowManager;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 18
    new-instance v0, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "OnScreenHint"

    invoke-direct {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/arcsoft/camera/OnScreenHint;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mMarginHorizontal:F

    .line 21
    iput v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mMarginVertical:F

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mOffsetX:I

    .line 23
    iput v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mOffsetY:I

    const/16 v0, 0x31

    .line 24
    iput v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mGravity:I

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    .line 26
    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    .line 28
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mHandler:Landroid/os/Handler;

    .line 29
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v1}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    .line 31
    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mActivity:Landroid/app/Activity;

    .line 33
    new-instance v0, Lcom/arcsoft/camera/OnScreenHint$1;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/OnScreenHint$1;-><init>(Lcom/arcsoft/camera/OnScreenHint;)V

    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mRunnableHide:Ljava/lang/Runnable;

    .line 40
    new-instance v0, Lcom/arcsoft/camera/OnScreenHint$2;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/OnScreenHint$2;-><init>(Lcom/arcsoft/camera/OnScreenHint;)V

    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mRunnableShow:Ljava/lang/Runnable;

    const-string/jumbo v0, "window"

    .line 49
    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mWindowManager:Landroid/view/WindowManager;

    .line 50
    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f07012d

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mOffsetY:I

    const/4 v0, -0x2

    .line 51
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 52
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v0, -0x3

    .line 53
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->format:I

    const/16 v0, 0x3e8

    .line 54
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    const v0, 0x7f110009

    .line 55
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    const/16 v0, 0x18

    .line 56
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const-string v0, "OnScreenHint"

    .line 57
    invoke-virtual {v1, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 58
    iput-object p1, p0, Lcom/arcsoft/camera/OnScreenHint;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/OnScreenHint;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/arcsoft/camera/OnScreenHint;->handleHide()V

    return-void
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/OnScreenHint;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/arcsoft/camera/OnScreenHint;->handleShow()V

    return-void
.end method

.method private declared-synchronized handleHide()V
    .locals 2

    monitor-enter p0

    .line 103
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 104
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    :cond_0
    const/4 v0, 0x0

    .line 107
    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 109
    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized handleShow()V
    .locals 4

    monitor-enter p0

    .line 112
    :try_start_0
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mActivity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/arcsoft/camera/CameraActivity;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/arcsoft/camera/CameraActivity;

    invoke-virtual {v0}, Lcom/arcsoft/camera/CameraActivity;->isPaused()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 113
    monitor-exit p0

    return-void

    .line 116
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    iget-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    if-eq v0, v1, :cond_4

    .line 117
    invoke-direct {p0}, Lcom/arcsoft/camera/OnScreenHint;->handleHide()V

    .line 118
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    iput-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    .line 119
    iget v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mGravity:I

    .line 120
    iget-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    and-int/lit8 v1, v0, 0x7

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x7

    if-ne v1, v3, :cond_1

    .line 122
    iget-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->horizontalWeight:F

    :cond_1
    const/16 v1, 0x70

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_2

    .line 125
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->verticalWeight:F

    .line 127
    :cond_2
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mOffsetX:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 128
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mOffsetY:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 129
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mMarginHorizontal:F

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    .line 130
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mMarginVertical:F

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->verticalMargin:F

    .line 131
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 132
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 134
    :cond_3
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewCur:Landroid/view/View;

    iget-object v2, p0, Lcom/arcsoft/camera/OnScreenHint;->mParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 136
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static makeText(Landroid/app/Activity;Ljava/lang/CharSequence;)Lcom/arcsoft/camera/OnScreenHint;
    .locals 3

    .line 77
    new-instance v0, Lcom/arcsoft/camera/OnScreenHint;

    invoke-direct {v0, p0}, Lcom/arcsoft/camera/OnScreenHint;-><init>(Landroid/app/Activity;)V

    const-string v1, "layout_inflater"

    .line 78
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/LayoutInflater;

    const v1, 0x7f0c0073

    const/4 v2, 0x0

    .line 79
    invoke-virtual {p0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v1, 0x7f090132

    .line 81
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    :cond_0
    iput-object p0, v0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    return-object v0
.end method


# virtual methods
.method public hide()V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 71
    iget-object p0, p0, Lcom/arcsoft/camera/OnScreenHint;->mRunnableHide:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/CharSequence;)V
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    if-nez v0, :cond_0

    .line 93
    sget-object v0, Lcom/arcsoft/camera/OnScreenHint;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "OnScreenHint setText mViewNext is null"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 95
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    const v0, 0x7f090132

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-nez p0, :cond_1

    .line 97
    sget-object v0, Lcom/arcsoft/camera/OnScreenHint;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v1, "OnScreenHint setText get tv is null"

    invoke-static {v0, v1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    .line 99
    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public show()V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mViewNext:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/arcsoft/camera/OnScreenHint;->mHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/arcsoft/camera/OnScreenHint;->mRunnableShow:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 65
    :cond_0
    sget-object p0, Lcom/arcsoft/camera/OnScreenHint;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string v0, "View is not initialized"

    invoke-static {p0, v0}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
