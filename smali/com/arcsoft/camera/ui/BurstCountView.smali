.class public Lcom/arcsoft/camera/ui/BurstCountView;
.super Landroid/widget/RelativeLayout;
.source "BurstCountView.java"


# instance fields
.field private mBusrtCountBar:Landroid/widget/LinearLayout;

.field private mBusrtCountTextView:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field private mCount:I

.field private mItems:[Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 30
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    .line 21
    iput-object v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountBar:Landroid/widget/LinearLayout;

    .line 22
    iput-object v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountTextView:Landroid/widget/TextView;

    .line 31
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mContext:Landroid/content/Context;

    .line 32
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->layout()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 19
    iput p2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    const/4 p2, 0x0

    .line 20
    iput-object p2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    .line 21
    iput-object p2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountBar:Landroid/widget/LinearLayout;

    .line 22
    iput-object p2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountTextView:Landroid/widget/TextView;

    .line 26
    iput-object p1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public create(I)V
    .locals 5

    if-gtz p1, :cond_0

    return-void

    .line 39
    :cond_0
    iput p1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    .line 40
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v1, 0x7f090071

    .line 41
    invoke-virtual {p0, v1}, Lcom/arcsoft/camera/ui/BurstCountView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountTextView:Landroid/widget/TextView;

    .line 42
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f090070

    .line 44
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountBar:Landroid/widget/LinearLayout;

    if-nez p1, :cond_1

    return-void

    .line 48
    :cond_1
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 49
    iget p1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    new-array p1, p1, [Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    const/4 p1, 0x0

    move v1, p1

    .line 50
    :goto_0
    iget v2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    if-ge v1, v2, :cond_3

    .line 51
    iget-object v2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    aput-object v3, v2, v1

    .line 52
    iget-object v2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    sget-object v3, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 53
    iget-object v2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    const v3, 0x7f0800a3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 54
    iget-object v2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 55
    iget-object v2, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 56
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 57
    iget v3, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    sub-int/2addr v3, v0

    if-eq v3, v1, :cond_2

    .line 58
    iget-object v3, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mContext:Landroid/content/Context;

    const v4, 0x7f07009d

    invoke-static {v3, v4}, Lcom/arcsoft/camera/utils/ResourceUtil;->getPixValueFromDimenXML(Landroid/content/Context;I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 60
    :cond_2
    iget-object v3, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountBar:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    aget-object v4, v4, v1

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public destroy()V
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    :cond_0
    const/4 v0, 0x0

    .line 69
    iput v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    return-void
.end method

.method public getCount()I
    .locals 0

    .line 73
    iget p0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    return p0
.end method

.method public layout()V
    .locals 3

    .line 85
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x51

    .line 86
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 87
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07009f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 88
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BurstCountView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public onCapturing(I)V
    .locals 2

    if-ltz p1, :cond_0

    .line 77
    iget v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mItems:[Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 78
    aget-object v0, v0, p1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 80
    iget-object p0, p0, Lcom/arcsoft/camera/ui/BurstCountView;->mBusrtCountTextView:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onLayoutOrientationChanged(Z)V
    .locals 0

    .line 92
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->layout()V

    return-void
.end method

.method public rotateUI(I)V
    .locals 7

    .line 97
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x7f07009f

    const/16 v2, 0x51

    const/4 v3, 0x0

    if-eqz p1, :cond_3

    const/4 v4, 0x1

    const v5, 0x7f0700a0

    const v6, 0x800013

    if-eq p1, v4, :cond_2

    const/4 v4, 0x2

    if-eq p1, v4, :cond_1

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p1, 0x43870000    # 270.0f

    .line 121
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->setRotation(F)V

    .line 122
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 123
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 124
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_1
    const/high16 p1, 0x43340000    # 180.0f

    .line 107
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->setRotation(F)V

    .line 108
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 109
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 110
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    :cond_2
    const/high16 p1, 0x42b40000    # 90.0f

    .line 114
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->setRotation(F)V

    .line 115
    iput v6, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 116
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 117
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 100
    invoke-virtual {p0, p1}, Lcom/arcsoft/camera/ui/BurstCountView;->setRotation(F)V

    .line 101
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 102
    invoke-virtual {p0}, Lcom/arcsoft/camera/ui/BurstCountView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 103
    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 130
    :goto_0
    invoke-virtual {p0, v0}, Lcom/arcsoft/camera/ui/BurstCountView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
