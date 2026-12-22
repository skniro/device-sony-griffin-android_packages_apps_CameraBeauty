.class public Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;
.super Landroid/widget/RelativeLayout;
.source "IndicatorItemsLayout.java"


# static fields
.field private static final ALPHA_STRING:Ljava/lang/String; = "alpha"

.field private static final mHideDuration:J = 0xc8L

.field private static final mHideImgDelay:J = 0x0L

.field private static final mShowDuration:J = 0x190L

.field private static final mShowTextDelay:J = 0xc8L

.field private static final mTimeStep:I = 0x32


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mItemsLayout:Landroid/widget/LinearLayout;

.field private mItemsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/RelativeLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 40
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    .line 41
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->initUI()V

    return-void
.end method

.method static synthetic access$000(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)Ljava/util/List;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;)Landroid/content/Context;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;Ljava/util/List;Landroid/animation/Animator$AnimatorListener;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->startAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method private isLandscape()Z
    .locals 1

    .line 141
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    if-eqz p0, :cond_0

    .line 142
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

.method private prepareHideAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/animation/Animator;",
            ">;",
            "Landroid/animation/Animator$AnimatorListener;",
            "Landroid/view/View;",
            "II)V"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p3

    move/from16 v2, p5

    .line 255
    instance-of v3, v1, Landroid/widget/TextView;

    move-object v4, p0

    .line 256
    iget-object v5, v4, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f07013d

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    .line 258
    invoke-virtual {v1, v6}, Landroid/view/View;->setAlpha(F)V

    const/4 v6, 0x0

    .line 259
    invoke-virtual {v1, v6}, Landroid/view/View;->setTranslationY(F)V

    const-wide/16 v6, 0xc8

    const-string v8, "alpha"

    const-string/jumbo v9, "y"

    const/4 v10, 0x3

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x2

    if-eqz v3, :cond_0

    new-array v3, v13, [F

    .line 262
    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getY()F

    move-result v14

    aput v14, v3, v12

    .line 263
    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getY()F

    move-result v14

    add-float/2addr v14, v5

    aput v14, v3, v11

    .line 262
    invoke-static {v9, v3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    new-array v5, v10, [F

    .line 264
    fill-array-data v5, :array_0

    invoke-static {v8, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    new-array v8, v13, [Landroid/animation/PropertyValuesHolder;

    aput-object v5, v8, v12

    aput-object v3, v8, v11

    .line 266
    invoke-static {v1, v8}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 268
    new-instance v3, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;

    sget-object v5, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    invoke-direct {v3, v5}, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;-><init>(Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;)V

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v2, v2

    .line 270
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 271
    invoke-virtual {v1, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 272
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-array v3, v13, [F

    .line 275
    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getY()F

    move-result v14

    aput v14, v3, v12

    .line 276
    invoke-virtual/range {p3 .. p3}, Landroid/view/View;->getY()F

    move-result v14

    add-float/2addr v14, v5

    aput v14, v3, v11

    .line 275
    invoke-static {v9, v3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    new-array v5, v10, [F

    .line 277
    fill-array-data v5, :array_1

    invoke-static {v8, v5}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v5

    new-array v8, v13, [F

    .line 278
    fill-array-data v8, :array_2

    const-string v9, "scaleX"

    .line 279
    invoke-static {v9, v8}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    new-array v9, v13, [F

    .line 280
    fill-array-data v9, :array_3

    const-string v14, "scaleY"

    .line 281
    invoke-static {v14, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    const/4 v14, 0x4

    new-array v14, v14, [Landroid/animation/PropertyValuesHolder;

    aput-object v3, v14, v12

    aput-object v5, v14, v11

    aput-object v8, v14, v13

    aput-object v9, v14, v10

    .line 283
    invoke-static {v1, v14}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 285
    new-instance v3, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;

    sget-object v5, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;->TYPE1:Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;

    invoke-direct {v3, v5}, Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator;-><init>(Lcom/arcsoft/camera/anim/MyAccelerateDecelerateInterpolator$AccelerateDecelerateType;)V

    invoke-virtual {v1, v3}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long v2, v2

    const-wide/16 v8, 0x0

    add-long/2addr v2, v8

    .line 287
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 288
    invoke-virtual {v1, v6, v7}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 290
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    :goto_0
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    move/from16 v2, p4

    if-lt v1, v2, :cond_1

    .line 294
    invoke-direct/range {p0 .. p2}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->startAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;)V

    :cond_1
    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
    .end array-data

    :array_3
    .array-data 4
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method private prepareShowAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/animation/Animator;",
            ">;",
            "Landroid/animation/Animator$AnimatorListener;",
            "Landroid/view/View;",
            "II)V"
        }
    .end annotation

    .line 250
    invoke-virtual {p3}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v8, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;

    move-object v1, v8

    move-object v2, p0

    move-object v3, p3

    move v4, p5

    move-object v5, p1

    move v6, p4

    move-object v7, p2

    invoke-direct/range {v1 .. v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ShowAnimationPreDraw;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;Landroid/view/View;ILjava/util/List;ILandroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0, v8}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    return-void
.end method

.method private startAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/animation/Animator;",
            ">;",
            "Landroid/animation/Animator$AnimatorListener;",
            ")V"
        }
    .end annotation

    .line 300
    new-instance p0, Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorSet;-><init>()V

    if-eqz p2, :cond_0

    .line 302
    invoke-virtual {p0, p2}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 304
    :cond_0
    invoke-virtual {p0, p1}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    .line 305
    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    .line 306
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method


# virtual methods
.method public addItemView(Landroid/view/View;II)V
    .locals 3

    .line 113
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz p2, :cond_0

    if-eqz p3, :cond_0

    int-to-float p2, p2

    .line 115
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    invoke-static {p2, v1}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    int-to-float p2, p3

    .line 116
    iget-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const/high16 p2, 0x41000000    # 8.0f

    .line 117
    iget-object p3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    invoke-static {p2, p3}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result p2

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 p2, 0x9

    .line 118
    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 120
    :cond_0
    iget-object p0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public doHideAnimation(Landroid/animation/Animator$AnimatorListener;)V
    .locals 14

    .line 164
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 169
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 170
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->isLandscape()Z

    move-result v1

    .line 171
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x0

    move v9, v2

    move v10, v3

    move v11, v10

    :goto_0
    if-ge v10, v0, :cond_3

    .line 173
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-nez v1, :cond_1

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    :goto_1
    check-cast v2, Landroid/widget/RelativeLayout;

    .line 174
    instance-of v3, v2, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v3, :cond_2

    .line 175
    move-object v12, v2

    check-cast v12, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-virtual {v12}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getImageView()Landroid/widget/ImageView;

    move-result-object v5

    mul-int/lit8 v13, v0, 0x2

    move-object v2, p0

    move-object v3, v8

    move-object v4, p1

    move v6, v13

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->prepareHideAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V

    .line 176
    invoke-virtual {v12}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getTextView()Landroid/widget/TextView;

    move-result-object v5

    invoke-direct/range {v2 .. v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->prepareHideAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V

    :cond_2
    add-int/lit8 v11, v11, 0x32

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v9, v9, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public doShowAnimation(Landroid/animation/Animator$AnimatorListener;)V
    .locals 14

    .line 146
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 152
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->isLandscape()Z

    move-result v1

    .line 153
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x0

    move v9, v2

    move v10, v3

    move v11, v10

    :goto_0
    if-ge v10, v0, :cond_3

    .line 155
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-nez v1, :cond_1

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    goto :goto_1

    :cond_1
    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    :goto_1
    check-cast v2, Landroid/widget/RelativeLayout;

    .line 156
    instance-of v3, v2, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v3, :cond_2

    .line 157
    move-object v12, v2

    check-cast v12, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-virtual {v12}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getTextView()Landroid/widget/TextView;

    move-result-object v5

    mul-int/lit8 v13, v0, 0x2

    move-object v2, p0

    move-object v3, v8

    move-object v4, p1

    move v6, v13

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->prepareShowAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V

    .line 158
    invoke-virtual {v12}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getImageView()Landroid/widget/ImageView;

    move-result-object v5

    invoke-direct/range {v2 .. v7}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->prepareShowAnimation(Ljava/util/List;Landroid/animation/Animator$AnimatorListener;Landroid/view/View;II)V

    :cond_2
    add-int/lit8 v11, v11, 0x32

    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v9, v9, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public initItemsList(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/widget/RelativeLayout;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 124
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 127
    :cond_0
    iput-object p1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    .line 128
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->isLandscape()Z

    move-result p1

    .line 129
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 130
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-nez p1, :cond_1

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    goto :goto_1

    :cond_1
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    :goto_1
    check-cast v3, Landroid/widget/RelativeLayout;

    .line 131
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x3f800000    # 1.0f

    .line 132
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 133
    iget-object v5, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v2, v5, :cond_2

    const/high16 v5, 0x41000000    # 8.0f

    .line 134
    iget-object v6, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    invoke-static {v5, v6}, Lcom/arcsoft/camera/utils/JUtils;->dip2px(FLandroid/content/Context;)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 136
    :cond_2
    iget-object v5, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public initUI()V
    .locals 2

    .line 46
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mContext:Landroid/content/Context;

    const v1, 0x7f0c0036

    invoke-static {v0, v1, p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0900fe

    .line 54
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsLayout:Landroid/widget/LinearLayout;

    return-void
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 4

    .line 59
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    .line 60
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->removeAllViews()V

    .line 65
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->initUI()V

    const/4 v0, 0x0

    .line 67
    iget-object v1, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_1
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 68
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-nez p1, :cond_1

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    goto :goto_2

    :cond_1
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    :goto_2
    check-cast v2, Landroid/widget/RelativeLayout;

    .line 69
    instance-of v3, v2, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v3, :cond_2

    .line 70
    move-object v3, v2

    check-cast v3, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-virtual {v3, p1}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->onLayoutOrientationChanged(Z)V

    .line 72
    :cond_2
    iget-object v3, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 74
    :cond_3
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->scrollToVisible()V

    return-void
.end method

.method public resetItemsPosition()V
    .locals 7

    .line 183
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 187
    :cond_0
    iget-object v0, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 188
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->isLandscape()Z

    move-result v1

    const/4 v2, 0x0

    add-int/lit8 v3, v0, -0x1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 190
    iget-object v4, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    if-nez v1, :cond_1

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    goto :goto_1

    :cond_1
    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    :goto_1
    check-cast v4, Landroid/widget/RelativeLayout;

    .line 191
    instance-of v5, v4, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    if-eqz v5, :cond_2

    .line 192
    check-cast v4, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;

    invoke-virtual {v4}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getImageView()Landroid/widget/ImageView;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setTranslationY(F)V

    .line 193
    invoke-virtual {v4}, Lcom/arcsoft/camera/ui/indicator/IndicatorItem;->getTextView()Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTranslationY(F)V

    :cond_2
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public scrollToVisible()V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 79
    :goto_0
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 80
    iget-object v2, p0, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->mItemsList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout;

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_0

    move v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 85
    :cond_1
    invoke-direct {p0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;->isLandscape()Z

    move-result v0

    .line 109
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    new-instance v3, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;

    invoke-direct {v3, p0, v1, v0}, Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout$1ScrollRunnable;-><init>(Lcom/arcsoft/camera/ui/indicator/IndicatorItemsLayout;IZ)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
