.class public Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;
.super Landroid/view/animation/AnimationSet;
.source "ReviewTitleBarAnim.java"


# instance fields
.field private mAnimAlpha:Landroid/view/animation/AlphaAnimation;

.field private mAnimTrans:Landroid/view/animation/TranslateAnimation;

.field private mContext:Landroid/content/Context;

.field private mTranY:I

.field private mbDoShowAnim:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 19
    invoke-direct {p0, p1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    .line 12
    iput v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mTranY:I

    .line 13
    iput-boolean v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mbDoShowAnim:Z

    .line 15
    iput-object p1, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimTrans:Landroid/view/animation/TranslateAnimation;

    .line 16
    iput-object p1, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimAlpha:Landroid/view/animation/AlphaAnimation;

    return-void
.end method

.method private init()V
    .locals 4

    .line 30
    iget-boolean v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mbDoShowAnim:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 31
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget v3, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mTranY:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-direct {v0, v2, v2, v3, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    iput-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimTrans:Landroid/view/animation/TranslateAnimation;

    .line 32
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v2, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimAlpha:Landroid/view/animation/AlphaAnimation;

    goto :goto_0

    .line 34
    :cond_0
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    iget v3, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mTranY:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-direct {v0, v2, v2, v2, v3}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    iput-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimTrans:Landroid/view/animation/TranslateAnimation;

    .line 35
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v1, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimAlpha:Landroid/view/animation/AlphaAnimation;

    .line 37
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimTrans:Landroid/view/animation/TranslateAnimation;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->addAnimation(Landroid/view/animation/Animation;)V

    .line 38
    iget-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mAnimAlpha:Landroid/view/animation/AlphaAnimation;

    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->addAnimation(Landroid/view/animation/Animation;)V

    const-wide/16 v0, 0xc8

    .line 39
    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->setDuration(J)V

    const/4 v0, 0x1

    .line 40
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->setFillAfter(Z)V

    .line 41
    iget-boolean v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mbDoShowAnim:Z

    if-eqz v0, :cond_1

    .line 42
    iget-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mContext:Landroid/content/Context;

    const v1, 0x10a0006

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->setInterpolator(Landroid/content/Context;I)V

    goto :goto_1

    .line 44
    :cond_1
    iget-object v0, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mContext:Landroid/content/Context;

    const v1, 0x10a0005

    invoke-virtual {p0, v0, v1}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->setInterpolator(Landroid/content/Context;I)V

    :goto_1
    const/4 v0, -0x1

    .line 46
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->setZAdjustment(I)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/content/Context;IZ)V
    .locals 0

    .line 23
    iput-object p1, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mContext:Landroid/content/Context;

    .line 24
    iput p2, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mTranY:I

    .line 25
    iput-boolean p3, p0, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->mbDoShowAnim:Z

    .line 26
    invoke-direct {p0}, Lcom/arcsoft/camera/anim/ReviewTitleBarAnim;->init()V

    return-void
.end method
