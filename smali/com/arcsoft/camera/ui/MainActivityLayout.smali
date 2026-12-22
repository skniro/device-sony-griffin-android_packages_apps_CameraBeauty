.class public Lcom/arcsoft/camera/ui/MainActivityLayout;
.super Landroid/widget/FrameLayout;
.source "MainActivityLayout.java"


# instance fields
.field private final TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

.field private mNonDecorWindowSizeChangedListener:Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;

.field private mTouchReceiver:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 33
    new-instance p1, Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p2, "MainActivityLayout"

    invoke-direct {p1, p2}, Lcom/arcsoft/camera/debug/LogUtil$Tag;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const/4 p1, 0x0

    .line 35
    iput-object p1, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mTouchReceiver:Landroid/view/View;

    .line 36
    iput-object p1, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mNonDecorWindowSizeChangedListener:Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;

    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onMeasure(II)V
    .locals 4

    .line 51
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/MainActivityLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {}, Lcom/arcsoft/camera/ConfigManager;->displayTypeIs18x9()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0703b7

    goto :goto_0

    :cond_0
    const v1, 0x7f0703b9

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    sub-int v0, p2, v0

    .line 53
    iget-object v1, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mNonDecorWindowSizeChangedListener:Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;

    if-eqz v1, :cond_1

    .line 54
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    invoke-static {v0}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 55
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/MainActivityLayout;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result v3

    .line 54
    invoke-interface {v1, v2, v0, v3}, Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;->onNonDecorWindowSizeChanged(III)V

    .line 57
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mTouchReceiver:Landroid/view/View;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 64
    :cond_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 65
    iget-object p0, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mTouchReceiver:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public redirectTouchEventsTo(Landroid/view/View;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 70
    iput-object p1, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mTouchReceiver:Landroid/view/View;

    return-void

    .line 73
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->TAG:Lcom/arcsoft/camera/debug/LogUtil$Tag;

    const-string p1, "Cannot redirect touch to a null receiver."

    invoke-static {p0, p1}, Lcom/arcsoft/camera/debug/LogUtil;->e(Lcom/arcsoft/camera/debug/LogUtil$Tag;Ljava/lang/String;)V

    return-void
.end method

.method public setNonDecorWindowSizeChangedListener(Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;)V
    .locals 2

    .line 80
    iput-object p1, p0, Lcom/arcsoft/camera/ui/MainActivityLayout;->mNonDecorWindowSizeChangedListener:Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;

    if-eqz p1, :cond_0

    .line 82
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/MainActivityLayout;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/MainActivityLayout;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/MainActivityLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/arcsoft/camera/utils/CameraUtils;->getDisplayRotation(Landroid/content/Context;)I

    move-result p0

    invoke-interface {p1, v0, v1, p0}, Lcom/arcsoft/camera/app/CameraAppUI$NonDecorWindowSizeChangedListener;->onNonDecorWindowSizeChanged(III)V

    :cond_0
    return-void
.end method
