.class public Lcom/arcsoft/camera/anim/PageAlphaAnim;
.super Landroid/view/animation/AnimationSet;
.source "PageAlphaAnim.java"


# instance fields
.field private mAnimAlpha:Landroid/view/animation/AlphaAnimation;

.field private mContext:Landroid/content/Context;

.field private mDuration:I

.field private mStartOffset:I


# direct methods
.method public constructor <init>(Z)V
    .locals 1

    .line 15
    invoke-direct {p0, p1}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    const/4 p1, 0x0

    .line 9
    iput-object p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mContext:Landroid/content/Context;

    const/4 v0, 0x0

    .line 10
    iput v0, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mDuration:I

    .line 11
    iput v0, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mStartOffset:I

    .line 12
    iput-object p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mAnimAlpha:Landroid/view/animation/AlphaAnimation;

    return-void
.end method


# virtual methods
.method public init(Landroid/content/Context;IIFF)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mContext:Landroid/content/Context;

    .line 20
    iput p2, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mDuration:I

    .line 21
    iput p3, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mStartOffset:I

    .line 22
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    invoke-direct {p1, p4, p5}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iput-object p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mAnimAlpha:Landroid/view/animation/AlphaAnimation;

    .line 24
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/anim/PageAlphaAnim;->addAnimation(Landroid/view/animation/Animation;)V

    .line 25
    iget p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mStartOffset:I

    int-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/anim/PageAlphaAnim;->setStartOffset(J)V

    .line 26
    iget p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mDuration:I

    int-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/anim/PageAlphaAnim;->setDuration(J)V

    const/4 p1, 0x1

    .line 27
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/anim/PageAlphaAnim;->setFillAfter(Z)V

    .line 28
    iget-object p1, p0, Lcom/arcsoft/camera/anim/PageAlphaAnim;->mContext:Landroid/content/Context;

    const p2, 0x10a0005

    invoke-virtual {p0, p1, p2}, Lcom/arcsoft/camera/anim/PageAlphaAnim;->setInterpolator(Landroid/content/Context;I)V

    const/4 p1, -0x1

    .line 29
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/anim/PageAlphaAnim;->setZAdjustment(I)V

    return-void
.end method
