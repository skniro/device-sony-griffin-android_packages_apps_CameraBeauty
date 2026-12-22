.class Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;
.super Ljava/lang/Object;
.source "IndicatorItemsLayout.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->prepareShowAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ShowAnimationPreDraw"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

.field final synthetic val$animatorList:Ljava/util/List;

.field final synthetic val$listener:Landroid/animation/Animator$AnimatorListener;

.field final synthetic val$startTime:I

.field final synthetic val$totalAnimCount:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;Landroid/view/View;ILjava/util/List;ILandroid/animation/Animator$AnimatorListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    iput-object p2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    iput p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$startTime:I

    iput-object p4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$animatorList:Ljava/util/List;

    iput p5, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$totalAnimCount:I

    iput-object p6, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$listener:Landroid/animation/Animator$AnimatorListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 12

    .line 205
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    instance-of v1, v0, Landroid/widget/TextView;

    .line 206
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 207
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    invoke-static {v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->access$100(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f07013d

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    int-to-float v0, v0

    .line 209
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    .line 210
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    const-wide/16 v2, 0x190

    const-string v4, "alpha"

    const-string/jumbo v5, "y"

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eqz v1, :cond_0

    new-array v1, v9, [F

    .line 212
    iget-object v10, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    .line 213
    invoke-virtual {v10}, Landroid/view/View;->getY()F

    move-result v10

    add-float/2addr v10, v0

    aput v10, v1, v7

    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    .line 214
    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    aput v0, v1, v8

    .line 213
    invoke-static {v5, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    new-array v1, v6, [F

    .line 215
    fill-array-data v1, :array_0

    invoke-static {v4, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 216
    iget-object v4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    new-array v5, v9, [Landroid/animation/PropertyValuesHolder;

    aput-object v1, v5, v7

    aput-object v0, v5, v8

    .line 217
    invoke-static {v4, v5}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 219
    new-instance v1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;

    sget-object v4, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    invoke-direct {v1, v4}, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;-><init>(Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 221
    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$startTime:I

    int-to-long v4, v1

    const-wide/16 v6, 0xc8

    add-long/2addr v4, v6

    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 222
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 223
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$animatorList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-array v1, v9, [F

    .line 225
    iget-object v10, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    .line 226
    invoke-virtual {v10}, Landroid/view/View;->getY()F

    move-result v10

    add-float/2addr v10, v0

    aput v10, v1, v7

    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    .line 227
    invoke-virtual {v0}, Landroid/view/View;->getY()F

    move-result v0

    aput v0, v1, v8

    .line 226
    invoke-static {v5, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v0

    new-array v1, v6, [F

    .line 228
    fill-array-data v1, :array_1

    invoke-static {v4, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    new-array v4, v9, [F

    .line 229
    fill-array-data v4, :array_2

    const-string v5, "scaleX"

    .line 230
    invoke-static {v5, v4}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v4

    new-array v5, v9, [F

    .line 231
    fill-array-data v5, :array_3

    const-string v10, "scaleY"

    .line 232
    invoke-static {v10, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    .line 233
    iget-object v10, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$view:Landroid/view/View;

    const/4 v11, 0x4

    new-array v11, v11, [Landroid/animation/PropertyValuesHolder;

    aput-object v0, v11, v7

    aput-object v1, v11, v8

    aput-object v4, v11, v9

    aput-object v5, v11, v6

    .line 234
    invoke-static {v10, v11}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 236
    new-instance v1, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;

    sget-object v4, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    invoke-direct {v1, v4}, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;-><init>(Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 238
    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$startTime:I

    int-to-long v4, v1

    invoke-virtual {v0, v4, v5}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 239
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 241
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$animatorList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 243
    :goto_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$animatorList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 244
    iget v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$totalAnimCount:I

    if-lt v0, v1, :cond_1

    .line 245
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->this$0:Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;

    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$animatorList:Ljava/util/List;

    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;->val$listener:Landroid/animation/Animator$AnimatorListener;

    invoke-static {v0, v1, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->access$200(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;Ljava/util/List;Landroid/animation/Animator$AnimatorListener;)V

    :cond_1
    return v8

    :array_0
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data

    :array_3
    .array-data 4
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
    .end array-data
.end method
